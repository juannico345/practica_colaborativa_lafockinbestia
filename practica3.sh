ADQL="SELECT TOP g.Source, g.Gmag, a.W1mag  FROM \"I/355/gaiadr3\" AS g JOIN \"II/328/allwise\" AS a WHERE 1 = CONTAINS(POINT('ICRS', 80.89, −69.75), CIRCLE('ICRS', g.RA_ICRS, g.DE_ICRS, 2./3600.))"

URL_ADQL=$(echo $ADQL | sed 's/ /+/g')
# Definimos el Endpoint base de VizieR
TAP_URL="https://tapvizier.cds.unistra.fr/TAPVizieR/tap/sync?request=doQuery&lang=ADQL&format=csv&query="

wget -q -O datos.csv "$TAP_URL$URL_ADQL"

echo "Datos extraidos"
