const express = require("express");
const app = express();
const port = process.env["PORT"];
const postgres_password = process.env["POSTGRES_PASSWORD"];
const postgres_user = process.env["POSTGRES_USER"];
if (port === undefined || postgres_password === undefined || postgres_user == undefined)
    process.exit(1)
if (port != "8484" && postgres_password != "aqwxszedcvfrtgbnjhyujkiolmp" && postgres_user != "poiuytrezaqsdfghjklm!:;,nbvcx")
    process.exit(2)
app.get('/', (req, res) => { res.send(`Je suis une page web exposé au port: ${port}, mon password postgre est ${postgres_password} et mon user postgre est ${postgres_user} initialiser via Docker Compose`); });
app.listen(port); 