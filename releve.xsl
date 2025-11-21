<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/">
        <html>
            <head>
                <title>Relevé Bancaire</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 20px; }
                    .header { margin-bottom: 20px; border: 1px solid #ddd; padding: 10px; border-radius: 5px; background-color: #f9f9f9; }
                    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
                    th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
                    th { background-color: #4CAF50; color: white; }
                    tr:nth-child(even) { background-color: #f2f2f2; }
                    .totals { margin-top: 20px; font-weight: bold; }
                    .credit { color: green; }
                    .debit { color: red; }
                </style>
            </head>
            <body>
                <h1>Relevé de Compte</h1>
                
                <div class="header">
                    <p><strong>RIB :</strong> <xsl:value-of select="releve/@RIB"/></p>
                    <p><strong>Date du relevé :</strong> <xsl:value-of select="releve/dateReleve"/></p>
                    <p><strong>Solde :</strong> <xsl:value-of select="releve/solde"/></p>
                    <p><strong>Période :</strong> Du <xsl:value-of select="releve/operations/@dateDebut"/> au <xsl:value-of select="releve/operations/@dateFin"/></p>
                </div>

                <table>
                    <tr>
                        <th>Date</th>
                        <th>Type</th>
                        <th>Description</th>
                        <th>Montant</th>
                    </tr>
                    <xsl:for-each select="releve/operations/operation">
                        <tr>
                            <td><xsl:value-of select="@date"/></td>
                            <td><xsl:value-of select="@type"/></td>
                            <td><xsl:value-of select="@description"/></td>
                            <td>
                                <xsl:attribute name="class">
                                    <xsl:if test="@type='CREDIT'">credit</xsl:if>
                                    <xsl:if test="@type='DEBIT'">debit</xsl:if>
                                </xsl:attribute>
                                <xsl:value-of select="@montant"/>
                            </td>
                        </tr>
                    </xsl:for-each>
                </table>

                <div class="totals">
                    <p>Total Crédit : <span class="credit"><xsl:value-of select="sum(releve/operations/operation[@type='CREDIT']/@montant)"/></span></p>
                    <p>Total Débit : <span class="debit"><xsl:value-of select="sum(releve/operations/operation[@type='DEBIT']/@montant)"/></span></p>
                </div>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
