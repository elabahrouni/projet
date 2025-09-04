// FINAL VERSION - Complete Logistics Application
#include "mainwindow.h"
#include <QApplication>
#include <QMessageBox>
#include <QDebug>

int main(int argc, char *argv[])
{
    QApplication a(argc, argv);

    // Set application properties
    a.setApplicationName("Système de Gestion Logistique");
    a.setApplicationVersion("1.0.0");
    a.setApplicationDisplayName("Logistics Management System");

    try {
        // Create main window
        MainWindow w;
        w.show();
        w.raise();
        w.activateWindow();

        qDebug() << "Logistics Application started successfully";
        return a.exec();
    }
    catch (const std::exception& e) {
        qCritical() << "Application error:" << e.what();
        QMessageBox::critical(nullptr, "Erreur", QString("Erreur lors du démarrage: %1").arg(e.what()));
        return 1;
    }
    catch (...) {
        qCritical() << "Unknown application error";
        QMessageBox::critical(nullptr, "Erreur", "Erreur inconnue lors du démarrage");
        return 1;
    }
}