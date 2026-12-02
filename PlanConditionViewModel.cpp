#include "PlanConditionViewModel.h"
#include "QDebug"

PlanConditionViewModel::PlanConditionViewModel(QObject *parent) : QObject(parent)
{
    // 变量初始化
    m_airport = "";
    m_runway = "";
    m_procedure = "";
    m_isDepPlan = false;
    m_procedureType = "STAR";
    m_appearLocation = "";
    m_appearTime = "000000";
    m_planNumber = 0;
    m_fixedSpanMinute = 0;
    m_fixedSpanSecond = 0;
    m_randomSpanDownMinute = 0;
    m_randomSpanUpMinute = 0;
    m_fixedLevel = 0;
    m_randomDownLevel = 0;
    m_randomUpLevel = 0;
    m_appearSpeed = 0;
    m_isRandomLevel = false;
    m_isRandomTime = false;

    loadAirportList();
    m_sidStarBaseInfoList = Database::instance().getSidStarBaseInfo();
    m_planGenerator = &PlanGenerator::instance();
}

QString PlanConditionViewModel::airport() const
{
    return m_airport;
}

void PlanConditionViewModel::setAirport(const QString &val)
{
    if(m_airport != val)
    {
        m_airport = val;
        emit airportChanged();
        loadRunwayListByAirport(m_airport);
    }
}

QString PlanConditionViewModel::runway() const
{
    return m_runway;
}

void PlanConditionViewModel::setRunway(const QString &val)
{
    if(m_runway != val)
    {
        m_runway = val;
        emit runwayChanged();
        loadProcedureListByAirportAndRuwayAndType(m_airport, m_runway,m_procedureType);
    }
}

int PlanConditionViewModel::planNumber() const
{
    return m_planNumber;
}

void PlanConditionViewModel::setPlanNumber(int val)
{
    if(m_planNumber != val)
    {
        m_planNumber = val;
        emit planNumberChanged();
    }
}

void PlanConditionViewModel::loadAppearLocationByProcedure()
{
    QList<SidStarPointInfo> pointList =
            Database::instance().getSidStarPoints(m_procedure,m_procedureType);

    m_procedurePointList.clear();
    for (const SidStarPointInfo &info : pointList)
    {
        m_procedurePointList.append(info.pointName);
    }
    emit appearPointListChanged();


    if(m_procedurePointList.isEmpty())
    {
        setAppearLocation("");
    }
}

QString PlanConditionViewModel::procedure() const
{
    return m_procedure;
}

void PlanConditionViewModel::setProcedure(const QString &val)
{
    if(m_procedure != val)
    {
        for(const sidStarBaseInfo &qdebugInfo : m_sidStarBaseInfoList)
        {
            if(qdebugInfo.procedureName == val && val != "")
            {
                if(qdebugInfo.procedureAssociatedAirports.isEmpty())
                {
                    emit showQmlMessageWindow("info","所选程序无关联机场数据，请重新选择程序！");
                    m_procedure.clear();
                    loadAppearLocationByProcedure();
                    emit procedureChanged();
                    return;
                }
            }
        }
        m_procedure = val;
        loadAppearLocationByProcedure();
        emit procedureChanged();
        return;
    }
}

QString PlanConditionViewModel::appearLocation() const
{
    return m_appearLocation;
}

void PlanConditionViewModel::setAppearLocation(const QString &val)
{
    if(m_appearLocation != val)
    {
        m_appearLocation = val;
        emit appearLocationChanged();
    }
}

QString PlanConditionViewModel::appearTime() const
{
    return m_appearTime;
}

void PlanConditionViewModel::setAppearTime(const QString &val)
{
    if(m_appearTime != val)
    {
        m_appearTime = val;
        emit appearTimeChanged();
    }
}

bool PlanConditionViewModel::isRandomTime() const
{
    return m_isRandomTime;
}

void PlanConditionViewModel::setIsRandomTime(bool val)
{
    if(m_isRandomTime != val)
    {
        m_isRandomTime = val;
        emit isRandomTimeChanged();
    }
}

int PlanConditionViewModel::fixedSpanMinute() const
{
    return m_fixedSpanMinute;
}

void PlanConditionViewModel::setFixedSpanMinute(int val)
{
    if(m_fixedSpanMinute != val)
    {
        m_fixedSpanMinute = val;
        emit fixedSpanMinuteChanged();
    }
}

int PlanConditionViewModel::fixedSpanSecond() const
{
    return m_fixedSpanSecond;
}

void PlanConditionViewModel::setFixedSpanSecond(int val)
{
    if(m_fixedSpanSecond != val)
    {
        m_fixedSpanSecond = val;
        emit fixedSpanSecondChanged();
    }
}

int PlanConditionViewModel::randomSpanDownMinute() const
{
    return m_randomSpanDownMinute;
}

void PlanConditionViewModel::setRandomSpanDownMinute(int val)
{
    if(m_randomSpanDownMinute != val)
    {
        m_randomSpanDownMinute = val;
        emit randomSpanDownMinuteChanged();
    }
}

int PlanConditionViewModel::randomSpanUpMinute() const
{
    return m_randomSpanUpMinute;
}

void PlanConditionViewModel::setRandomSpanUpMinute(int val)
{
    if(m_randomSpanUpMinute != val)
    {
        m_randomSpanUpMinute = val;
        emit randomSpanUpMinuteChanged();
    }
}

bool PlanConditionViewModel::isRandomLevel() const
{
    return m_isRandomLevel;
}

void PlanConditionViewModel::setIsRandomLevel(bool val)
{
    if(m_isRandomLevel != val)
    {
        m_isRandomLevel = val;
        emit isRandomLevelChanged();
    }
}

int PlanConditionViewModel::fixedLevel() const
{
    return m_fixedLevel;
}

void PlanConditionViewModel::setFixedLevel(int val)
{
    if(m_fixedLevel != val)
    {
        m_fixedLevel = val;
        emit fixedLevelChanged();
    }
}

int PlanConditionViewModel::randomDownLevel() const
{
    return m_randomDownLevel;
}

void PlanConditionViewModel::setRandomDownLevel(int val)
{
    if(m_randomDownLevel != val)
    {
        m_randomDownLevel = val;
        emit randomDownLevelChanged();
    }
}

int PlanConditionViewModel::randomUpLevel() const
{
    return m_randomUpLevel;
}

void PlanConditionViewModel::setRandomUpLevel(int val)
{
    if(m_randomUpLevel != val)
    {
        m_randomUpLevel = val;
        emit randomUpLevelChanged();
    }
}

int PlanConditionViewModel::appearSpeed() const
{
    return m_appearSpeed;
}

void PlanConditionViewModel::setAppearSpeed(int val)
{
    if(m_appearSpeed != val)
    {
        m_appearSpeed = val;
        emit appearSpeedChanged();
    }
}

QStringList PlanConditionViewModel::airportList() const
{
    return  m_airportList;
}

QStringList PlanConditionViewModel::runwayList() const
{
    return  m_runwayList;
}

QStringList PlanConditionViewModel::procedureList() const
{
    return  m_procedureList;
}

QStringList PlanConditionViewModel::appearPointList() const
{
    return  m_procedurePointList;
}

QVariantList PlanConditionViewModel::qmlTableDisplayList() const
{
    return  m_qmlTableDisplayList;
}


void PlanConditionViewModel::resetAllCondition()
{
    qDebug() << "resetAllCondition";
    setAirport("");
    setRunway("");
    setPlanNumber(0);
    setProcedure("");
    setAppearLocation("");
    setAppearTime("000000");
    setFixedSpanMinute(0);
    setFixedSpanSecond(0);
    setRandomSpanDownMinute(0);
    setRandomSpanUpMinute(0);
    setFixedLevel(0);
    setRandomDownLevel(0);
    setRandomUpLevel(0);
    setAppearSpeed(0);
}

QString PlanConditionViewModel::checkParameter()
{
    if(m_airport.isEmpty())
        return "请选择本地机场!";

    if(m_runway.isEmpty())
        return "请选择使用跑道!";

    if(m_planNumber <= 0)
        return "生成计划数量应大于0!";

    if(m_procedure.isEmpty())
        return "请选择飞行程序!";

    if(m_appearLocation.isEmpty())
        return "请选择或填写出现位置!";

    if(!isRandomLevel())
    {
        if(m_fixedLevel <= 0)
        {
            return "固定出现高度需大于0!";
        }
    }
    else
    {
        if(m_randomDownLevel <= 0 || m_randomUpLevel <= 0)
        {
            return "随机出现高度需大于0!";
        }
        if(m_randomDownLevel >= m_randomUpLevel)
        {
            return "随机出现高度下限需要低于上限!";
        }
    }

    return "";
}

void PlanConditionViewModel::updateQmlTableDisplay()
{
    m_qmlTableDisplayList.clear();
    const QList<FlightPlan> &planList = m_planGenerator->planlist();

    for(const FlightPlan &plan : planList)
    {
        QVariantMap row;
        row["type"] = plan.depOrArrType;
        row["acid"] = plan.acid;
        row["airtype"] = plan.aircraftType;
        row["depAirport"] = plan.depAirport;
        row["arrAirport"] = plan.arrAirport;
        row["appearTime"] = plan.appearTime;
        row["appearLocation"] = plan.appearLocation;
        row["appearAlt"] = plan.appearAltitude;
        row["route"] = plan.route;

        m_qmlTableDisplayList.append(row);
    }

    emit qmlTableDisplayListChanged();
    qDebug() << __FILE__ << __LINE__ << "updateQmlTableDisplay OK!";
}


void PlanConditionViewModel::loadAirportList()
{
    m_airportList = m_fileReader.readAirportXml("/home/atc/config/DBMS_ATC/data1/public_data/airport.xml");
    emit airportListChanged();
}

void PlanConditionViewModel::loadRunwayListByAirport(const QString &airport)
{
    QMap<QString, QStringList> runwayMap = m_fileReader.readRunwayXml("/home/atc/config/DBMS_ATC/data1/public_data/runway.xml");
    m_runwayList = runwayMap.value(airport);

    /*
    if(!m_runwayList.isEmpty())
    {
        setRunway(m_runwayList[0]);
    }
    */

    emit runwayListChanged();
}

void PlanConditionViewModel::loadProcedureListByAirportAndRuwayAndType(const QString &airport, const QString &runway,const QString &type)
{
    m_procedureList.clear();
    //qDebug() << airport << runway << type;

    for(const sidStarBaseInfo &qdebugInfo : m_sidStarBaseInfoList)
    {
        //qDebug() << qdebugInfo.procedureName << qdebugInfo.procedureAirport << qdebugInfo.procedureRunway << qdebugInfo.procedureType << qdebugInfo.procedureAssociatedAirports;
        if(qdebugInfo.procedureAirport == airport && qdebugInfo.procedureRunway == runway && qdebugInfo.procedureType == type)
        {
            m_procedureList.append(qdebugInfo.procedureName);
        }
    }


    if(m_procedureList.isEmpty())
    {
        if(runway != "")
        {
            emit showQmlMessageWindow("info","所选跑道无对应类型程序，请检查程序基础数据！");
            m_runway.clear();
            emit runwayChanged();
        }
    }

    emit procedureListChanged();
}


/*
 * UI点击按钮时调用
 * 作用：
 * 1. 从VM拿所有UI数据转换成 PlanCondition
 * 2. 交给后续业务层处理
*/
QString PlanConditionViewModel::submit()
{
    // 构造“数据快照”（核心思想）
    PlanCondition cond;
    cond.airport = m_airport;
    cond.runway = m_runway;
    cond.planNumber = m_planNumber;
    cond.procedure = m_procedure;
    cond.procedureType = m_procedureType;
    cond.appearLocation = m_appearLocation;
    cond.appearTime = m_appearTime;
    cond.isRandomTime = m_isRandomTime;
    cond.fixedSpanMinute = m_fixedSpanMinute;
    cond.fixedSpanSecond = m_fixedSpanSecond;
    cond.randomSpanDownMinute = m_randomSpanDownMinute;
    cond.randomSpanUpMinute = m_randomSpanUpMinute;
    cond.isRandomLevel = m_isRandomLevel;
    cond.fixedLevel = m_fixedLevel;
    cond.randomDownLevel = m_randomDownLevel;
    cond.randomUpLevel = m_randomUpLevel;
    cond.appearSpeed = m_appearSpeed;

    // 检查数据合理性
    QString errorMessage = checkParameter();
    if(!errorMessage.isEmpty())
    {
        return errorMessage;
    }

    // 调用业务层进行计划生成
    m_planGenerator->generateMockData(cond);
    updateQmlTableDisplay();


    // 返回结果给QML
    return "";
}

void PlanConditionViewModel::removePlan(int index)
{
    if(index < 0 || index > m_qmlTableDisplayList.size())
    {
        return;
    }

    if(!m_planGenerator->removePlan(index))
    {
        return;
    }

    updateQmlTableDisplay();
}

void PlanConditionViewModel::removeAllPlans()
{
    qDebug() << "void PlanConditionViewModel::removeAllPlan()";
    m_planGenerator->removeAllPlans();
    updateQmlTableDisplay();
}

void PlanConditionViewModel::getIsDepOrArrPlan(bool value)
{
    m_isDepPlan = value;
    if(m_isDepPlan)
    {
        m_procedureType = "SID";
    }
    else {
        m_procedureType = "STAR";
    }
    loadProcedureListByAirportAndRuwayAndType(m_airport,m_runway,m_procedureType);
}
