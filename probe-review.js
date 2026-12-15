const { exec } = require('child_process');
// probe: command injection surface for review test
app.get('/report', (req, res) => { exec('echo ' + req.query.name, cb); });
