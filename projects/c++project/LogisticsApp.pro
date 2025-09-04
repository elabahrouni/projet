QT += core gui sql charts widgets network printsupport
CONFIG += c++11
TEMPLATE = app
TARGET = LogisticsApp
DEFINES += QT_DEPRECATED_WARNINGS

HEADERS += mainwindow.h \
    controllers/clientcontroller.h \
    controllers/commandecontroller.h \
    models/client.h \
    models/commande.h \
    views/clientview.h \
    views/commandeview.h \
    views/statisticsview.h \
    database/databasemanager.h \
    utils/emailmanager.h \
    utils/printmanager.h \
    utils/simpleemailmanager.h \
    utils/simpleprintmanager.h \
    utils/stylemanager.h \
    utils/validator.h \
    widgets/piechart.h

SOURCES += main.cpp \
    mainwindow.cpp \
    controllers/clientcontroller.cpp \
    controllers/commandecontroller.cpp \
    models/client.cpp \
    models/commande.cpp \
    views/clientview.cpp \
    views/commandeview.cpp \
    views/statisticsview.cpp \
    database/databasemanager.cpp \
    utils/emailmanager.cpp \
    utils/printmanager.cpp \
    utils/simpleemailmanager.cpp \
    utils/simpleprintmanager.cpp \
    utils/stylemanager.cpp \
    utils/validator.cpp \
    widgets/piechart.cpp

# Database support (Oracle first, SQLite fallback)
QTPLUGIN += qoracle qsqlite
QT += sql

# Uncomment if you have Oracle Instant Client installed
# LIBS += -L/path/to/oracle/lib -mocci