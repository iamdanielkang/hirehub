import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["field", "email", "store", "submit", "emailError", "submitHelp"]

  connect() {
    this.validate()
  }

  validate() {
    const requiredFieldsValid = this.fieldTargets.every((field) => field.value.trim().length > 0)
    const emailValid = this.emailTarget.validity.valid && this.emailTarget.value.trim().length > 0
    const storeSelected = this.storeTargets.some((store) => store.checked)
    const formValid = requiredFieldsValid && emailValid && storeSelected

    this.updateEmailState(emailValid)
    this.setSubmitState(formValid)
  }

  updateEmailState(emailValid) {
    const hasEmailValue = this.emailTarget.value.trim().length > 0
    const showEmailError = hasEmailValue && !emailValid

    this.emailErrorTarget.classList.toggle("hidden", !showEmailError)
    this.emailTarget.classList.toggle("border-red-500/70", showEmailError)
    this.emailTarget.classList.toggle("focus:border-red-500/70", showEmailError)
    this.emailTarget.classList.toggle("v1-hairline", !showEmailError)
    this.emailTarget.setAttribute("aria-invalid", showEmailError ? "true" : "false")
  }

  setSubmitState(enabled) {
    this.submitTarget.disabled = !enabled
    this.submitTarget.classList.toggle("opacity-40", !enabled)
    this.submitTarget.classList.toggle("cursor-not-allowed", !enabled)
    this.submitTarget.classList.toggle("hover:bg-cream/90", enabled)
    this.submitTarget.classList.toggle("cursor-pointer", enabled)
    this.submitHelpTarget.classList.toggle("hidden", enabled)
  }
}
