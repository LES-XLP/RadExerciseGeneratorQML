#ifndef PLANCONDITIONVIEWMODEL_H
#define PLANCONDITIONVIEWMODEL_H

#include <QObject>
#include <QString>

#include "Database.h"
#include "PlanGenerator.h"
#include "FileReader.h"

class PlanConditionViewModel : public QObject
{
    Q_OBJECT
public:
    explicit PlanConditionViewModel(QObject *parent = nullptr);

    // 基础字段
    // 绑定声明：告诉QML这个属性存在，告诉C++怎么读写发信号
    // QML读取时调用airport，QML赋值时调用setAirport，数据变化时通知UI刷新airportChanged
    Q_PROPERTY(QString airport READ airport WRITE setAirport NOTIFY airportChanged)
    Q_PROPERTY(QString runway READ runway WRITE setRunway NOTIFY runwayChanged)
    Q_PROPERTY(int planNumber READ planNumber WRITE setPlanNumber NOTIFY planNumberChanged)
    Q_PROPERTY(QString procedure READ procedure WRITE setProcedure NOTIFY procedureChanged)
    Q_PROPERTY(QString appearLocation READ appearLocation WRITE setAppearLocation NOTIFY appearLocationChanged)
    Q_PROPERTY(QString appearTime READ appearTime WRITE setAppearTime NOTIFY appearTimeChanged)

    // 固定时间间隔
    Q_PROPERTY(bool isRandomTime READ isRandomTime WRITE setIsRandomTime NOTIFY isRandomTimeChanged)
    Q_PROPERTY(int fixedSpanMinute READ fixedSpanMinute WRITE setFixedSpanMinute NOTIFY fixedSpanMinuteChanged)
    Q_PROPERTY(int fixedSpanSecond READ fixedSpanSecond WRITE setFixedSpanSecond NOTIFY fixedSpanSecondChanged)
    // 随机时间间隔
    Q_PROPERTY(int randomSpanDownMinute READ randomSpanDownMinute WRITE setRandomSpanDownMinute NOTIFY randomSpanDownMinuteChanged)
    Q_PROPERTY(int randomSpanUpMinute READ randomSpanUpMinute WRITE setRandomSpanUpMinute NOTIFY randomSpanUpMinuteChanged)
    // 出现高度
    Q_PROPERTY(bool isRandomLevel READ isRandomLevel WRITE setIsRandomLevel NOTIFY isRandomLevelChanged)
    Q_PROPERTY(int fixedLevel READ fixedLevel WRITE setFixedLevel NOTIFY fixedLevelChanged)
    Q_PROPERTY(int randomDownLevel READ randomDownLevel WRITE setRandomDownLevel NOTIFY randomDownLevelChanged)
    Q_PROPERTY(int randomUpLevel READ randomUpLevel WRITE setRandomUpLevel NOTIFY randomUpLevelChanged)
    // 出现速度
    Q_PROPERTY(int appearSpeed READ appearSpeed WRITE setAppearSpeed NOTIFY appearSpeedChanged)

    // 暴露给QML的列表
    Q_PROPERTY(QStringList airportList READ airportList NOTIFY airportListChanged)
    Q_PROPERTY(QStringList runwayList READ runwayList NOTIFY runwayListChanged)
    Q_PROPERTY(QStringList procedureList READ procedureList NOTIFY procedureListChanged)
    Q_PROPERTY(QStringList appearPointList READ appearPointList NOTIFY appearPointListChanged)
    Q_PROPERTY(QVariantList qmlTableDisplayList READ qmlTableDisplayList NOTIFY qmlTableDisplayListChanged)

    // Getters / Setters
    QString airport() const;
    void setAirport(const QString &val);

    QString runway() const;
    void setRunway(const QString &val);

    int planNumber() const;
    void setPlanNumber(int val);

    QString procedure() const;
    void setProcedure(const QString &val);

    QString appearLocation() const;
    void setAppearLocation(const QString &val);

    QString appearTime() const;
    void setAppearTime(const QString &val);

    bool isRandomTime() const;
    void setIsRandomTime(bool val);

    int fixedSpanMinute() const;
    void setFixedSpanMinute(int val);

    int fixedSpanSecond() const;
    void setFixedSpanSecond(int val);

    int randomSpanDownMinute() const;
    void setRandomSpanDownMinute(int val);

    int randomSpanUpMinute() const;
    void setRandomSpanUpMinute(int val);

    bool isRandomLevel() const;
    void setIsRandomLevel(bool val);

    int fixedLevel() const;
    void setFixedLevel(int val);

    int randomDownLevel() const;
    void setRandomDownLevel(int val);

    int randomUpLevel() const;
    void setRandomUpLevel(int val);

    int appearSpeed() const;
    void setAppearSpeed(int val);




    // QML读取用
    QStringList airportList() const;
    QStringList runwayList() const;
    QStringList procedureList() const;
    QStringList appearPointList() const;
    QVariantList qmlTableDisplayList() const;

    Q_INVOKABLE void resetAllCondition();
    Q_INVOKABLE QString submit();// 提供给QML确认生成计划按钮调用
    Q_INVOKABLE void removePlan(int index);
    Q_INVOKABLE void removeAllPlans();
    Q_INVOKABLE void getIsDepOrArrPlan(bool value);


    void loadAppearLocationByProcedure();
    
signals:
    // 数据变化通知QML刷新UI
    void airportChanged();
    void runwayChanged();
    void planNumberChanged();
    void procedureChanged();
    void appearLocationChanged();
    void appearTimeChanged();
    void fixedSpanMinuteChanged();
    void fixedSpanSecondChanged();
    void randomSpanDownMinuteChanged();
    void randomSpanUpMinuteChanged();
    void fixedLevelChanged();
    void randomDownLevelChanged();
    void randomUpLevelChanged();
    void appearSpeedChanged();
    void isRandomLevelChanged();
    void isRandomTimeChanged();


    void airportListChanged();
    void runwayListChanged();
    void procedureListChanged();
    void appearPointListChanged();
    void qmlTableDisplayListChanged();

    void showQmlMessageWindow(const QString &type,const QString &text);

private:
    QString m_airport;
    QString m_runway;
    QString m_procedure;
    bool m_isDepPlan;
    QString m_appearLocation;
    QString m_appearTime;
    int m_planNumber;
    int m_fixedSpanMinute;
    int m_fixedSpanSecond;
    int m_isRandomTime;
    int m_randomSpanDownMinute;
    int m_randomSpanUpMinute;
    bool m_isRandomLevel;
    int m_fixedLevel;
    int m_randomDownLevel;
    int m_randomUpLevel;
    int m_appearSpeed;

    QStringList m_airportList;
    QStringList m_runwayList;
    QStringList m_procedureList;
    QStringList m_procedurePointList;
    QVariantList m_qmlTableDisplayList;


    QList<sidStarBaseInfo> m_sidStarBaseInfoList;
    QString m_procedureType;

    void loadAirportList(); // 初始化读取机场名称数据
    void loadRunwayListByAirport(const QString &airport);
    void loadProcedureListByAirportAndRuwayAndType(const QString &airport, const QString &runwa, const QString &type);
    QString checkParameter();
    void updateQmlTableDisplay();

    // 核心业务的单例引用
    PlanGenerator *m_planGenerator;
    FileReader m_fileReader;


private slots:

};

#endif // PLANCONDITIONVIEWMODEL_H
