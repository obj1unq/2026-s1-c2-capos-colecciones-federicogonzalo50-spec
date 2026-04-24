import capos.*
import artefactos.*

object castillo {
    const artefactos = #{}
    method artefactos() = artefactos 
    method agregarArtefactos(arts) {
      artefactos.addAll(arts)
    }
    method artefactoMasPoderoso(personaje){
      return artefactos.max({artefacto => artefacto.poderAportadoA(personaje)})
    }
}
object fortalezaAcero{
  const artefactos = #{}
    method artefactos() = artefactos 
    method agregarArtefactos(arts) {
      artefactos.addAll(arts)
    }
    method artefactoMasPoderoso(personaje){
      return artefactos.max({artefacto => artefacto.poderAportadoA(personaje)})
    }
}
object palacioMarmol{
  const artefactos = #{}
    method artefactos() = artefactos 
    method agregarArtefactos(arts) {
      artefactos.addAll(arts)
    }
    method artefactoMasPoderoso(personaje){
      return artefactos.max({artefacto => artefacto.poderAportadoA(personaje)})
    }
}
object torreMarfil {
  const artefactos = #{}
    method artefactos() = artefactos 
    method agregarArtefactos(arts) {
      artefactos.addAll(arts)
    }
    method artefactoMasPoderoso(personaje){
      return artefactos.max({artefacto => artefacto.poderAportadoA(personaje)})
    }
}