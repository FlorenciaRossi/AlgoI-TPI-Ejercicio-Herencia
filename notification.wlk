class NotificationException inherits Exception {}

class Notification {
    var property sender
    var property receiver 
    var property message 

    method send() {
        if (message.isEmpty()) {
            throw new NotificationException()
        }
    }

    override method ==(other){
      return self.sender() == other.sender() and 
        self.receiver() == other.receiver() and 
        self.message() == other.message()
  }
}

class SmsNotification inherits Notification {

    override method send() {
        super()
        console.println("Enviando SMS de " + sender + " a " + receiver + ": " + message)
    }
}

class EmailNotification inherits Notification {
  var property subject 
  
  override method send() {
    super()
    console.println("Enviando Email de " + sender + " con asunto " + subject + ": " + message)
  }

}

class EncryptedEmailNotification inherits EmailNotification {
    const encryptor = new Encryptor()

    override method send() {
        const encryptedMessage = encryptor.encrypt(message)
        self.message(encryptedMessage)
        super()
  }
}

class SecureNotification inherits Notification {
    var property token

    override method send() {
    console.println("Enviando notificación con token " + token + ": " + message)
  }
}

class Encryptor {
  method encrypt(message) {
    return message.reverse() + " [ENCRIPTADO]"
  }
}