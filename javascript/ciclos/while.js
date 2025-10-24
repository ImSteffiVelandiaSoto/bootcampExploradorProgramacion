//while ciclo
//1 inicio
//2 condicion
//3 incremento o decremento

/*
let i=100;

while(i>1){
    console.log("Este es el valor actual de i: ", i);
    i--;
}
*/
//factorial

let numeroIncial= 25;
let factorial=1;
let i = 1;

while(i<=numeroIncial){
    factorial =factorial* i;  //factorial*= i      
    console.log("Iteracion ", i ," = factorial ", factorial );
    i++; //i=i+1;
}