/*
var globalVar = "I am global";
let globalLet = "I am global";
console.log(window.globalVar); // prints : "I am global"
console.log(window.globalLet); // prints : undefined
*/

// let is better than var. var sucks

/*
// var name = 'alice'; var allows multiple declarations
// var name = 'bob';

// let name = 'alice'; let cannot be declare twice
// let name = 'bob';

// const name = 'alice'; const cannot be redeclared or declared twice
// name = 'bob';

// console.log(x) // you can refer to something before it is declared: Hoisting // prints : undefined
// var x = 5;
// console.log(x) // prints : 5

// console.log(y) // you can hoist with a let, much less powerful, you will get an error
// let y = 5;
// console.log(y)
*/

// scope is either global or local, either inside or outside a method

// grab html elements
const scoreDisplay = document.getElementById('score');
const cookie = document.getElementById('cookie');
let score = 0;

// add an event listener
cookie.addEventListener('click', function() {
  score += 1;
  scoreDisplay.textContent = score;
  let message = 'Your score is: ' + score;
  console.log(message); 
  if(score === 10) {
    alert("Congrats! You've eaten 10 cookies!!!");
  }
})