<?xml version="1.0"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:html="http://www.w3.org/1999/xhtml" version="1.0">

<xsl:output method="xml" version="1.0" encoding="UTF-8" indent="no"/>

<xsl:template match="/">
<data>
	<xsl:apply-templates select="//html:article"/>
</data>
</xsl:template>

<xsl:template match="html:article">
<issue about="{@about}">
	<ref><xsl:value-of select="normalize-space(html:h2[1])"/></ref>
	<xsl:apply-templates select=".//html:p" mode="entry"/>
</issue>
</xsl:template>

<xsl:template match="html:p[html:span]" mode="entry">
<entry>
	<text><xsl:value-of select="normalize-space(.)"/></text>
	<xsl:apply-templates select=".//html:span[@class = 'person']"/>
</entry>
</xsl:template>

<xsl:template match="html:p" mode="entry"/>

<xsl:template match="html:span[@class = 'person']">
	<person>
		<xsl:choose>
			<xsl:when test="@content">
				<xsl:value-of select="normalize-space(@content)"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="normalize-space(.)"/>
			</xsl:otherwise>
		</xsl:choose>
	</person>
</xsl:template>

</xsl:stylesheet>
