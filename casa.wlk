object casa{

var gastosTotalesMes = 0
var mesActual = 1
var cuentaActual = cuentaCorriente
var viveres = 0
var montoReparaciones = 0
var estrategiaActual = estrategiaMinimo

method saldo(){return cuentaActual.saldo()}

method cuentaActual(){return cuentaActual}

method cuentaActual(_cuentaActual){
    cuentaActual = _cuentaActual
}

method mesActual(){return mesActual}

method cambiarMes(){
    mesActual = mesActual + 1
    gastosTotalesMes = 0
}


method gastosTotalesMes(){return gastosTotalesMes}


method gastarDinero(monto){
    gastosTotalesMes = gastosTotalesMes + monto
    cuentaActual.extraccion(monto)
}

method viveres(){return viveres}

method viveres(_viveres){
    viveres = _viveres
}

method montoReparaciones(){return montoReparaciones}

method comprarViveres(porcentaje, calidad){
    self.validarPorcentaje(porcentaje)
    self.gastarDinero(porcentaje * calidad)
    viveres = viveres + porcentaje
}


method validarPorcentaje(porcentaje){
    if(viveres + porcentaje > 100){
        self.error("supera el 100% de los viveres")
    }
}

method romper(monto){
    montoReparaciones = montoReparaciones + monto
}

method reparar(){
    if(self.hayQueHacerReparaciones()){
        self.gastarDinero(montoReparaciones)
        montoReparaciones = 0
    }
}

method hayQueHacerReparaciones(){return montoReparaciones > 0}

method hayViveresSuficientes(){return viveres >= 40}

method estaEnOrden(){
   return not self.hayQueHacerReparaciones() and self.hayViveresSuficientes()
}

method estrategiaActual(){return estrategiaActual}

method estrategiaActual(_estrategiaActual){
    estrategiaActual = _estrategiaActual
    }
}


object cuentaCorriente {

var saldo = 0

method saldo() {return saldo}

method deposito(montoDeposito){
    saldo = saldo + montoDeposito
}

method extraccion(montoExtraccion){
    saldo = saldo - montoExtraccion
}

}

object cuentaGastos {

var saldo = 0

method saldo() {return saldo}

method deposito(montoDeposito, costoOperacion){
    self.validarDeposito(montoDeposito, costoOperacion)
    saldo = saldo + (montoDeposito - costoOperacion)
}

method extraccion(montoExtraccion){
    saldo = saldo - montoExtraccion    
}

method validarDeposito(montoDeposito, costoOperacion){
    if(costoOperacion > montoDeposito){
        self.error("El costo de operacion no puede ser mayor al monto del deposito")
        }
    }
}

object  cuentaCombinada {
  
var cuentaPrimaria = cuentaCorriente
var cuentaSecundaria = cuentaGastos
var montoRestante = 0


method saldoCombinado(){
    return cuentaPrimaria.saldo() + cuentaSecundaria.saldo()
}

method montoRestante(){return montoRestante} 

method cuentaPrimaria(){return cuentaPrimaria}

method cuentaSecundaria(){return cuentaSecundaria}

method cuentaPrimaria(_cuentaPrimaria){
    cuentaPrimaria = _cuentaPrimaria
}

method cuentaSecundaria(_cuentaSecundaria){
    cuentaSecundaria = _cuentaSecundaria
}

method deposito(monto){
    cuentaPrimaria.deposito(monto)
}

method extraccion(monto){
    if(cuentaPrimaria.saldo() >= monto){
        cuentaPrimaria.extraccion(monto)
    } else {
       self.validarExtraccion(monto)
       cuentaPrimaria.saldo(0)
       montoRestante = monto - cuentaPrimaria.saldo()
       cuentaSecundaria.extraccion(montoRestante)
    }
}

method validarExtraccion(monto){
    if(cuentaSecundaria.saldo() + cuentaPrimaria.saldo() < monto){
        self.error("No hay suficiente saldo para realizar la extraccion")
    }

}

}

object estrategiaMinimo{

var calidad = 1

method calidad(){return calidad}

method calidad(_calidad){
    calidad = _calidad
}

method viveresFaltantes(){
    return 40 - casa.viveres()
}

method mantenimiento(casa){
    if (not casa.hayViveresSuficientes()){
        casa.comprarViveres(self.viveresFaltantes(), calidad)
    }
}

}

object estrategiaFull{

const calidad = 5

method mantenimiento(casa){
    if(casa.estaEnOrden()){
        if(casa.viveres() < 100){
            casa.comprarViveres(100 - casa.viveres(), calidad)
        }  
    }
    else{
        if(not casa.hayViveresSuficientes()){
            casa.comprarViveres(40-casa.viveres(), calidad)
        }
        if(casa.hayQueHacerReparaciones() and casa.saldo() >= casa.montoReparaciones()){
            casa.reparar()
        }
    }

}

}