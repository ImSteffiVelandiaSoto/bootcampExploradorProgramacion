//creamos las variables
let nombre="Pepito";
let email="steffi@correo.co";
let edad=15;


//validar si el nombre no es vacio
if(nombre==""){
    console.log("El nombre es obligatorio, por favor digitelo");
}else{
    console.log("Bienvenido: "+ nombre);
}


//validar si el correo es vacio
if(email==""){
    console.log("El correo es obligatorio, por favor digitelo");
}else{
    //el usuario digito un correo
    console.log("Correo Digitado");
    //validar si el correo es valido   contiene @ .
    if(email.includes("@") &&   email.includes(".")){
        console.log("correo valido con @ y .");
    }else{
        console.log("correo no valido falta @ o el .");
    }   
}


//validar si el numero es numerico
if(isNaN(edad)){
    console.log("Edad incorrecta digite un valor numerico");
}else{
    console.log("La edad es un dato numerico");
    //validar si es mayor de edad
    if(edad>=18){
        console.log("Es mayor de edad");
    }else{
        console.log("Usted es menor de edad");
    }
}

/** 
let numero="5";
if(numero==10){
    console.log("valores iguales");
}else{
    console.log("valores diferentes");
}
    */



