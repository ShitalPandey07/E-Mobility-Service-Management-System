# ⚡ E-Mobility Service Management System

A full-stack web application that helps electric vehicle (EV) owners **find charging stations on a map, book charging slots and manage their bookings**, with a separate admin panel to manage stations.

Built as a **BSc Computer Science final-year project**.

---

## 📌 Overview

Finding a free and compatible charging station is one of the biggest problems for EV owners. This project solves it by showing all stations on an interactive map, letting users filter them by connector type, book a time slot in advance and track every booking in one place.

Currently the system covers **15 charging stations across the Mumbai Metropolitan Region** (Mumbai, Navi Mumbai and Vasai-Virar). More stations from any city in India can be added from the admin panel.

---

## ✨ Features

### 👤 User
- Register and log in with full form validation (name, email, phone, strong password, vehicle number)
- Show / hide password option
- Home page with interactive map of all charging stations
- Search stations by name or location
- Filter stations by connector type (**Type 2** / **CCS**)
- View station details, reviews and add a station to favourites
- Book a charging slot by choosing station, vehicle, date and time
- Simulated payment step and booking confirmation
- Booking history with status (Pending, Confirmed, Paid, Cancelled) and cancel option
- Personal dashboard with vehicles, bookings and favourite stations
- Reset password and contact form

### 🛠️ Admin
- Separate admin login
- Add new charging stations (name, location, connector type, latitude and longitude)
- Delete existing stations
- View all stations and bookings

---

## 🧰 Technologies Used

| Layer | Technology |
|---|---|
| Frontend | HTML5, CSS3, Bootstrap 5, JavaScript (Fetch API) |
| Backend | Python, Flask, Flask-CORS |
| Database | MySQL (via Flask-MySQLdb) |
| Map | Leaflet.js + OpenStreetMap (free, no API key needed) |
| Security | Password hashing (Werkzeug), session-based login, input validation on both frontend and backend |

---

## 🗂️ Project Structure

```
E-Mobility-Service-Management-System/
│
├── html/                 # All web pages and images
│   ├── Index.html        # Home page with station map
│   ├── Stations.html     # Search, filter and map of stations
│   ├── StationDetail.html
│   ├── Booking.html
│   ├── Payment.html
│   ├── BookingHistory.html
│   ├── Dashboard.html
│   ├── Login.html / Register.html / ResetPassword.html
│   ├── About.html / Contact.html
│   ├── AdminLogin.html / AdminDashboard.html
│   └── images/
│
├── CSS/
│   └── style.css         # Common stylesheet
│
├── backend/
│   └── app.py            # Flask server and all API routes
│
└── database_backup/      # MySQL backup (.sql) files
```

---

## 🗄️ Database

Database name: `emobility_db`

Main tables: `users`, `admins`, `vehicles`, `charging_stations`, `bookings`, `payments`, `reviews`, `favourite_stations`, `contact_messages`.

---

## 🚀 How to Run on Your Computer

**1. Install the requirements**
- Python 3
- MySQL Server (and MySQL Workbench, optional)

**2. Install Python packages**
```bash
pip install flask flask-mysqldb flask-cors
```

**3. Create the database**
- Open MySQL and create a database named `emobility_db`
- Import the latest `.sql` file from the `database_backup` folder

**4. Set your MySQL password**
- Open `backend/app.py`
- Update the `MYSQL_PASSWORD` value with your own MySQL password

**5. Start the server**
```bash
cd backend
python app.py
```

**6. Open the website** in your browser:
```
http://127.0.0.1:5000/html/Index.html
```

> Note: Open the site through the Flask address above (port 5000), not by double-clicking the HTML files.

---

## 🔮 Future Scope

- Real online payment gateway integration
- Sign in with Google
- Live charger availability and navigation to the station
- Mobile application
- Stations across more cities in India

---

## 🙋 Author

**Shital Pandey**
BSc Computer Science, Final-Year Project

---

*This project is created for academic purposes.*
