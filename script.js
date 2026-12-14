
/* ===== 1. Mobile menu toggle ===== */
const menuToggle = document.getElementById("menuToggle");
const mainNav = document.getElementById("mainNav");

if (menuToggle && mainNav) {
  menuToggle.addEventListener("click", function () {
    mainNav.classList.toggle("open");
  });
}


/* ===== 2. Newsletter email validation ===== */
const newsletterForm = document.getElementById("newsletterForm");
const newsEmail = document.getElementById("newsEmail");
const newsMessage = document.getElementById("newsMessage");

if (newsletterForm && newsEmail && newsMessage) {
  newsletterForm.addEventListener("submit", function (event) {
    event.preventDefault();

    const email = newsEmail.value.trim();
    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (email === "") {
      newsMessage.textContent = "Please enter your email address.";
      newsMessage.style.color = "#ffb3b3";

    } else if (!emailPattern.test(email)) {
      newsMessage.textContent = "That email doesn't look right. Please check it.";
      newsMessage.style.color = "#ffb3b3";

    } else {
      newsMessage.textContent = "Thank you for subscribing to Crumb & Co.!";
      newsMessage.style.color = "#b8f0b8";
      newsletterForm.reset();
    }
  });
}


/* ===== 3. Menu category filter ===== */
const filterButtons = document.querySelectorAll(".filter-btn");
const menuItems = document.querySelectorAll(".menu-grid .menu-item");

if (filterButtons.length > 0 && menuItems.length > 0) {

  filterButtons.forEach(function (button) {

    button.addEventListener("click", function () {

      const selectedCategory = button.dataset.filter;

      // Update the active button
      filterButtons.forEach(function (filterButton) {
        filterButton.classList.remove("active");
      });

      button.classList.add("active");

      // Show only products belonging to the selected category
      menuItems.forEach(function (item) {

        const productCategory = item.dataset.category;

        if (
          selectedCategory === "all" ||
          productCategory === selectedCategory
        ) {
          // Restore the original CSS display
          item.style.display = "";

        } else {
          // Hide products from other categories
          item.style.display = "none";
        }

      });

    });

  });

}


/* ===== 4. Animated number counters (About page) ===== */
const counters = document.querySelectorAll(".counter");

counters.forEach(function (counter) {

  const target = Number(counter.getAttribute("data-target"));

  if (!Number.isFinite(target) || target < 0) {
    return;
  }

  let current = 0;
  const step = Math.max(1, Math.ceil(target / 100));

  const timer = setInterval(function () {

    current += step;

    if (current >= target) {
      current = target;
      clearInterval(timer);
    }

    counter.textContent = current.toLocaleString();

  }, 20);

});


/* ===== 5. Contact form validation ===== */
const contactForm = document.getElementById("contactForm");

if (contactForm) {

  const fullName = document.getElementById("fullName");
  const email = document.getElementById("email");
  const phone = document.getElementById("phone");
  const subject = document.getElementById("subject");
  const message = document.getElementById("message");
  const charCount = document.getElementById("charCount");
  const formSuccess = document.getElementById("formSuccess");


  // Helper: show or clear an error for a field
  function setError(field, errorId, text) {

    const errorElement = document.getElementById(errorId);

    if (errorElement) {
      errorElement.textContent = text;
    }

    field.classList.remove("valid", "invalid");
    field.classList.add(text === "" ? "valid" : "invalid");
  }


  function validateName() {

    const value = fullName.value.trim();

    if (value.length < 3) {
      setError(fullName, "nameError", "Name must be at least 3 characters.");
      return false;
    }

    setError(fullName, "nameError", "");
    return true;
  }


  function validateEmail() {

    const pattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if (!pattern.test(email.value.trim())) {
      setError(email, "emailError", "Enter a valid email address.");
      return false;
    }

    setError(email, "emailError", "");
    return true;
  }


  function validatePhone() {

    const value = phone.value.trim();

    if (value === "") {
      phone.classList.remove("valid", "invalid");

      const phoneError = document.getElementById("phoneError");

      if (phoneError) {
        phoneError.textContent = "";
      }

      return true;
    }

    if (!/^(\+254|0)[17]\d{8}$/.test(value)) {
      setError(phone, "phoneError", "Use a Kenyan number, e.g. 0712345678.");
      return false;
    }

    setError(phone, "phoneError", "");
    return true;
  }


  function validateSubject() {

    if (subject.value === "") {
      setError(subject, "subjectError", "Please choose a subject.");
      return false;
    }

    setError(subject, "subjectError", "");
    return true;
  }


  function validateMessage() {

    if (message.value.trim().length < 10) {
      setError(message, "messageError", "Message must be at least 10 characters.");
      return false;
    }

    setError(message, "messageError", "");
    return true;
  }


  // Check each field as the user leaves it
  fullName.addEventListener("blur", validateName);
  email.addEventListener("blur", validateEmail);
  phone.addEventListener("blur", validatePhone);
  subject.addEventListener("change", validateSubject);
  message.addEventListener("blur", validateMessage);


  // Live character counter
  message.addEventListener("input", function () {

    if (charCount) {
      charCount.textContent = message.value.length + " / 300";
    }

  });


  // On submit, check everything
  contactForm.addEventListener("submit", function (event) {

    event.preventDefault();

    const allGood = [
      validateName(),
      validateEmail(),
      validatePhone(),
      validateSubject(),
      validateMessage()
    ].every(Boolean);


    if (allGood) {

      if (formSuccess) {
        formSuccess.textContent =
          "Thank you, " + fullName.value.trim() +
          "! Your message has been sent.";
      }

      contactForm.reset();

      if (charCount) {
        charCount.textContent = "0 / 300";
      }

      [fullName, email, phone, subject, message].forEach(function (field) {
        field.classList.remove("valid", "invalid");
      });

    } else {

      if (formSuccess) {
        formSuccess.textContent = "";
      }

    }

  });

}
