#include "PlanGenerator.h"
#include <QRandomGenerator>

PlanGenerator& PlanGenerator::instance()
{
    static PlanGenerator PG;
    return PG;
}


void PlanGenerator::printCondition(const PlanCondition& cond)
{
    qDebug() << "========== PlanService 收到数据 ==========";
    // ===== 基础信息 =====
    qDebug() << "[基础]";
    qDebug() << "机场:" << cond.airport;
    qDebug() << "跑道:" << cond.runway;
    qDebug() << "计划数量:" << cond.planNumber;

    // ===== 运行相关 =====
    qDebug() << "[程序]";
    qDebug() << "程序:" << cond.procedure;
    qDebug() << "程序类型:" << cond.procedureType;
    qDebug() << "出现位置:" << cond.appearLocation;
    qDebug() << "出现时间:" << cond.appearTime;

    // ===== 时间间隔 =====
    qDebug() << "[时间间隔]";
    qDebug() << "是否随机:" << cond.isRandomTime;
    qDebug() << "固定间隔:" << cond.fixedSpanMinute << "分"
             << cond.fixedSpanSecond << "秒";
    qDebug() << "随机范围:"
             << cond.randomSpanDownMinute
             << "~"
             << cond.randomSpanUpMinute;

    // ===== 高度 =====
    qDebug() << "[高度]";
    qDebug() << "是否随机:" << cond.isRandomLevel;
    qDebug() << "固定高度:" << cond.fixedLevel;
    qDebug() << "随机范围:"
             << cond.randomDownLevel
             << "~"
             << cond.randomUpLevel;

    // ===== 速度 =====
    qDebug() << "[速度]";
    qDebug() << "出现速度:" << cond.appearSpeed;

    qDebug() << "=========================================";

    return;
}

void PlanGenerator::generateMockData(const PlanCondition &cond)
{
    printCondition(cond);
    qDebug() << "num of need plan" << cond.planNumber;
    for(int i =0; i < cond.planNumber; i++)
    {
        FlightPlan plan;
        if(cond.procedureType == "SID")
        {
            plan.depOrArrType = "DEP";
        }
        else {
            plan.depOrArrType = "ARR";
        }

        plan.appearLocation = cond.appearLocation;

        plan.acid = "CCA1255";
        plan.aircraftType = "A320";
        plan.depAirport = "ZSSS";
        plan.arrAirport = "ZBAA";
        plan.appearTime = "00:01:00";
        plan.appearAltitude = "S0600";
        plan.route = "MADUK -> IKUBA -> BIPIM -> P343 -> YAMMI";

        m_planList.append(plan);
    }
    qDebug() << "new plan num = " << cond.planNumber << "all plannum = " << m_planList.size();
}

bool PlanGenerator::removePlan(int index)
{
    if(index < 0 || index >= m_planList.size())
    {
        return false;
    }

    m_planList.removeAt(index);
    return true;
}

void PlanGenerator::removeAllPlans()
{
    m_planList.clear();
}

const QList<FlightPlan> &PlanGenerator::planlist() const
{
    return m_planList;
}




