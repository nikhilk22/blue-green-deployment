const express = require('express');
const app = express();
const port = process.env.PORT || 3000;

// Return commit/tag for debugging
const VERSION = process.env.APP_VERSION || 'dev';
  
app.get('/health', (req, res) => {
   res.json({ status: 'ok', version: VERSION });
});
 
app.get('/api/greet', (req, res) => {
    res.json({ message: `Hello from version ${VERSION}` });
});

app.listen(port, () => {
    console.log(`App listening on port ${port}, version=${VERSION}`);
});
