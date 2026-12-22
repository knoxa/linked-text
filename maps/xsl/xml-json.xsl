<?xml version="1.0" ?>

<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text" encoding="UTF-8"/>


<xsl:template match="*[@type = 'OBJECT']">
	<xsl:apply-templates select="@name"/>
	<xsl:text>{</xsl:text>
		<xsl:apply-templates select="*"/>
	<xsl:text>}</xsl:text>
	<xsl:apply-templates select="following-sibling::*[1]" mode="comma"/>
</xsl:template>

<xsl:template match="*[@type = 'ARRAY']">
	<xsl:apply-templates select="@name"/>
	<xsl:text>[</xsl:text>
		<xsl:apply-templates select="*"/>
	<xsl:text>]</xsl:text>
	<xsl:apply-templates select="following-sibling::*[1]" mode="comma"/>
</xsl:template>

<xsl:template match="object[@type = 'STRING']">
	<xsl:apply-templates select="@name"/>
	<xsl:text>&quot;</xsl:text><xsl:value-of select="."/><xsl:text>&quot;</xsl:text>
	<xsl:apply-templates select="following-sibling::*[1]" mode="comma"/>
</xsl:template>

<xsl:template match="object[@type = 'NUMBER']">
	<xsl:apply-templates select="@name"/>
	<xsl:value-of select="."/>
	<xsl:apply-templates select="following-sibling::*[1]" mode="comma"/>
</xsl:template>

<xsl:template match="item[@type = 'STRING']">
	<xsl:text>&quot;</xsl:text><xsl:value-of select="."/><xsl:text>&quot;</xsl:text>
	<xsl:apply-templates select="following-sibling::*[1]" mode="comma"/>
</xsl:template>

<xsl:template match="item[@type = 'NUMBER']">
	<xsl:value-of select="."/>
	<xsl:apply-templates select="following-sibling::*[1]" mode="comma"/>
</xsl:template>


<xsl:template match="@name">
	<xsl:text>&quot;</xsl:text><xsl:value-of select="."/><xsl:text>&quot;:</xsl:text>
</xsl:template>

<xsl:template match="*" mode="comma">
	<xsl:text>, </xsl:text>
</xsl:template>

</xsl:stylesheet>
