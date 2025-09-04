# Test Project - Minimal but complete Qt application
QT += core gui widgets
CONFIG += c++11
TEMPLATE = app
TARGET = TestApp

# Minimal source files for testing
HEADERS += mainwindow.h
SOURCES += main.cpp mainwindow.cpp

# Qt deployment
QTPLUGIN += qwindows qsql qsqlite