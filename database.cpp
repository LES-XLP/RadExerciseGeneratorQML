#include "Database.h"

Database &Database::instance()
{
    static Database instance;
    return instance;
}

Database::Database()
{
    // 对象创建时自动初始化数据库连接，必须先调用instance
    createDataBaseConnection();
}

/*************************************************
 * function  ==> 建立数据库连接
 * author    ==> smallGift
 * date      ==> 2025.06.04
 * parameter ==> null
*************************************************/
bool Database::createDataBaseConnection()
{
    m_db = QSqlDatabase::addDatabase("QOCI", QStringLiteral("ATCDB"));
    m_db.setPort(ORA_PORT);
    m_db.setHostName(ORA_IP);
    m_db.setDatabaseName(ORA_DATABSENAME);
    m_db.setUserName(ORA_USER);
    m_db.setPassword(ORA_PWD);

    if(!m_db.open())
    {
        qDebug()<< m_db.lastError();
        return false;
    }
    else
    {
        qDebug()<<"Connect to oracle success!";

    }
    return true;
}


QList<sidStarBaseInfo> Database::getSidStarBaseInfo()
{
    QList<sidStarBaseInfo> tmpList;
    QSqlQuery query(m_db);
    QString sql = "SELECT SNAME,AIRPORT,RUNWAY,TYPE,AIRPORTS FROM DATA1.SIM_SIDSTAR";

    if(!query.exec(sql))
    {
        qDebug() <<"getSidStarBaseInfo failed" << query.lastError().text();
        return tmpList;
    }

    while (query.next()) {
        sidStarBaseInfo info;
        info.procedureName = query.value("SNAME").toString();
        info.procedureAirport = query.value("AIRPORT").toString();
        info.procedureRunway = query.value("RUNWAY").toString();
        info.procedureType = query.value("TYPE").toString();
        info.procedureAssociatedAirports = query.value("AIRPORTS").toString();

        tmpList.append(info);
    }

    return tmpList;
}


QList<SidStarPointInfo> Database::getSidStarPoints(const QString &sname, const QString &type)
{
    QList<SidStarPointInfo> pointList;
    QString viewName;
    if(type == "SID"){
        viewName = "DATA1.SIM_V_SID";
    }
    else {
        viewName = "DATA1.SIM_V_STAR";
    }

    QSqlQuery query(m_db);
    QString sql =
        "SELECT "
        "NVL(PNAME, '#') AS PNAME, "
        "NVL(LATITUDE, '#') AS LATITUDE, "
        "NVL(LONGITUDE, '#') AS LONGITUDE "
        "FROM " + viewName + " "
        "WHERE SNAME = :sname "
        "ORDER BY TO_NUMBER(POINTNO)";

    query.prepare(sql);
    query.bindValue(":sname", sname);

    if (!query.exec())
    {
        qDebug() << "点位查询失败："
                 << query.lastError().text();
        return pointList;
    }

    while (query.next())
    {
        SidStarPointInfo info;
        info.pointName = query.value("PNAME").toString();
        info.latitude = query.value("LATITUDE").toString();
        info.longitude = query.value("LONGITUDE").toString();
        pointList.append(info);
    }

    return pointList;
}

