## Sistema de Notificaciones

1) Para notificaciones más seguras el cliente pide la funcionalidad de **enviar notificaciones** con un **device token**. 
De esta forma quien recibe el mensaje puede validar que es de un remitente seguro.
---

2) Ahora necesita mandar notificaciones de email **encriptadas**. 
Para encriptar mensajes se puede utilizar la siguiente clase:

```
class Encryptor {
  method encrypt(message) {
    return message.reverse() + " [ENCRIPTADO]"
  }
}
```
    