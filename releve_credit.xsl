<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/">
        <html>
            <head>
                <title>Opérations de Crédit</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 20px; }
                    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
                    th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
                    th { background-color: #4CAF50; color: white; }
                    tr:nth-child(even) { background-color: #f2f2f2; }
                    .credit { color: green; font-weight: bold; }
                </style>
            </head>
            <body>
                <h1>Opérations de Crédit</h1>
                <table>
                    <tr>
                        <th>Date</th>
                        <th>Type</th>
                        <th>Description</th>
                        <th>Montant</th>
                    </tr>
                    <xsl:for-each select="releve/operations/operation[@type='CREDIT']">
                        <tr>
                            <td><xsl:value-of select="@date"/></td>
                            <td><xsl:value-of select="@type"/></td>
                            <td><xsl:value-of select="@description"/></td>
                            <td class="credit"><xsl:value-of select="@montant"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
                <p><strong>Nombre d'opérations de crédit : </strong> <xsl:value-of select="count(releve/operations/operation[@type='CREDIT'])"/></p>
                <p><strong>Total Crédit : </strong> <span class="credit"><xsl:value-of select="sum(releve/operations/operation[@type='CREDIT']/@montant)"/></span></p>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
