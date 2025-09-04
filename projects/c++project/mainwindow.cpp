#include "mainwindow.h"
#include "views/clientview.h"
#include "views/commandeview.h"
#include "views/statisticsview.h"
#include "controllers/clientcontroller.h"
#include "controllers/commandecontroller.h"
#include "database/databasemanager.h"
#include "utils/stylemanager.h"

#include <QApplication>
#include <QMessageBox>
#include <QDebug>

MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent)
    , m_tabWidget(nullptr)
    , m_clientView(nullptr)
    , m_commandeView(nullptr)
    , m_statisticsView(nullptr)
    , m_clientController(nullptr)
    , m_commandeController(nullptr)
{
    try {
        qDebug() << "🚀 Starting Logistics Management System...";

        setWindowTitle("Système de Gestion Logistique - v1.0.0");
        setMinimumSize(1200, 800);
        resize(1400, 900);

        qDebug() << "⚙️  Initializing database...";
        DatabaseManager::instance().initialize();

        qDebug() << "👥 Creating client controller...";
        m_clientController = new ClientController(this);

        qDebug() << "📦 Creating order controller...";
        m_commandeController = new CommandeController(this);

        qDebug() << "🖥️  Setting up user interface...";
        setupUI();
        createMenus();
        createToolBars();
        createStatusBar();
        connectSignals();

        qDebug() << "✨ Logistics System loaded successfully!";

    } catch (const std::exception& e) {
        QMessageBox::critical(this, "Erreur de démarrage",
            QString("Erreur fatale lors du démarrage: %1").arg(e.what()));
        QApplication::quit();
    } catch (...) {
        QMessageBox::critical(this, "Erreur critique", "Erreur inconnue lors du démarrage");
        QApplication::quit();
    }
}

MainWindow::~MainWindow()
{
    qDebug() << "Shutting down Logistics System...";
}

void MainWindow::setupUI()
{
    // Main tab widget for navigation
    m_tabWidget = new QTabWidget(this);
    m_tabWidget->setTabPosition(QTabWidget::North);

    // Create and add tab views
    qDebug() << "Creating Client Management view...";
    m_clientView = new ClientView(m_clientController, this);
    m_tabWidget->addTab(m_clientView, "👥 Gestion des Clients");

    qDebug() << "Creating Order Management view...";
    m_commandeView = new CommandeView(m_commandeController, this);
    m_tabWidget->addTab(m_commandeView, "📦 Gestion des Commandes");

    qDebug() << "Creating Statistics view...";
    m_statisticsView = new StatisticsView(this);
    m_tabWidget->addTab(m_statisticsView, "📊 Statistiques et Rapports");

    setCentralWidget(m_tabWidget);

    // Apply styling
    StyleManager::instance().applyMainWindowStyle(this);
    StyleManager::instance().applyTabWidgetStyle(m_tabWidget);
}

void MainWindow::createMenus()
{
    // Fichier menu
    QMenu *fileMenu = menuBar()->addMenu("Fichier");
    QAction *refreshAction = new QAction("&Actualiser", this);
    refreshAction->setShortcut(QKeySequence::Refresh);
    QAction *exitAction = new QAction("&Quitter", this);
    exitAction->setShortcut(QKeySequence::Quit);
    fileMenu->addAction(refreshAction);
    fileMenu->addSeparator();
    fileMenu->addAction(exitAction);

    // Édition menu
    QMenu *editMenu = menuBar()->addMenu("Édition");
    QAction *preferencesAction = new QAction("&Préférences", this);
    editMenu->addAction(preferencesAction);

    // Aide menu
    QMenu *helpMenu = menuBar()->addMenu("Aide");
    QAction *aboutAction = new QAction("&À propos", this);
    helpMenu->addAction(aboutAction);

    connect(exitAction, &QAction::triggered, this, &QWidget::close);
    connect(aboutAction, &QAction::triggered, this, &MainWindow::about);
    connect(refreshAction, &QAction::triggered, this, &MainWindow::refreshAllData);
}

void MainWindow::createToolBars()
{
    QAction *refreshAction = new QAction(QIcon(":/icons/refresh.png"), "Actualiser", this);
    connect(refreshAction, &QAction::triggered, this, &MainWindow::refreshAllData);

    // Qt6 API for adding toolbars
    QToolBar* mainToolBar = addToolBar("Principal");
    mainToolBar->addAction(refreshAction);
}

void MainWindow::createStatusBar()
{
    QLabel *statusLabel = new QLabel("Prêt", this);
    statusLabel->setStyleSheet("margin-right: 10px;");
    statusBar()->addWidget(statusLabel);

    statusBar()->showMessage("Système de Gestion Logistique chargé avec succès", 3000);
}

void MainWindow::connectSignals()
{
    connect(m_tabWidget, &QTabWidget::currentChanged, this, &MainWindow::onTabChanged);
}

void MainWindow::about()
{
    QMessageBox::about(this, "À propos",
        "<h2>Système de Gestion Logistique</h2>"
        "<p><b>Version:</b> 1.0.0</p>"
        "<p><b>Développé avec:</b> Qt 6.7.3, C++11, SQLite</p>"
        "<p>Cette application offre une solution complète pour la gestion "
        "des opérations logistiques au quotidien.</p>"
        "<p><b>Fonctionnalités:</b></p>"
        "<ul>"
        "<li>👥 Gestion des Clients (CRUD)</li>"
        "<li>📦 Gestion des Commandes (Workflow)</li>"
        "<li>📊 Statistiques et Rapports</li>"
        "<li>📧 Notifications par email</li>"
        "<li>🖨️ Impression professionnelle</li>"
        "</ul>"
        "<p><b>© 2024 Logistics Management Corporation</b></p>");
}

void MainWindow::updateStatusBar()
{
    // Update status bar with current time and database connection status
    QLabel* statusLabel = new QLabel("Prêt", this);
    QLabel* connectionLabel = new QLabel();
    QLabel* timeLabel = new QLabel(QDateTime::currentDateTime().toString("dd/MM/yyyy hh:mm:ss"));

    statusBar()->clearMessage();
    statusBar()->addWidget(statusLabel, 1);
    statusBar()->addPermanentWidget(connectionLabel);
    statusBar()->addPermanentWidget(timeLabel);

    // Set styles
    connectionLabel->setStyleSheet("QLabel { color: green; font-weight: bold; margin-right: 10px; }");
    timeLabel->setStyleSheet("QLabel { color: blue; }");

    // Update connection status
    if (DatabaseManager::instance().isConnected()) {
        connectionLabel->setText("● Connecté à SQLite");
    } else {
        connectionLabel->setText("● Déconnecté");
        connectionLabel->setStyleSheet("QLabel { color: red; font-weight: bold; margin-right: 10px; }");
    }
}

void MainWindow::refreshAllData()
{
    qDebug() << "Refreshing all data...";
    if (m_clientView) m_clientView->refreshData();
    if (m_commandeView) m_commandeView->refreshData();
    if (m_statisticsView) m_statisticsView->refreshData();
    statusBar()->showMessage("Données actualisées", 3000);
}

void MainWindow::onTabChanged(int index)
{
    QString tabName;
    switch (index) {
        case 0: tabName = "Gestion des Clients"; break;
        case 1: tabName = "Gestion des Commandes"; break;
        case 2: tabName = "Statistiques"; break;
        default: tabName = "Module inconnu"; break;
    }
    statusBar()->showMessage(QString("Module actif: %1").arg(tabName));
}

void MainWindow::closeEvent(QCloseEvent *event)
{
    QMessageBox::StandardButton reply = QMessageBox::question(this,
        "Confirmation de fermeture",
        "Êtes-vous sûr de vouloir quitter l'application ?",
        QMessageBox::Yes | QMessageBox::No, QMessageBox::No);

    if (reply == QMessageBox::Yes) {
        DatabaseManager::instance().close();
        event->accept();
    } else {
        event->ignore();
    }
}
