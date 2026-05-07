import viviendas.*
import erethia.*
import artefactos.*
import capos.*

object caterina{
  const poderBatallaEnemigo = 28
  const hogar = fortalezaAcero
  method poderBatallaEnemigo() = poderBatallaEnemigo 
  method hogar() = hogar 
  method puedeSerVencidoPor(poder) = poder > self.poderBatallaEnemigo() 
}
object archibaldo{
  const poderBatallaEnemigo = 16
  const hogar = palacioMarmol
  method poderBatallaEnemigo() = poderBatallaEnemigo 
  method hogar() = hogar 
  method puedeSerVencidoPor(poder) = poder > self.poderBatallaEnemigo() 
}
object astra{
  const poderBatallaEnemigo = 14
  const hogar = torreMarfil
  method poderBatallaEnemigo() = poderBatallaEnemigo 
  method hogar() = hogar
  method puedeSerVencidoPor(poder) = poder > self.poderBatallaEnemigo()  
}