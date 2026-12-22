import { Controller } from "@hotwired/stimulus"
import { Notyf } from "notyf"

let notyf

function toaster() {
  notyf ||= new Notyf({ duration: 5000, dismissible: true, position: { x: "right", y: "top" } })
  // Turbo заменяет <body> при переходе: возвращаем контейнеры Notyf в новый body
  const { container, a11yContainer } = notyf.view
  if (!container.isConnected) document.body.append(container, a11yContainer)
  return notyf
}

export default class extends Controller {
  static values = { type: String, message: String }

  // connect() срабатывает и при F5, и при переходе Turbo, и при turbo_stream
  connect() {
    if (document.documentElement.hasAttribute("data-turbo-preview")) return
    toaster().open({ type: this.typeValue, message: this.messageValue })
    this.element.remove() // чтобы не повторялось при кнопке «Назад»
  }
}
