const suits = ['Hearts', 'Clubs', 'Diamonds', 'Spades'];
const ranks = ['2', '3', '4', '5', '6', '7', '8', '9', '10', 'Jack', 'Queen', 'King', 'Ace'];

let deck = []; 

for (let i = 0; i < suits.length; i++) {
  for (let j = 0; j < ranks.length; j++) {
    let card = {
      rank: ranks[j],
      suit: suits[i],
      displayCard() {
        return `${this.rank} of ${this.suit}`; // template literal
      }
    };
    deck.push(card);
  }
}

let joker = {
  rank: 'Joker',
  suit: 'Hearts',
  displayCard() {
    return `${this.rank} of ${this.suit}`;
  }
}

deck.push(joker);

deck.forEach(card => {
  console.log(card.displayCard());
});

// let empty = {};

// console.log(empty.toString);

// console.log(Object.getPrototypeOf(empty) == Object.prototype);

// console.log(Object.getPrototypeOf(Math.max) == Function.prototype);

// console.log(Object.getPrototypeOf(Math) == Object.prototype);

// console.log(Object.getPrototypeOf([]) == Array.prototype);

// class Rabbit{
//   constructor(type){
//     this.type = type;
//   }
//   speak(line){
//     console.log(`The ${this.type} rabbit says '${line}'`);
//   }
// }