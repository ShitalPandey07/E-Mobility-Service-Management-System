from flask import Flask
from flask import request, session, jsonify, send_from_directory, abort
from flask_mysqldb import MySQL
from flask_cors import CORS
from werkzeug.security import generate_password_hash, check_password_hash
import os
import re
import posixpath

# Same validation rules used on the frontend forms, enforced again here so the
# database is protected even if someone submits directly to the API (bypassing
# the browser's JavaScript checks).
NAME_PATTERN = re.compile(r'^[A-Za-z\s]{2,}$')
EMAIL_PATTERN = re.compile(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
PHONE_PATTERN = re.compile(r'^[6-9][0-9]{9}$')
PASSWORD_PATTERN = re.compile(r'^(?=.*[A-Za-z])(?=.*\d).{8,}$')
VEHICLE_NUMBER_PATTERN = re.compile(r'^[A-Za-z]{2}[0-9]{1,2}[A-Za-z]{1,2}[0-9]{1,4}$')

app = Flask(__name__)
app.secret_key = 'emobility_secret_key_123'
CORS(app, supports_credentials=True)

# Database connection settings
app.config['MYSQL_HOST'] = 'localhost'
app.config['MYSQL_USER'] = 'root'
app.config['MYSQL_PASSWORD'] = 'Radha'
app.config['MYSQL_DB'] = 'emobility_db'

mysql = MySQL(app)

# The folder that contains this app.py file (backend/)
BASE_DIR = os.path.dirname(os.path.abspath(__file__))
# The main project folder (one level up from backend/)
PROJECT_ROOT = os.path.dirname(BASE_DIR)


@app.route('/')
def home():
    return 'Flask is connected to MySQL!'


@app.route('/whoami')
def whoami():
    if 'user_id' in session:
        return 'Logged in as: ' + session['full_name'] + ' (user_id: ' + str(session['user_id']) + ')'
    else:
        return 'Not logged in.'


@app.route('/register', methods=['POST'])
def register():
    full_name = request.form.get('full-name', '').strip()
    email = request.form.get('email', '').strip()
    phone = request.form.get('phone', '').strip()
    password = request.form.get('password', '')

    if not NAME_PATTERN.match(full_name):
        return 'Registration failed: Full name must contain only letters and spaces (at least 2 characters).'
    if not EMAIL_PATTERN.match(email):
        return 'Registration failed: Please enter a valid email address.'
    if not PHONE_PATTERN.match(phone):
        return 'Registration failed: Phone number must be exactly 10 digits.'
    if not PASSWORD_PATTERN.match(password):
        return 'Registration failed: Password must be at least 8 characters long and include at least one letter and one number.'

    vehicle_model = request.form.get('vehicle-model', '').strip()
    vehicle_number = request.form.get('vehicle-number', '').strip()

    # Vehicle is optional, but if one field is filled, both are needed
    if vehicle_model or vehicle_number:
        if not vehicle_model or not vehicle_number:
            return 'Registration failed: Please select a vehicle model and enter the vehicle number, or leave both empty.'
        if not VEHICLE_NUMBER_PATTERN.match(vehicle_number.replace(' ', '')):
            return 'Registration failed: Please enter a valid vehicle number (e.g. MH12AB1234).'

    hashed_password = generate_password_hash(password)

    cur = mysql.connection.cursor()
    try:
        cur.execute(
            "INSERT INTO users (full_name, email, phone, password) VALUES (%s, %s, %s, %s)",
            (full_name, email, phone, hashed_password)
        )
        new_user_id = cur.lastrowid
        if vehicle_model and vehicle_number:
            cur.execute(
                "INSERT INTO vehicles (user_id, vehicle_name, vehicle_number) VALUES (%s, %s, %s)",
                (new_user_id, vehicle_model, vehicle_number)
            )
        mysql.connection.commit()
        cur.close()
        return 'Registration successful! Your data has been saved.'
    except Exception as e:
        mysql.connection.rollback()
        cur.close()
        if 'Duplicate entry' in str(e):
            return 'Registration failed: An account with this email already exists.'
        return 'Registration failed: Something went wrong. Please try again.'


@app.route('/login', methods=['POST'])
def login():
    email = request.form.get('email', '').strip()
    password = request.form.get('password', '')

    if not EMAIL_PATTERN.match(email):
        return 'Login failed: Please enter a valid email address.'
    if not password:
        return 'Login failed: Please enter your password.'

    cur = mysql.connection.cursor()
    cur.execute("SELECT * FROM users WHERE email = %s", (email,))
    user = cur.fetchone()
    cur.close()

    if user is None:
        return 'Login failed: No account found with this email.'

    stored_password = user[4]

    if check_password_hash(stored_password, password):
        session['user_id'] = user[0]
        session['full_name'] = user[1]
        return 'Login successful! Welcome back, ' + user[1] + '.'
    else:
        return 'Login failed: Incorrect password.'


@app.route('/logout')
def logout():
    session.clear()
    return 'Logged out.'


@app.route('/reset-password', methods=['POST'])
def reset_password():
    email = request.form.get('email', '').strip()
    phone = request.form.get('phone', '').strip()
    new_password = request.form.get('new_password', '')

    if not EMAIL_PATTERN.match(email):
        return 'Reset failed: Please enter a valid email address.'
    if not PHONE_PATTERN.match(phone):
        return 'Reset failed: Phone number must be exactly 10 digits.'
    if not PASSWORD_PATTERN.match(new_password):
        return 'Reset failed: Password must be at least 8 characters long and include at least one letter and one number.'

    cur = mysql.connection.cursor()
    cur.execute("SELECT user_id FROM users WHERE email = %s AND phone = %s", (email, phone))
    user = cur.fetchone()

    if user is None:
        cur.close()
        return 'Reset failed: Email and phone number do not match any account.'

    hashed_password = generate_password_hash(new_password)
    cur.execute("UPDATE users SET password = %s WHERE user_id = %s", (hashed_password, user[0]))
    mysql.connection.commit()
    cur.close()

    return 'Password reset successful! You can now log in with your new password.'


@app.route('/admin-whoami')
def admin_whoami():
    if 'admin_id' in session:
        return jsonify({'admin_name': session['admin_name']})
    return jsonify({'admin_name': None})


@app.route('/admin-login', methods=['POST'])
def admin_login():
    email = request.form.get('email', '').strip()
    password = request.form.get('password', '')

    if not EMAIL_PATTERN.match(email):
        return 'Login failed: Please enter a valid email address.'

    cur = mysql.connection.cursor()
    cur.execute("SELECT * FROM admins WHERE email = %s", (email,))
    admin = cur.fetchone()
    cur.close()

    if admin is None:
        return 'Login failed: No admin account found with this email.'

    stored_password = admin[3]

    if check_password_hash(stored_password, password):
        typed_name = request.form.get('admin-name', '').strip()
        if typed_name and not NAME_PATTERN.match(typed_name):
            return 'Login failed: Name must contain only letters and spaces.'

        session['admin_id'] = admin[0]
        session['admin_name'] = typed_name if typed_name else admin[1]
        return 'Admin login successful! Welcome, ' + session['admin_name'] + '.'
    else:
        return 'Login failed: Incorrect password.'


@app.route('/add-vehicle', methods=['POST'])
def add_vehicle():
    if 'user_id' not in session:
        return 'Please log in first before adding a vehicle.'

    vehicle_name = request.form.get('vehicle-name', '').strip()
    vehicle_number = request.form.get('vehicle-number', '').strip()
    battery_capacity = request.form.get('battery-capacity', '').strip()
    user_id = session['user_id']

    if not vehicle_name:
        return 'Please select a vehicle.'
    if not VEHICLE_NUMBER_PATTERN.match(vehicle_number.replace(' ', '')):
        return 'Please enter a valid vehicle number (e.g. MH12AB1234).'

    # Battery capacity is optional; if given it must be a number between 1 and 300 (kWh)
    if battery_capacity:
        number_part = re.sub(r'(?i)\s*kwh\s*$', '', battery_capacity)
        try:
            battery_value = float(number_part)
        except ValueError:
            return 'Battery capacity must be a number, e.g. 40 or 40 kWh.'
        if battery_value < 1 or battery_value > 300:
            return 'Battery capacity must be between 1 and 300 kWh.'
        battery_capacity = number_part.strip() + ' kWh'

    cur = mysql.connection.cursor()
    cur.execute(
        "INSERT INTO vehicles (user_id, vehicle_name, vehicle_number, battery_capacity) VALUES (%s, %s, %s, %s)",
        (user_id, vehicle_name, vehicle_number, battery_capacity)
    )
    mysql.connection.commit()
    cur.close()

    return 'Vehicle added successfully!'


@app.route('/api/my-vehicles')
def api_my_vehicles():
    if 'user_id' not in session:
        return jsonify([])

    cur = mysql.connection.cursor()
    cur.execute("SELECT vehicle_id, vehicle_name FROM vehicles WHERE user_id = %s", (session['user_id'],))
    vehicles = cur.fetchall()
    cur.close()

    vehicle_list = []
    for v in vehicles:
        vehicle_list.append({'vehicle_id': v[0], 'vehicle_name': v[1]})

    return jsonify(vehicle_list)


@app.route('/api/stations')
def api_stations():
    cur = mysql.connection.cursor()
    cur.execute("""
        SELECT s.station_id, s.station_name, s.location, s.connector_type, s.availability,
               s.latitude, s.longitude,
               COALESCE(AVG(r.rating), 0) AS avg_rating,
               COUNT(r.review_id) AS total_reviews
        FROM charging_stations s
        LEFT JOIN reviews r ON s.station_id = r.station_id
        GROUP BY s.station_id
    """)
    stations = cur.fetchall()
    cur.close()

    station_list = []
    for station in stations:
        station_list.append({
            'station_id': station[0],
            'station_name': station[1],
            'location': station[2],
            'connector_type': station[3],
            'availability': station[4],
            'latitude': float(station[5]) if station[5] is not None else None,
            'longitude': float(station[6]) if station[6] is not None else None,
            'avg_rating': round(float(station[7]), 1) if station[7] else 0,
            'total_reviews': station[8]
        })

    return jsonify(station_list)


@app.route('/submit-review', methods=['POST'])
def submit_review():
    if 'user_id' not in session:
        return 'Please log in first before submitting a review.'

    station_id = request.form.get('station_id', '').strip()
    rating = request.form.get('rating', '').strip()
    comment = request.form.get('comment', '')
    user_id = session['user_id']

    if not station_id:
        return 'Please select a station.'
    if rating not in ('1', '2', '3', '4', '5'):
        return 'Rating must be between 1 and 5.'
    if len(comment) > 500:
        return 'Comment must be 500 characters or less.'

    cur = mysql.connection.cursor()
    cur.execute(
        "INSERT INTO reviews (user_id, station_id, rating, comment) VALUES (%s, %s, %s, %s)",
        (user_id, station_id, rating, comment)
    )
    mysql.connection.commit()
    cur.close()

    return 'Review submitted successfully!'


@app.route('/api/station-reviews/<int:station_id>')
def api_station_reviews(station_id):
    cur = mysql.connection.cursor()
    cur.execute("""
        SELECT reviews.rating, reviews.comment, reviews.review_date, users.full_name
        FROM reviews
        JOIN users ON reviews.user_id = users.user_id
        WHERE reviews.station_id = %s
        ORDER BY reviews.review_date DESC
    """, (station_id,))
    reviews = cur.fetchall()

    cur.execute("SELECT AVG(rating) FROM reviews WHERE station_id = %s", (station_id,))
    avg_rating = cur.fetchone()[0]
    cur.close()

    review_list = []
    for r in reviews:
        review_list.append({
            'rating': r[0],
            'comment': r[1],
            'review_date': str(r[2]),
            'full_name': r[3]
        })

    return jsonify({
        'reviews': review_list,
        'average_rating': round(float(avg_rating), 1) if avg_rating else None,
        'total_reviews': len(review_list)
    })


@app.route('/api/station/<int:station_id>')
def api_station_detail(station_id):
    cur = mysql.connection.cursor()
    cur.execute("SELECT station_id, station_name, location, connector_type, availability FROM charging_stations WHERE station_id = %s", (station_id,))
    station = cur.fetchone()
    cur.close()

    if station is None:
        return jsonify({'error': 'Station not found'}), 404

    return jsonify({
        'station_id': station[0],
        'station_name': station[1],
        'location': station[2],
        'connector_type': station[3],
        'availability': station[4]
    })


@app.route('/book-slot', methods=['POST'])
def book_slot():
    if 'user_id' not in session:
        return jsonify({'message': 'Please log in first before booking.'}), 401

    station_id = request.form.get('station_id', '').strip()
    vehicle_id = request.form.get('vehicle_id', '').strip()
    booking_date = request.form.get('booking_date', '').strip()
    booking_time = request.form.get('booking_time', '').strip()
    user_id = session['user_id']

    # Make sure every field actually has a value before touching the database,
    # otherwise MySQL throws and the response never gets sent back properly
    # (which shows up in the browser as a misleading CORS error).
    if not station_id or not vehicle_id or not booking_date or not booking_time:
        return jsonify({'message': 'Please fill in station, vehicle, date and time slot before booking.'}), 400

    from datetime import date, datetime
    if booking_date < str(date.today()):
        return jsonify({'message': 'Booking failed: you cannot book a date in the past.'}), 400

    # If the booking is for today, the time slot must be later than the current time
    if booking_date == str(date.today()):
        try:
            slot_time = datetime.strptime(booking_time, '%I:%M %p').time()
        except ValueError:
            return jsonify({'message': 'Booking failed: invalid time slot.'}), 400
        if slot_time <= datetime.now().time():
            return jsonify({'message': 'Booking failed: this time slot has already passed. Please choose a later slot.'}), 400

    cur = mysql.connection.cursor()

    # The vehicle must belong to the logged-in user
    cur.execute("SELECT vehicle_id FROM vehicles WHERE vehicle_id = %s AND user_id = %s", (vehicle_id, user_id))
    if cur.fetchone() is None:
        cur.close()
        return jsonify({'message': 'Booking failed: please choose one of your own vehicles.'}), 400

    # The same station, date and time slot cannot be booked twice
    cur.execute(
        "SELECT booking_id FROM bookings WHERE station_id = %s AND booking_date = %s AND booking_time = %s AND status <> 'Cancelled'",
        (station_id, booking_date, booking_time)
    )
    if cur.fetchone() is not None:
        cur.close()
        return jsonify({'message': 'Booking failed: this time slot is already booked. Please choose another slot.'}), 400

    try:
        cur.execute(
            "INSERT INTO bookings (user_id, vehicle_id, station_id, booking_date, booking_time) VALUES (%s, %s, %s, %s, %s)",
            (user_id, vehicle_id, station_id, booking_date, booking_time)
        )
        mysql.connection.commit()
        new_booking_id = cur.lastrowid
        cur.close()
        return jsonify({'message': 'Booking confirmed!', 'booking_id': new_booking_id})
    except Exception as e:
        mysql.connection.rollback()
        cur.close()
        return jsonify({'message': 'Booking failed: ' + str(e)}), 500


@app.route('/api/booking/<int:booking_id>')
def api_booking_detail(booking_id):
    if 'user_id' not in session:
        return jsonify({'error': 'Not logged in'}), 401

    cur = mysql.connection.cursor()
    cur.execute("""
        SELECT bookings.booking_id, charging_stations.station_name, bookings.booking_date, bookings.booking_time, bookings.status
        FROM bookings
        JOIN charging_stations ON bookings.station_id = charging_stations.station_id
        WHERE bookings.booking_id = %s AND bookings.user_id = %s
    """, (booking_id, session['user_id']))
    booking = cur.fetchone()
    cur.close()

    if booking is None:
        return jsonify({'error': 'Booking not found'}), 404

    return jsonify({
        'booking_id': booking[0],
        'station_name': booking[1],
        'booking_date': str(booking[2]),
        'booking_time': booking[3],
        'status': booking[4]
    })



@app.route('/api/my-bookings')
def api_my_bookings():
    if 'user_id' not in session:
        return jsonify([])

    cur = mysql.connection.cursor()
    cur.execute("""
        SELECT bookings.booking_id, charging_stations.station_name, bookings.booking_date, bookings.booking_time, bookings.status,
               (SELECT COUNT(*) FROM payments WHERE payments.booking_id = bookings.booking_id AND payments.payment_status = 'Success') AS paid_count
        FROM bookings
        JOIN charging_stations ON bookings.station_id = charging_stations.station_id
        WHERE bookings.user_id = %s
        ORDER BY bookings.booking_date DESC
    """, (session['user_id'],))
    bookings = cur.fetchall()
    cur.close()

    booking_list = []
    for b in bookings:
        booking_list.append({
            'booking_id': b[0],
            'station_name': b[1],
            'booking_date': str(b[2]),
            'booking_time': b[3],
            'status': b[4],
            'payment_status': 'Paid' if b[5] > 0 else 'Pending'
        })

    return jsonify(booking_list)

@app.route('/api/my-favourites')
def api_my_favourites():
    if 'user_id' not in session:
        return jsonify([])

    cur = mysql.connection.cursor()
    cur.execute("""
        SELECT charging_stations.station_id, charging_stations.station_name, charging_stations.location
        FROM favourite_stations
        JOIN charging_stations ON favourite_stations.station_id = charging_stations.station_id
        WHERE favourite_stations.user_id = %s
    """, (session['user_id'],))
    favourites = cur.fetchall()
    cur.close()

    fav_list = []
    for f in favourites:
        fav_list.append({'station_id': f[0], 'station_name': f[1], 'location': f[2]})

    return jsonify(fav_list)


@app.route('/cancel-booking', methods=['POST'])
def cancel_booking():
    if 'user_id' not in session:
        return 'Please log in first.'

    booking_id = request.form['booking_id']

    cur = mysql.connection.cursor()
    cur.execute(
        "UPDATE bookings SET status = 'Cancelled' WHERE booking_id = %s AND user_id = %s",
        (booking_id, session['user_id'])
    )
    mysql.connection.commit()
    cur.close()

    return 'Booking cancelled.'


@app.route('/add-favourite', methods=['POST'])
def add_favourite():
    if 'user_id' not in session:
        return 'Please log in first.'

    station_id = request.form['station_id']
    user_id = session['user_id']

    cur = mysql.connection.cursor()
    cur.execute("SELECT 1 FROM favourite_stations WHERE user_id = %s AND station_id = %s", (user_id, station_id))
    if cur.fetchone() is not None:
        cur.close()
        return 'This station is already in your favourites.'

    cur.execute(
        "INSERT INTO favourite_stations (user_id, station_id) VALUES (%s, %s)",
        (user_id, station_id)
    )
    mysql.connection.commit()
    cur.close()

    return 'Added to favourites!'


@app.route('/remove-favourite', methods=['POST'])
def remove_favourite():
    if 'user_id' not in session:
        return 'Please log in first.'

    station_id = request.form['station_id']
    user_id = session['user_id']

    cur = mysql.connection.cursor()
    cur.execute(
        "DELETE FROM favourite_stations WHERE user_id = %s AND station_id = %s",
        (user_id, station_id)
    )
    mysql.connection.commit()
    cur.close()

    return 'Removed from favourites!'


@app.route('/submit-contact', methods=['POST'])
def submit_contact():
    name = request.form.get('name', '').strip()
    email = request.form.get('email', '').strip()
    phone = request.form.get('phone', '').strip()
    subject = request.form.get('subject', '').strip()
    message = request.form.get('message', '').strip()

    if not NAME_PATTERN.match(name):
        return 'Name must contain only letters and spaces (at least 2 characters).'
    if not EMAIL_PATTERN.match(email):
        return 'Please enter a valid email address.'
    if phone and not PHONE_PATTERN.match(phone):
        return 'Phone number must be exactly 10 digits.'
    if len(subject) > 100:
        return 'Subject must be 100 characters or less.'
    if len(message) < 10:
        return 'Message must be at least 10 characters long.'
    if len(message) > 1000:
        return 'Message must be 1000 characters or less.'

    cur = mysql.connection.cursor()
    cur.execute(
        "INSERT INTO contact_messages (name, email, phone, subject, message) VALUES (%s, %s, %s, %s, %s)",
        (name, email, phone, subject, message)
    )
    mysql.connection.commit()
    cur.close()

    return 'Thank you! Your message has been received.'


@app.route('/make-payment', methods=['POST'])
def make_payment():
    if 'user_id' not in session:
        return 'Please log in first.'

    booking_id = request.form['booking_id']
    amount = 200.00

    cur = mysql.connection.cursor()

    # The booking must belong to this user and must not be cancelled
    cur.execute("SELECT status FROM bookings WHERE booking_id = %s AND user_id = %s", (booking_id, session['user_id']))
    booking = cur.fetchone()
    if booking is None:
        cur.close()
        return 'Payment failed: booking not found.'
    if booking[0] == 'Cancelled':
        cur.close()
        return 'Payment failed: this booking is cancelled.'

    # One booking can be paid only once
    cur.execute("SELECT payment_id FROM payments WHERE booking_id = %s AND payment_status = 'Success'", (booking_id,))
    if cur.fetchone() is not None:
        cur.close()
        return 'Payment failed: this booking is already paid.'

    cur.execute(
        "INSERT INTO payments (booking_id, user_id, amount, payment_status) VALUES (%s, %s, %s, %s)",
        (booking_id, session['user_id'], amount, 'Success')
    )
    mysql.connection.commit()
    cur.close()

    return 'Payment successful!'


@app.route('/api/admin/stats')
def api_admin_stats():
    if 'admin_id' not in session:
        return jsonify({'error': 'Not authorized'}), 401

    cur = mysql.connection.cursor()

    cur.execute("SELECT COUNT(*) FROM users")
    total_users = cur.fetchone()[0]

    cur.execute("SELECT COUNT(*) FROM charging_stations")
    total_stations = cur.fetchone()[0]

    cur.execute("SELECT COUNT(*) FROM bookings")
    total_bookings = cur.fetchone()[0]

    cur.execute("SELECT SUM(amount) FROM payments")
    total_revenue = cur.fetchone()[0]

    cur.close()

    return jsonify({
        'total_users': total_users,
        'total_stations': total_stations,
        'total_bookings': total_bookings,
        'total_revenue': total_revenue if total_revenue else 0
    })


@app.route('/api/admin/users')
def api_admin_users():
    if 'admin_id' not in session:
        return jsonify({'error': 'Not authorized'}), 401

    cur = mysql.connection.cursor()
    cur.execute("SELECT user_id, full_name, email, phone, register_date FROM users")
    users = cur.fetchall()
    cur.close()

    user_list = []
    for u in users:
        user_list.append({
            'user_id': u[0],
            'full_name': u[1],
            'email': u[2],
            'phone': u[3],
            'register_date': str(u[4])
        })

    return jsonify(user_list)


@app.route('/api/admin/bookings')
def api_admin_bookings():
    if 'admin_id' not in session:
        return jsonify({'error': 'Not authorized'}), 401

    cur = mysql.connection.cursor()
    cur.execute("""
        SELECT bookings.booking_id, users.full_name, charging_stations.station_name, bookings.booking_date, bookings.booking_time, bookings.status
        FROM bookings
        JOIN users ON bookings.user_id = users.user_id
        JOIN charging_stations ON bookings.station_id = charging_stations.station_id
        ORDER BY bookings.booking_date DESC
    """)
    bookings = cur.fetchall()
    cur.close()

    booking_list = []
    for b in bookings:
        booking_list.append({
            'booking_id': b[0],
            'user_name': b[1],
            'station_name': b[2],
            'booking_date': str(b[3]),
            'booking_time': b[4],
            'status': b[5]
        })

    return jsonify(booking_list)


@app.route('/api/admin/add-station', methods=['POST'])
def api_admin_add_station():
    if 'admin_id' not in session:
        return 'Not authorized.'

    station_name = request.form.get('station_name', '').strip()
    location = request.form.get('location', '').strip()
    connector_type = request.form.get('connector_type', '').strip()
    latitude = request.form.get('latitude', '').strip()
    longitude = request.form.get('longitude', '').strip()

    if len(station_name) < 3 or len(station_name) > 100:
        return 'Station name must be between 3 and 100 characters.'
    if len(location) < 3 or len(location) > 150:
        return 'Location must be between 3 and 150 characters.'
    if connector_type not in ('Type 2', 'CCS'):
        return 'Please choose a connector type: Type 2 or CCS.'

    # Latitude and longitude are optional. Without them the station is saved
    # but no marker is shown on the map.
    if latitude == '' and longitude == '':
        latitude = None
        longitude = None
    elif latitude == '' or longitude == '':
        return 'Please enter both latitude and longitude, or leave both empty.'
    else:
        try:
            latitude = float(latitude)
            longitude = float(longitude)
        except ValueError:
            return 'Latitude and longitude must be numbers.'

        if not (6 <= latitude <= 37) or not (68 <= longitude <= 98):
            return 'Latitude and longitude must be inside India.'

    cur = mysql.connection.cursor()
    cur.execute(
        "INSERT INTO charging_stations (station_name, location, connector_type, availability, latitude, longitude) VALUES (%s, %s, %s, %s, %s, %s)",
        (station_name, location, connector_type, 'Available', latitude, longitude)
    )
    mysql.connection.commit()
    cur.close()

    return 'Station added successfully!'


@app.route('/api/admin/delete-station', methods=['POST'])
def api_admin_delete_station():
    if 'admin_id' not in session:
        return 'Not authorized.'

    station_id = request.form['station_id']

    cur = mysql.connection.cursor()
    try:
        cur.execute("DELETE FROM charging_stations WHERE station_id = %s", (station_id,))
        mysql.connection.commit()
    except Exception:
        mysql.connection.rollback()
        cur.close()
        return 'Cannot delete: this station has bookings, reviews or favourites linked to it.'
    cur.close()

    return 'Station deleted.'


@app.route('/api/admin/payments')
def api_admin_payments():
    if 'admin_id' not in session:
        return jsonify({'error': 'Not authorized'}), 401

    cur = mysql.connection.cursor()
    cur.execute("""
        SELECT payments.payment_id, users.full_name, payments.amount, payments.payment_status, payments.payment_date
        FROM payments
        JOIN users ON payments.user_id = users.user_id
        ORDER BY payments.payment_date DESC
    """)
    payments = cur.fetchall()
    cur.close()

    payment_list = []
    for p in payments:
        payment_list.append({
            'payment_id': p[0],
            'user_name': p[1],
            'amount': str(p[2]),
            'payment_status': p[3],
            'payment_date': str(p[4])
        })

    return jsonify(payment_list)


@app.route('/<path:filename>')
def serve_frontend(filename):
    # Only the frontend folders are public. Never serve backend/ (it holds the
    # database password) or database_backup/.
    clean_path = posixpath.normpath(filename.replace('\\', '/'))
    top_folder = clean_path.split('/')[0].lower()
    if clean_path.startswith('..') or top_folder not in ('html', 'css', 'fonts'):
        abort(404)
    return send_from_directory(PROJECT_ROOT, clean_path)


if __name__ == '__main__':
    app.run(debug=True)