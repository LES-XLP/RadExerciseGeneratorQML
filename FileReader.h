#ifndef FILEREADER_H
#define FILEREADER_H

#include <QDebug>
#include <QString>
#include <QFile>
#include <QXmlStreamReader>
#include <QStringList>
#include <QMap>

class FileReader
{
public:
    FileReader();

    QStringList readAirportXml(const QString &filepath);
    QMap<QString, QStringList> readRunwayXml(const QString &filepath);

};

#endif // FILEREADER_H
