object cuentaCasa{

var saldo = 0
var gastosTotalesMes = 0
var mesActual = 1
var cuentaActual = cuentaCorriente

method saldo(){return saldo}

method cuentaActual(){return cuentaActual}

method cuentaActual(_cuentaActual){
    cuentaActual = _cuentaActual
}

method mesActual(){return mesActual}

method cambiarMes(){
    mesActual = mesActual + 1
    gastosTotalesMes = 0
}

method saldoCuentaActual(){
    return cuentaActual.saldo()
}

method gastosTotalesMes(){return gastosTotalesMes}

method actualizarSaldo(){
    saldo = saldo + self.saldoCuentaActual()
}

method gastarDinero(monto){
    gastosTotalesMes = gastosTotalesMes + monto
    saldo = saldo - monto
}



}

object cuentaCorriente{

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
var saldo = 0

method saldo(){return saldo}

method saldoCombinado(){
    saldo = cuentaPrimaria.saldo() + cuentaSecundaria.saldo()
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