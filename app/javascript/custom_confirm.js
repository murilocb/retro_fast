// app/javascript/custom_confirm.js

Turbo.setConfirmMethod((message, element) => {
  const dialog = document.getElementById("turbo-confirm")
  const dialogText = document.getElementById("turbo-confirm-text")
  dialogText.textContent = message
  
  dialog.showModal()
  
  return new Promise((resolve, reject) => {
    dialog.addEventListener("close", () => {
      resolve(dialog.returnValue === "confirm")
    }, { once: true })
  })
})
