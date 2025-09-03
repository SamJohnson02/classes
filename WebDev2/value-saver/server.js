const express = require('express');
const fs = require('fs');

const app = express();
app.use(express.static('public'));
app.use(express.json());

//get route
app.get('/value', (req, res) => {
  fs.readFile('data.json', (err, data) => {
    if(err) {
      res.json({value: ''});
    } else {
      res.json(JSON.parse(data));
    }
  })
}); 

app.post('/value', (req, res) => {
  const newValue = {value: req.body.value};
  fs.writeFile('data.json', JSON.stringify(newValue), () => {
    res.status(200);
  });
})

app.listen(3000, () => {
  console.log('server running at: http://localhost:3000')
})