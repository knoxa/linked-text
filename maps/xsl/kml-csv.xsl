<?xml version="1.0" ?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"  xmlns:kml="http://www.opengis.net/kml/2.2">

<xsl:output method="text" encoding="UTF-8"/>

<xsl:template match="/">
	<xsl:text>label,longitude,latitude,url,id&#13;</xsl:text>
	<xsl:apply-templates select="//kml:Placemark" />
</xsl:template>

<xsl:template match="kml:Placemark">
	<xsl:value-of select="kml:name[1]"/><xsl:text>,</xsl:text>
	<xsl:value-of select="substring-before(kml:Point/kml:coordinates, ',')"/><xsl:text>,</xsl:text>
	<xsl:value-of select="substring-before(substring-after(kml:Point/kml:coordinates, ','), ',')"/><xsl:text>,</xsl:text>
	<xsl:value-of select="@about"/><xsl:text>,</xsl:text>
	<xsl:value-of select="generate-id()"/><xsl:text>&#13;</xsl:text>
</xsl:template>

</xsl:stylesheet>
