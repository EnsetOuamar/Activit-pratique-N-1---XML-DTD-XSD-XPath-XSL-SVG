<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="xml" indent="no" omit-xml-declaration="yes"/>
    
    <xsl:template match="/">
        <svg xmlns="http://www.w3.org/2000/svg" width="100%" height="700px">
            
            <line x1="100" y1="50" x2="100" y2="600" stroke="blue" stroke-width="2"/>
            <line x1="100" y1="600" x2="1100" y2="600" stroke="blue" stroke-width="2"/>
            
            <xsl:for-each select="meteo/mesure[1]/ville">
                
                <xsl:variable name="pos" select="position() * 120 + 50"/>
                <xsl:variable name="tempHeight" select="@temperature * 15"/>
                
                <rect width="40" stroke="blue" fill="orange"
                    x="{$pos}"
                    y="{600 - $tempHeight}"
                    height="{$tempHeight}">
                    
                    <animate attributeName="height" dur="2s" from="0" to="{$tempHeight}" fill="freeze" />
                    <animate attributeName="y" dur="2s" from="600" to="{600 - $tempHeight}" fill="freeze" />
                </rect>
                
                <text fill="blue" font-weight="bold"
                    x="{$pos + 20}"
                    y="625"
                    text-anchor="middle">
                    <xsl:value-of select="@nom"/>
                </text>
                
                <text fill="black"
                    x="{$pos + 20}"
                    y="{600 - $tempHeight - 10}"
                    text-anchor="middle">
                    <xsl:value-of select="@temperature"/>
                </text>
                
            </xsl:for-each>
        </svg>
    </xsl:template>
    
</xsl:stylesheet>