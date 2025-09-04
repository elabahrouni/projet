#include <QApplication>
#include <QMainWindow>
#include <QLabel>
#include <QPushButton>
#include <QVBoxLayout>
#include <QHBoxLayout>
#include <QDebug>

class SimpleMainWindow : public QMainWindow
{
    Q_OBJECT

private slots:
    void onButtonClicked() {
        static int counter = 0;
        counter++;
        m_label->setText(QString("Button clicked %1 times!\nQt Application is Working!").arg(counter));
    }

private:
    QLabel* m_label;
    QPushButton* m_button;

public:
    SimpleMainWindow(QWidget *parent = nullptr) : QMainWindow(parent) {
        setWindowTitle("QT WORKING - Logistics System Test");
        setGeometry(100, 100, 600, 400);

        QWidget* centralWidget = new QWidget(this);
        setCentralWidget(centralWidget);

        QVBoxLayout* layout = new QVBoxLayout(centralWidget);

        m_label = new QLabel("Qt Runtime Successfully Loaded!\nThis confirms your Qt installation is working.", centralWidget);
        m_label->setAlignment(Qt::AlignCenter);
        m_label->setStyleSheet("font-size: 20pt; color: green; font-weight: bold; margin: 20px;");

        m_button = new QPushButton("Test Button - Click Me!", centralWidget);
        m_button->setStyleSheet("font-size: 14pt; padding: 15px; margin: 20px;");

        layout->addWidget(m_label);
        layout->addWidget(m_button);

        connect(m_button, &QPushButton::clicked, this, &SimpleMainWindow::onButtonClicked);

        show();
        qDebug() << "Simple Qt application window created successfully";
    }
};

#include "simple_main.moc"

int main(int argc, char *argv[])
{
    QApplication a(argc, argv);
    SimpleMainWindow w;
    w.show();
    qDebug() << "Qt application starting...";
    return a.exec();
}