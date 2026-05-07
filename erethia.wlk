import artefactos.*
import viviendas.*
import enemigos.*
import capos.*
object erethia{
    const enemigos = #{}

    method agregarEnemigo(enemigo) {
      enemigos.add(enemigo)
    }
    method enemigos() = enemigos
    
    method enemigosAVencerConPoder(personaje) {
      return enemigos.filter({enemigo =>enemigo.poderBatallaEnemigo()<personaje.poderDePelea()} )
    }
    method esPoderoso(personaje){
      return enemigos.all({enemigo => enemigo.poderBatallaEnemigo()<personaje.poderDePelea()})
    }
    method moradasAConquistarConPoder(personaje){
      return self.enemigosAVencerConPoder(personaje).map({enemigo => enemigo.hogar()})
    }
}