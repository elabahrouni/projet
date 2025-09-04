# Simple test project to verify Qt is working
QT += core gui widgets
CONFIG += c++11
TEMPLATE = app
TARGET = SimpleTest

# Single file containing everything
SOURCES += simple_main.cpp

# Enable Q_OBJECT macro processing
QMAKE_MOC_OPTIONS += -r