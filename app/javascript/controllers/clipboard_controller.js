import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["button"]

    copy(event) {
        event.preventDefault()
        const url = window.location.href

        if (navigator.clipboard && navigator.clipboard.writeText) {
            navigator.clipboard.writeText(url)
                .then(
                    () => this.showSuccess(),
                    () => this.fallbackCopy(url)
                )
        } else {
            this.fallbackCopy(url)
        }
    }

    fallbackCopy(text) {
        const textArea = document.createElement("textarea")
        textArea.value = text
        textArea.style.position = "fixed"
        textArea.style.left = "-9999px"
        textArea.style.top = "0"
        document.body.appendChild(textArea)

        textArea.focus()
        textArea.select()

        try {
            const successful = document.execCommand('copy')
            if (successful) {
                this.showSuccess()
            } else {
                this.showError()
            }
        } catch (err) {
            this.showError()
        }

        document.body.removeChild(textArea)
    }

    showSuccess() {
        this.dispatchToast("Link copied to clipboard! 📋", "success")
        this.animateButton()
    }

    showError() {
        this.dispatchToast("Failed to copy link. Please copy manually.", "error")
    }

    dispatchToast(message, type) {
        const event = new CustomEvent("toast:show", {
            detail: { message, type }
        })
        document.dispatchEvent(event)
    }

    animateButton() {
        const originalContent = this.buttonTarget.innerHTML

        this.buttonTarget.innerHTML = `
      <span class="flex items-center gap-2 text-green-600">
        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path></svg>
        <span>Copied!</span>
      </span>
    `
        this.buttonTarget.classList.add("bg-green-50", "ring-1", "ring-green-200")

        setTimeout(() => {
            this.buttonTarget.innerHTML = originalContent
            this.buttonTarget.classList.remove("bg-green-50", "ring-1", "ring-green-200")
        }, 2000)
    }
}
