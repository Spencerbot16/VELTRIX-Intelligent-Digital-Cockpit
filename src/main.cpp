
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QUrl>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    app.setApplicationName("VELTRIX");
    app.setApplicationVersion("1.0.0");
    app.setOrganizationName("VELTRIX");

    QQmlApplicationEngine engine;

    const QUrl mainQmlUrl(
        QStringLiteral("qrc:/qt/qml/Veltrix/qml/Main.qml")
    );

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() {
            QCoreApplication::exit(EXIT_FAILURE);
        },
        Qt::QueuedConnection
    );

    engine.load(mainQmlUrl);

    return app.exec();
}
