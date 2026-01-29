import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["container", "template"]

    connect() {
        this.showBound = this.show.bind(this)
        document.addEventListener("toast:show", this.showBound)
    }

    disconnect() {
        document.removeEventListener("toast:show", this.showBound)
    }

    show(event) {
        const { message, type = "info" } = event.detail

        const toast = this.templateTarget.content.cloneNode(true).firstElementChild
        toast.setAttribute("data-toast-root", "")

        toast.querySelector("[data-toast-message]").textContent = message

        const iconContainer = toast.querySelector("[data-toast-icon-container]")
        const configs = {
            success: {
                bg: "bg-green-100",
                text: "text-green-600",
                icon: '<svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path></svg>'
            },
            error: {
                bg: "bg-red-100",
                text: "text-red-600",
                icon: '<svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>'
            },
            info: {
                bg: "bg-indigo-100",
                text: "text-indigo-600",
                icon: '<svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>'
            }
        }

        const config = configs[type] || configs.info
        iconContainer.classList.add(config.bg, config.text)
        iconContainer.innerHTML = config.icon

        this.containerTarget.prepend(toast)

        requestAnimationFrame(() => {
            toast.classList.remove("translate-y-[-100%]", "opacity-0")
        })

        setTimeout(() => {
            this.hide(toast)
        }, 4000)
    }

    hide(toast) {
        if (!toast || !toast.parentNode) return
        toast.classList.add("translate-x-full", "opacity-0")
        setTimeout(() => {
            toast.remove()
        }, 500)
    }
}
