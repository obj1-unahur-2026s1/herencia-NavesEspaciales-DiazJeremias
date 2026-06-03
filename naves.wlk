class Nave {
  var velocidad = 0
  var direccion = 0
  var combustible = 0
  
  method cargarCombustible(cantidad) {
    combustible += cantidad
  }
  method descargarCombustible(cantidad) {
    combustible = (combustible - cantidad).max(0)
  }
  method acelerar(cuanto) {
    velocidad = (velocidad + cuanto).min(100000)
  }
  method desacelerar(cuanto) {
    velocidad = (velocidad - cuanto).min(0)
  }
  method irHaciaElSol(){
    direccion = 10
  }
  method escaparDelSol() {
    direccion = -10
  }
  method ponerseParaleloAlSol() {
    direccion = 0
  }
  method acercarseUnPocoAlSol() {
    direccion = (direccion + 1).min(10)
  }
  method alejarseUnPocoDelSol() {
    direccion = (direccion - 1).max(-10)
  }
  method prepararViaje() {
    self.cargarCombustible(30000)
    self.acelerar(5000)
  }
  method estaTranquila() {
    return
    combustible >= 4000 &&
    velocidad <= 12000 &&
    self.condicionAdicional()
  }

  method condicionAdicional()
  method recibirAmenaza() {
    self.escapar()
    self.avisar()
  }
  method escapar()
  method avisar()
  method estaDeRelajo() {
    return
    self.estaTranquila() &&
    self.tienePocaActividad()
  }
  method tienePocaActividad() {
    return true
  }
}

class NaveBaliza inherits Nave {
  var baliza
  var cambioDeColor = false
  
  method cambiarColorDeBaliza(unColor) {
    baliza = unColor
    cambioDeColor = true
  }
  method baliza() {
    return baliza
  }
  override method prepararViaje() {
    super()
    self.cambiarColorDeBaliza("Verde")
    self.ponerseParaleloAlSol()
  }
  override method condicionAdicional() {
    return baliza != "Rojo"
  }
  override method escapar() {
    self.irHaciaElSol()
  }
  override method avisar() {
    self.cambiarColorDeBaliza("Rojo")
  }
  override method tienePocaActividad() {
    return cambioDeColor
  }
}

class NaveDePasajeros inherits Nave {
  const pasajeros
  var comida
  var bebida
  var cantidadRacionesComidaServidas = 0
  
  method cargarComida(unValor) {
    comida += unValor
  }
  method cargarBebida(unValor) {
    bebida += unValor
  }
  method consumirComida(unValor) {
    comida = (comida - unValor).max(0)
    cantidadRacionesComidaServidas += unValor
  }
  method consumirBebida(unValor) {
    bebida = (bebida - unValor).max(0)
  }
  override method prepararViaje() {
    super()
    self.cargarComida(4 * pasajeros)
    self.cargarBebida(6 * pasajeros)
    self.acercarseUnPocoAlSol()
  }
  override method condicionAdicional() {
    return true
  }
  override method escapar() {
    self.acelerar(velocidad)
  }
  override method avisar() {
    self.consumirComida(pasajeros)
    self.consumirBebida(pasajeros * 2)
  }
  override method tienePocaActividad() {
    return
    cantidadRacionesComidaServidas < 50
  }
}

class NaveDeCombate inherits Nave {
  var estaVisible = true
  var misilesDesplegados = false
  const mensajes = []
  
  method ponerseVisible() {
    estaVisible = true
  }
  method ponerseInvisible() {
    estaVisible = false
  }
  method estaInvisible() {
    return !estaVisible
  }
  method despegarMisiles() {
    misilesDesplegados = true
  }
  method replegarMisiles() {
    misilesDesplegados = false
  }
  method misilesDesplegados() {
    return misilesDesplegados
  }
  method emitirMensaje(unMensaje) {
    mensajes.add(unMensaje)
  }
  method mensajesEmitidos() {
    return mensajes
  }
  method primerMensajeEmitido() {
    return mensajes.first()
  }
  method ultimoMensajeEmitido() {
    return mensajes.last()
  }
  method esEscueta() {
    return !mensajes.any({m => m.lenght() > 30})
  }
  override method prepararViaje() {
    super()
    self.ponerseVisible()
    self.replegarMisiles()
    self.acelerar(15000)
    self.emitirMensaje("Saliendo en misión")
  }
  override method condicionAdicional() {
    return !misilesDesplegados
  }
  override method escapar() {
    self.acercarseUnPocoAlSol()
    self.acercarseUnPocoAlSol()
  }
  override method avisar() {
    self.emitirMensaje("Amenaza recibida")
  }
}

class NaveHospital inherits NaveDePasajeros {
  var tienePreparadosQuirofanos = false
  
  method prepararQuirofanos() {
    tienePreparadosQuirofanos = true
  }
  method inhabilitarQuirofanos() {
    tienePreparadosQuirofanos = false
  }
  method tienePreparadosQuirofanos() {
    return tienePreparadosQuirofanos
  }
  override method condicionAdicional() {
    return !self.tienePreparadosQuirofanos()
  }
  override method recibirAmenaza() {
    super()
    self.prepararQuirofanos
  }
}

class NaveSigilosa inherits NaveDeCombate  {
  override method condicionAdicional() {
    return
    super() && estaVisible
  }
  override method escapar() {
    super()
    self.despegarMisiles()
    self.ponerseInvisible()
  }
}