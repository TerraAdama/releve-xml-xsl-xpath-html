<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0">
    <xsl:template match="/">
        <html>
            <head>
                <title>Releve</title>
            </head>
            <body>
                <h3>Releve du compte : <xsl:value-of select="releve/@rib"/> </h3>
                <h3>Date du releve : <xsl:value-of select="releve/dateReleve"/> </h3>
                <h3>Solde : <xsl:value-of select="releve/solde"/> </h3>
                <xsl:for-each select="releve/operations">
                    <h3>Liste des operations du <xsl:value-of select="@dateDebut"/> Au <xsl:value-of select="@dateFin"/></h3>
                    <table border="1" width="90%">
                        <tr>
                            <td>Type</td>
                            <td>Date</td>
                            <td>Montant</td>
                            <td>Description</td>
                        </tr>
                        <xsl:for-each select="operation">
                            <tr>
                                <td><xsl:value-of select="@type"/></td>
                                <td><xsl:value-of select="@date"/></td>
                                <td><xsl:value-of select="@montant"/></td>
                                <td><xsl:value-of select="@description"/></td>
                            </tr>
                        </xsl:for-each>
                        <tr>
                            <td colspan="2">Total des opérations de DEBIT</td>
                            <td colspan="2">
                                <xsl:value-of
                                    select="sum(operation[@type='DEBIT']/@montant)"
                                />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">Total des opérations de CREDIT</td>
                            <td colspan="2">
                                <xsl:value-of
                                    select="sum(operation[@type='CREDIT']/@montant)"
                                />
                            </td>
                        </tr>
                    </table>
                </xsl:for-each>
                
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>