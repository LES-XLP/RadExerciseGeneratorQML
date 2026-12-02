#ifndef DATABASE_H
#define DATABASE_H

#include <QString>
#include <QList>
#include <QUuid>
#include <QDebug>
#include <QSqlQuery>
#include <QSqlError>
#include <QSqlDatabase> // 需在pro文件中QT += 添加sql否则无法包含该文件
#include <QStringList>
#include <DataStruct.h>

#define ORA_IP "192.28.4.1" //该参数在/home/oracle/app/network/admin/tnsnames.ora文件中查看
//#define ORA_IP "host1.a28.com" //该参数在/home/oracle/app/network/admin/tnsnames.ora文件中查看
#define ORA_DATABSENAME "dbms"
#define ORA_USER "atcdb"
#define ORA_PWD "ca2804"
#define ORA_PORT 1521


class Database
{
public:
    // 单例入口：保证全局只有一个数据库对象
    static Database &instance();
    // 初始化数据库连接
    bool createDataBaseConnection();

    QList<sidStarBaseInfo> getSidStarBaseInfo();
    QList<SidStarPointInfo> getSidStarPoints(const QString &sname, const QString &type);
private:
    // 构造函数私有，防止外部new
    Database();
    QSqlDatabase m_db;

};

#endif // DATABASE_H
