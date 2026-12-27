<?xml version="1.0" ?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="xml" encoding="UTF-8"/>

<xsl:template match="/">
	<OBJECT>
		<STRING name="@id">Timeline</STRING>
		<STRING name="type">FeatureCollection</STRING>
		<STRING name="@context">https://w3id.org/locolligo/contexts/linkedplaces.jsonld</STRING>
		<ARRAY name="features">
			<xsl:apply-templates select="//li[contains(@class, 'timeline-item')]"/>
		</ARRAY>
	</OBJECT>
</xsl:template>

<xsl:template match="li">
	<OBJECT>
		<STRING name="@id"><xsl:value-of select=".//a[@class = 'button']/@href"/></STRING>
		<STRING name="type">Feature</STRING>
		<xsl:apply-templates select=".//div[@class = 'inner-wrap']"/>
		<xsl:apply-templates select=".//div[@class = 'image-wrap']"/>
		<OBJECT name="geometry">
			<STRING name="type">Point</STRING>
			<ARRAY name="coordinates">
				<NUMBER>10</NUMBER>
				<NUMBER>60</NUMBER>
			</ARRAY>
		</OBJECT>
	</OBJECT>
</xsl:template>

<xsl:template match="div[@class = 'inner-wrap']">
	<OBJECT name="properties">
		<STRING name="title"><xsl:value-of select="h3"/></STRING>
		<STRING name="url"><xsl:value-of select="concat('https://www.royalhampshireregiment.org/about-the-museum/timeline/#', ancestor::li[1]/@id)"/></STRING>
	</OBJECT>
	<ARRAY name="descriptions">
		<OBJECT>
			<STRING name="lang">en</STRING>
			<STRING name="value"><xsl:value-of select="normalize-space(p)"/></STRING>
		</OBJECT>
	</ARRAY>
</xsl:template>

<xsl:template match="div[@class = 'image-wrap']">
	<ARRAY name="depictions">
		<OBJECT>
			<STRING name="@id"><xsl:value-of select="img/@src"/></STRING>
			<STRING name="title"><xsl:value-of select="normalize-space(img/@alt)"/></STRING>
		</OBJECT>
	</ARRAY>
</xsl:template>


</xsl:stylesheet>
