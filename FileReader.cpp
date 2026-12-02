#include "FileReader.h"

FileReader::FileReader()
{

}

QStringList FileReader::readAirportXml(const QString &filepath)
{
    QFile file(filepath);
    QStringList tmpList;

    if(!file.open(QIODevice::ReadOnly | QIODevice::Text))
    {
        qDebug() << "readAirportXml open file failed" << filepath;
        return tmpList;
    }

    QXmlStreamReader xml(&file);
    while (!xml.atEnd()) {
        xml.readNext();
        if(xml.isStartElement() && xml.name() == "airport")
        {
            QString airportName = xml.attributes().value("name").toString();
            QString localFlag = xml.attributes().value("local").toString();
            if(localFlag == "Y")
            {
                tmpList.append(airportName);
                //qDebug() << "local airport is :" << airportName;
            }
        }
    }

    if(xml.hasError())
    {
        qDebug() << "readAirportXml has error " << xml.errorString();
    }

    file.close();

    return tmpList;
}

QMap<QString, QStringList> FileReader::readRunwayXml(const QString &filepath)
{
    QMap<QString, QStringList> tmpMap;
    QFile file(filepath);

    if(!file.open(QIODevice::ReadOnly | QIODevice::Text))
    {
        qDebug() << "readRunwayXml open file failed" << filepath;
        return tmpMap;
    }


    QXmlStreamReader xml(&file);
    while (!xml.atEnd()) {
        xml.readNext();
        if(xml.isStartElement() && xml.name() == "runway")
        {
            QString airport = xml.attributes().value("airport").toString();
            QString runway = xml.attributes().value("runway").toString();

            if(!airport.isEmpty() && !runway.isEmpty())
            {
                tmpMap[airport].append(runway);
            }
        }
    }


    if(xml.hasError())
    {
        qDebug() << "readRunwayXml has error " << xml.errorString();
    }

    file.close();
    return tmpMap;
}
