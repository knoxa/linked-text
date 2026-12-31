<?xml version="1.0"?>
<xsl:stylesheet xmlns="http://www.w3.org/1999/xhtml" xmlns:html="http://www.w3.org/1999/xhtml" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" exclude-result-prefixes="html" version="1.0">

<!-- 
	"Text Extraction"
 -->
<xsl:output method="xml" indent="yes"/>

<xsl:template match="/">
<html>
<head>
<title>Input</title>
</head>
<body>
	<xsl:apply-templates select="//html:td[@class = 'event']"/>
</body>
</html>
</xsl:template>

<xsl:template match="html:td">
	<p><xsl:value-of select="normalize-space(.)"/></p>
</xsl:template>

</xsl:stylesheet>
