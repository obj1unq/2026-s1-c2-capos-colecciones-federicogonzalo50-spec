import enemigos.*
import viviendas.*
import artefactos.*

const enemigos = #{caterina,archibaldo,astra}
object rolando {
    var capacidadMax = 2
    const artefactos = #{}
    const artefactosEncontrados = [] 
    const hogar = castillo
    var poderBase = 5
    method poderDePelea(){
      return (poderBase + (self.artefactos().sum({ artefacto => artefacto.poderAportadoA(self)})))
    }
    method luchar() {
      self.artefactos().forEach({artefacto => artefacto.usar()})
      self.poderBase(poderBase+1)
    }
    method encontrarArtefacto(art){
      self.artefactoEncontrado(art)
        if (self.verificarMochila()){
             artefactos.add(art)
        } else 
            self.artefactos()
    }
    method artefactoEncontrado(art) {
       artefactosEncontrados.add(art)
    }
    method artefactosEncontrados() = artefactosEncontrados 
    method capacidadMax(cap) {
      capacidadMax = cap
    } 
    method artefactos() = artefactos 

    method verificarMochila() {
      return self.cantArtefactos()<capacidadMax
    }
    method cantArtefactos() = artefactos.size() 
    method capacidadMax() = capacidadMax

    method llegarHogar() {
        hogar.agregarArtefactos(artefactos)
        artefactos.clear()

    }
    method posesiones() {
        const allPosesions = #{}
        allPosesions.addAll(artefactos)
        allPosesions.addAll(hogar.artefactos()) //hardcoded pero no voy a crear un var para algo que no cambia
        return allPosesions
    }
    method cantPosesiones() = self.posesiones().size()

    method esArtObtenido(art) {
      return self.posesiones().contains(art)
    }
    method poderBase() = poderBase 

    method poderBase(poder) {
      poderBase = poder
    }
    method artefactoMasPoderosoMorada(){
      return hogar.artefactoMasPoderoso(self)
    }
    method enemigosAVencerConPoder() {
      return enemigos.filter({enemigo =>enemigo.poderBatallaEnemigo()<self.poderDePelea()} )
    }
    method moradasAConquistarConPoder(){
      return self.enemigosAVencerConPoder().map({enemigo => enemigo.hogar()})
    }
    method esPoderoso(){
      return enemigos.all({enemigo => enemigo.poderBatallaEnemigo()<self.poderDePelea()})
    } 
    method esArtefactoFatalPara(art,enemigo){
      return (self.poderBase()+art.poderAportadoA(self))>(enemigo.poderBatallaEnemigo())
    }
    method tieneArtefactoFatalPara(enemigo) = artefactos.any({ artefacto => self.esArtefactoFatalPara(artefacto, enemigo)})

    method artefactoFatalPara(enemigo) = artefactos.find({artefacto =>self.esArtefactoFatalPara(artefacto,enemigo)})  
}





