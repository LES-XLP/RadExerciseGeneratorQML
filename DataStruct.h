#ifndef DATASTRUCT_H
#define DATASTRUCT_H

#include <QString>

/********************存放多个文件都需要了解用到的变量*********************************/

struct sidStarBaseInfo
{
    QString procedureName;
    QString procedureAirport;
    QString procedureRunway;
    QString procedureType;
    QString procedureAssociatedAirports;
};

struct SidStarPointInfo
{
    QString pointName;
    QString latitude;
    QString longitude;
};


#endif // DATASTRUCT_H
