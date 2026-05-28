object bandejaDeSalida {
  const property enviados = []

  method enviar(notificacion) {
    if (enviados.contains(notificacion)) {
      console.println("¡SPAM DETECTADO! Esta notificación ya fue enviada.")
    } else {
      notificacion.send()
      enviados.add(notificacion)
    }
  }
}