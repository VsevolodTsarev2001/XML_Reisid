<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

	<xsl:output method="html" indent="yes" encoding="UTF-8" />

	<xsl:template match="/Reisid">
		<html>
			<head>
				<title>Reisid</title>
				<style>
					table {
					border-collapse: collapse;
					width: 100%;
					font-family: Arial, sans-serif;
					}
					th, td {
					border: 1px solid #333;
					padding: 8px;
					text-align: left;
					}
					th {
					background-color: #666;
					color: white;
					}
					tr:nth-child(odd) {
					background-color: #f9f9f9;
					}
					tr:nth-child(even) {
					background-color: #e9e9e9;
					}
					.highlight {
					background-color: yellow;
					}
				</style>
			</head>
			<body>
				<h2>Reiside nimekiri</h2>
				<table>
					<thead>
						<tr>
							<th>Sihtkoht</th>
							<th>Transport</th>
							<th>Reisi info</th>
							<th>Kontakt</th>
							<th>Kogumaksumus</th>
						</tr>
					</thead>
					<tbody>
						<xsl:for-each select="Reis">
							<xsl:sort select="number(Lennuinfo/Kestus)" data-type="number" order="ascending" />
							<tr>
								<td>
									<xsl:value-of select="@sihtkoht" />
								</td>
								<td>
									<xsl:value-of select="@transport" />
								</td>
								<td>
									<ul style="margin:0; padding-left: 18px;">
										<li>
											Lennujaam: <xsl:value-of select="Lennuinfo/Lennujaam" />
										</li>
										<li>
											Hind:
											<xsl:choose>
												<xsl:when test="number(Lennuinfo/Kestus) &gt; 3">
													<span class="highlight">
														<xsl:value-of select="Lennuinfo/Hind" />
													</span>
												</xsl:when>
												<xsl:otherwise>
													<xsl:value-of select="Lennuinfo/Hind" />
												</xsl:otherwise>
											</xsl:choose>
										</li>
										<li>
											Kestus: <xsl:value-of select="Lennuinfo/Kestus" />
										</li>
									</ul>
								</td>
								<td>
									<ul style="margin:0; padding-left: 18px; background-color: yellow; padding: 5px;">
										<li>
											Nimi: <xsl:value-of select="Kontakt/Nimi" />
										</li>
										<li>
											Keel: <xsl:value-of select="Kontakt/Keel" />
										</li>
										<li>
											Email: <xsl:value-of select="Kontakt/Email" />
										</li>
									</ul>
								</td>
								<td>
									<xsl:variable name="hindVal" select="number(Lennuinfo/Kestus) * 10" />
									<xsl:variable name="transportVal" select="100" />
									<xsl:variable name="majutusVal" select="50" />
									<xsl:variable name="ekskursioonidVal" select="30" />
									<xsl:variable name="muudKuludVal" select="20" />
									<xsl:value-of select="$hindVal + $transportVal + $majutusVal + $ekskursioonidVal + $muudKuludVal" />
								</td>
							</tr>
						</xsl:for-each>
					</tbody>
				</table>
			</body>
		</html>
	</xsl:template>

</xsl:stylesheet>
