const express = require('express');
const bodyParser = require('body-parser');
const app = express();
const PORT = 3000;
const fs = require('fs');

app.use(express.static('public'));
app.use(bodyParser.text());

/**
 * Reads the content of a text file.
 * @param {string} filename - The name of the file to read.
 * @return {string} The content of the file.
 */
function readTxtFile(filename){
  try {
      const data = fs.readFileSync(filename, 'utf8');
      return data;
  } catch(error) {
      console.error('Error reading the file:', error);
      return [];
  }
}

/**
 * Writes data to a text file.
 * @param {string} filename - The name of the file to write to.
 * @param {string} data - The data to write to the file.
 */
function writeTxtFile(filename, data){
  try {
      fs.writeFileSync(filename, data, 'utf8');
      console.log('File successfully updated!');
  } catch(error) {
      console.error('Error writing to file:', error);
  }
}

/**
 * GET endpoint to serve the main page.
 * @param {Object} req - The request object.
 * @param {Object} res - The response object.
 */
app.get('/', (req, res) => {
  res.send(``);
});

/**
 * GET endpoint to retrieve the high score.
 * @param {Object} req - The request object.
 * @param {Object} res - The response object.
 */
app.get('/highscore', (req, res) => {
  const highscore = readTxtFile('highscore.txt');
  res.send(highscore);
})

/**
 * POST endpoint to update the high score.
 * @param {Object} req - The request object.
 * @param {Object} res - The response object.
 */
app.post('/highscore', (req, res) => {
  const highscore = req.body; 
  writeTxtFile('highscore.txt', highscore);
  res.status(201).send(highscore); 
});

app.listen(PORT, () => {
  console.log(`Server running at http://localhost:${PORT}`);
});