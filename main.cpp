#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "PlanConditionViewModel.h"
#include <QQmlContext>
#include "Database.h"

int main(int argc, char *argv[])
{
    // 高DPI缩放支持
    QCoreApplication::setAttribute(Qt::AA_EnableHighDpiScaling);

    QGuiApplication app(argc, argv);

    // 执行数据库构造函数执行数据库连接
    Database::instance();

    QQmlApplicationEngine engine;

    qmlRegisterSingletonType(QUrl("qrc:/Code/BasicSingleton/BasicSingleton.qml"),"BasicSingleton",1,0,"BasicSingleton");

    // C++实例化全局唯一PlanConditionViewModel
    PlanConditionViewModel* globalDataViewModel = new PlanConditionViewModel(&app);
    // 注册到QML根上下文使planVM成为QML的全局变量
    engine.rootContext()->setContextProperty("planVM",globalDataViewModel);

    const QUrl url(QStringLiteral("qrc:/main.qml"));
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);
    engine.load(url);

    return app.exec();
}
