import capos.*
import viviendas.*
object espadaDelDestino {
  var fueUsada = false
  const porcentajePostPrimerUso = 0.5
  method poderAportadoA(persona) {
    return if (fueUsada){
      self.poderEspadaUsada(persona)
    } else {
      persona.poderBase()}
  }
  method poderEspadaUsada(persona) {
    return persona.poderBase()*porcentajePostPrimerUso
  }
  method fueUsada() = fueUsada
  method usar(){
    fueUsada = true
  }
  method esFatalPara(personaje, enemigo){
    const poderArtefacto = self.poderAportadoA(personaje)
    return enemigo.puedeSerVencidoPor(poderArtefacto)
  } 
}
object libroDeHechizos {
  const hechizos = [bendicion,invisibilidad,invocacion]
  method poderAportadoA(persona) {
    return if (not hechizos.isEmpty()){
      self.poderDelHechizoActual(persona)
    } else { 
     0
    }
  }
  method poderDelHechizoActual(persona){
    return hechizos.first().poderHechizoA(persona)
  }
  method hechizos() = hechizos
  method usar() {
    if (not hechizos.isEmpty()){
      hechizos.remove(hechizos.first())
    }
  }
    method esFatalPara(personaje, enemigo){
    const poderArtefacto = self.poderAportadoA(personaje)
    return enemigo.puedeSerVencidoPor(poderArtefacto)
  } 
}
object bendicion {
  const aporte = 4
  method poderHechizoA(persona) = aporte 
}
object invisibilidad{
  method poderHechizoA(persona) = persona.poderBase() 
}
object invocacion{
  method poderHechizoA(persona) = persona.mayorPoderDeArtefactoEnHogar()
}
object collarDivino {
  var cantidadUsos = 0
  const aporteBase = 3
  const aporteXBatalla = 1
  method poderAportadoA(persona) {
    return if (persona.poderBase()>6){
      self.poderBonificado()
    }else {
      aporteBase
    }
  }
  method poderBonificado(){
    return aporteBase + (aporteXBatalla*cantidadUsos)
  }
  method aporteXBatalla() = aporteXBatalla
  
  method usar(){
    cantidadUsos = cantidadUsos + 1
  }
    method esFatalPara(personaje, enemigo){
    const poderArtefacto = self.poderAportadoA(personaje)
    return enemigo.puedeSerVencidoPor(poderArtefacto)
  } 
}
object armaduraDeAceroValyrio {
  const aporte = 6
  method poderAportadoA(persona) {
    return aporte
  }
  method usar(){
  }
    method esFatalPara(personaje, enemigo){
    const poderArtefacto = self.poderAportadoA(personaje)
    return enemigo.puedeSerVencidoPor(poderArtefacto)
  } 
}