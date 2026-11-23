
document.getElementById("form_registro").addEventListener("submit", (e) => {
  
  let password = document.getElementById("password").value;
  let password2 = document.getElementById("password2").value;
  
  let errorPassword = document.getElementById("error-password");
  errorPassword.textContent = "";

  let formularioValido = true;

  // const regexPassword = /^(?=.*[a-z])(?=.*\d)(?=.*[^a-zA-Z0-9])$/;
  // if (!regexPassword.test(password) || !regexPassword.test(password2)) {
  //    errorPassword.textContent =
  //     "8-10 caracteres, un número y = o espacio.";
  //    formularioValido = false;
  // }

  if (password != password2) {
    errorPassword.textContent = "Las contraseñas no son iguales";
    formularioValido = false;
  }
  if (!formularioValido) {
    e.preventDefault();
  }
});
