import capos.*
import artefactos.*
import enemigos.*
import erethia.*

object castillo {
    const artefactos = #{}
    method artefactos() = artefactos 
    method agregarArtefactos(arts) {
      artefactos.addAll(arts)
    }
    method artefactoMasPoderoso(personaje){
      return artefactos.max({artefacto => artefacto.poderAportadoA(personaje)})
    }
    method mayorPoderDeArtefactoDeHogar(personaje){
      return artefactos.map({ artefacto => artefacto.poderAportadoA(personaje)}).max()
    }
}
object fortalezaAcero{
}
object palacioMarmol{
}
object torreMarfil {
}