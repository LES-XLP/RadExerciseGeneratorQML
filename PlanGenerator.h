#ifndef PLANGENERATOR_H
#define PLANGENERATOR_H

#include <QObject>
#include <QString>
#include <QDebug>


// 业务输入数据,即UI → 业务层
struct PlanCondition
{
    QString airport;          // 机场
    QString runway;           // 跑道
    int planNumber;           // 计划数量

    QString procedure;        // 程序
    QString procedureType;    // 程序类型
    QString appearLocation;   // 出现位置
    QString appearTime;       // 出现时间

    // 时间间隔
    bool isRandomTime;
    int fixedSpanMinute;
    int fixedSpanSecond;
    int randomSpanDownMinute;
    int randomSpanUpMinute;

    // 高度
    bool isRandomLevel;
    int fixedLevel;
    int randomDownLevel;
    int randomUpLevel;

    // 速度
    int appearSpeed;
};


struct FlightPlan
{
    QString depOrArrType;
    QString acid;
    QString aircraftType;
    QString depAirport;
    QString arrAirport;
    QString appearTime;
    QString appearLocation;
    QString appearAltitude;
    QString route;
};

class PlanGenerator : public QObject
{
    Q_OBJECT
public:

    // 单例（全局唯一实例）
    static PlanGenerator& instance();

    void printCondition(const PlanCondition &cond);

    void generateMockData(const PlanCondition &cond);

    bool removePlan(int index);
    void removeAllPlans();

    const QList<FlightPlan> &planlist() const;

signals:


private:
    PlanGenerator() = default;  // 禁止外部创建
    QList<FlightPlan> m_planList;
};


#endif // PLANGENERATOR_H
