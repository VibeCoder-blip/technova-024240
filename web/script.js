document.getElementById("year").textContent = new Date().getFullYear();

const themeBtn = document.getElementById("themeToggle");
themeBtn.addEventListener("click", () => {
  document.body.classList.toggle("light");
  themeBtn.textContent = document.body.classList.contains("light") ? "Dark Mode" : "Light Mode";
});

document.getElementById("contactForm").addEventListener("submit", (e) => {
  e.preventDefault();
  const name = document.getElementById("name").value.trim();
  const email = document.getElementById("email").value.trim();
  const message = document.getElementById("message").value.trim();
  const feedback = document.getElementById("formFeedback");

  if (!name) {
    feedback.textContent = "Error: Name cannot be empty.";
    feedback.className = "error";
  } else if (!email.includes("@") || !email.includes(".")) {
    feedback.textContent = "Error: Email must contain '@' and '.'.";
    feedback.className = "error";
  } else if (message.length < 10) {
    feedback.textContent = "Error: Message must be at least 10 characters.";
    feedback.className = "error";
  } else {
    feedback.textContent = "Success: Message sent successfully!";
    feedback.className = "success";
  }
});
