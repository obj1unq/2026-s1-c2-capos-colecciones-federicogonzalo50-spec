import capos.*
import viviendas.*
object espadaDelDestino {
  var cantidadUsos = 1
  const porcentajePostPrimerUso = 0.5
  method poderAportadoA(persona) {
    return if (cantidadUsos==1){
      persona.poderBase()
    } else {(persona.poderBase()*porcentajePostPrimerUso)}
  }
  method cantidadUsos() = cantidadUsos
  method cantidadUsos(cant) {
    cantidadUsos = cant
  }
  method usar(){
    cantidadUsos = cantidadUsos + 1
  } 
}
object libroDeHechizos {
  const hechizos = [bendicion,invisibilidad,invocacion]
  method poderAportadoA(persona) {
    if (hechizos.size()>=1){
      return hechizos.first().poderHechizoA(persona)

    } else { return 0}
  }
  method hechizos() = hechizos
  method usar() {
    if (hechizos.size()>=1){
      hechizos.remove(hechizos.first())
    }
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
  method poderHechizoA(persona) = persona.artefactoMasPoderosoMorada().poderAportadoA(persona)
}
object collarDivino {
  var cantidadUsos = 0
  const aporteBase = 3
  const aporteXBatalla = 1
  method poderAportadoA(persona) {
    return if (persona.poderBase()>6){
      aporteBase + (aporteXBatalla*cantidadUsos)
    }else {aporteBase}
  }
  method cantidadUsos() = cantidadUsos
  method cantidadUsos(cant) {
    cantidadUsos = cant
  }
  method aporteBase() = aporteBase
  method aporteXBatalla() = aporteXBatalla
  
  method usar(){
    cantidadUsos = cantidadUsos + 1
  } 
}
object armaduraDeAceroValyrio {
  const aporte = 6
  method poderAportadoA(persona) {
    return aporte
  }
  method usar(){
  }
}