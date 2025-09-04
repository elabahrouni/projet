# 🚚 Logistics Management System

A complete logistics management application built with Qt 6.7.3, C++11, and SQLite database support.

## 📋 System Requirements

- **Qt 6.7.3** (or compatible Qt 6.x version)
- **Qt Creator IDE**
- **C++11 compliant compiler** (MinGW/MSVC)
- **SQLite** (automatically included)

## 🚀 Getting Started

### Step 1: Open the Project
1. Launch **Qt Creator**
2. **File → Open File or Project**
3. Navigate to: `C:\Users\elaba\OneDrive\Desktop\projects\c++project\`
4. Select: **`LogisticsApp.pro`**
5. Choose kit: **Desktop Qt 6.7.3 LLVM-MinGW 64-bit**
6. Click **Configure Project**

### Step 2: Build and Run
1. **Build → Clean All**
2. **Build → Build Project**
3. **Build → Run** (green ▶ button)

## 📱 Application Features

### 👥 Client Management
- **Add, Edit, Delete** clients with full CRUD operations
- Advanced **search and filtering** by name, city, status
- **Real-time validation** for all data fields
- **Contact management** with email and phone tracking

### 📦 Order Management
- **Work order creation** with workflow tracking
- **Status management**: Pending → Confirmed → Processing → Transit → Delivered
- **Priority levels**: Low, Normal, High, Urgent
- **Bulk operations** and reporting
- **Customer history tracking**

### 📊 Statistics & Analytics
- **Business dashboards** with interactive charts
- **Performance metrics** (delivery times, customer satisfaction)
- **Revenue tracking** and financial reporting
- **Geographic analytics** by delivery regions
- **Real-time data visualization**

### 🖨️ Professional Output
- **Invoice generation** with company branding
- **Shipping labels** and package documentation
- **Email notifications** for order updates
- **PDF export** capabilities
- **Batch printing** options

## 🎯 Architecture Overview

### MVC Pattern Implementation
```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   MainWindow    │────│   Controllers   │────│     Models      │
│                 │    │ (Business Logic)│    │   (Data Layer)  │
│    UI Views     │    └─────────────────┘    └─────────────────┘
│                 │             │                       │
└─────────────────┘             ▼                       ▼
                               ┌─────────────────┐     ┌─────────────────┐
                               │    UI Widgets   │     │   Database      │
                               │                 │     │   (SQLite/Qt)   │
                               └─────────────────┘     └─────────────────┘
```

### File Organization
```
/c++project/
├── main.cpp              # Application entry point
├── mainwindow.h/cpp      # Main UI window
├── LogisticsApp.pro      # Qt project configuration
│
├── controllers/          # Business logic layer
│   ├── clientcontroller.h/cpp
│   └── commandecontroller.h/cpp
│
├── models/              # Data models
│   ├── client.h/cpp
│   └── commande.h/cpp
│
├── views/               # UI components
│   ├── clientview.h/cpp
│   ├── commandeview.h/cpp
│   └── statisticsview.h/cpp
│
├── database/            # Database management
│   └── databasemanager.h/cpp
│
├── utils/               # Helper utilities
│   ├── stylemanager.h/cpp
│   ├── validator.h/cpp
│   ├── emailmanager.h/cpp
│   └── printmanager.h/cpp
│
└── widgets/             # Custom UI widgets
    └── piechart.h/cpp
```

## 🔄 Database Schema

### Clients Table
```sql
CREATE TABLE CLIENTS (
    ID_CLIENT INTEGER PRIMARY KEY AUTOINCREMENT,
    NOM TEXT NOT NULL,
    PRENOM TEXT NOT NULL,
    EMAIL TEXT UNIQUE NOT NULL,
    TELEPHONE TEXT NOT NULL,
    ADRESSE TEXT NOT NULL,
    VILLE TEXT NOT NULL,
    CODE_POSTAL TEXT NOT NULL,
    DATE_CREATION DATETIME DEFAULT CURRENT_TIMESTAMP,
    STATUT TEXT DEFAULT 'ACTIF'
);
```

### Orders Table
```sql
CREATE TABLE COMMANDES (
    ID_COMMANDE INTEGER PRIMARY KEY AUTOINCREMENT,
    ID_CLIENT INTEGER NOT NULL,
    NUMERO_COMMANDE TEXT UNIQUE NOT NULL,
    DATE_COMMANDE DATETIME DEFAULT CURRENT_TIMESTAMP,
    DATE_LIVRAISON_PREVUE DATETIME,
    DATE_LIVRAISON_REELLE DATETIME,
    ADRESSE_LIVRAISON TEXT NOT NULL,
    VILLE_LIVRAISON TEXT NOT NULL,
    CODE_POSTAL_LIVRAISON TEXT NOT NULL,
    STATUT TEXT DEFAULT 'EN_ATTENTE',
    PRIORITE TEXT DEFAULT 'NORMALE',
    POIDS_TOTAL REAL DEFAULT 0,
    VOLUME_TOTAL REAL DEFAULT 0,
    PRIX_TOTAL REAL DEFAULT 0,
    COMMENTAIRES TEXT,
    FOREIGN KEY (ID_CLIENT) REFERENCES CLIENTS(ID_CLIENT)
);
```

## 🎨 UI Features

- **Modern Material Design** styling
- **Responsive tab interface** for easy navigation
- **Interactive tables** with search and filtering
- **Form validation** with real-time feedback
- **Status indicators** and progress tracking
- **Context menus** and keyboard shortcuts
- **Custom dialogs** for data entry

## 🛠️ Development Notes

- **Qt 6.7.3** compatibility with backward support
- **Cross-platform** (Windows, Linux, macOS)
- **SQLite integration** with Oracle fallback support
- **Signal/Slot architecture** for component communication
- **Error handling** with user-friendly messages
- **Memory management** with proper cleanup

## 📞 Support

This system provides a complete business solution for logistics operations with professional UI/UX, robust data management, and comprehensive reporting capabilities.

---

**Ready to manage your logistics efficiently! 🚀**