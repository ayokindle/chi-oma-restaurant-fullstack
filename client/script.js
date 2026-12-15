document.addEventListener("DOMContentLoaded", function () {
  setupHeader();
  setupHamburger();
  setupFooterYear();
  loadData();
  if (document.getElementById("reserve-form")) setupForm();
  setupMenuTabs();
});

function setupHeader() {
  var header = document.getElementById("header");
  window.addEventListener("scroll", function () {
    header.classList.toggle("scrolled", window.scrollY > 50);
  });
}

function setupHamburger() {
  var hamburger = document.getElementById("hamburger");
  var navList = document.getElementById("nav-list");
  hamburger.addEventListener("click", function () {
    navList.classList.toggle("open");
  });
  navList.querySelectorAll("a").forEach(function (link) {
    link.addEventListener("click", function () {
      navList.classList.remove("open");
    });
  });
}

function setupFooterYear() {
  var yearSpan = document.getElementById("year");
  if (yearSpan) yearSpan.textContent = new Date().getFullYear();
}

function loadData() {
  if (document.getElementById("top-picks-grid")) {
    fetch("/top-picks")
      .then(function (r) { return r.json(); })
      .then(buildTopPicks)
      .catch(function (e) { console.error("Could not load top picks:", e); });
  }
  if (document.getElementById("gallery-grid")) {
    fetch("/gallery")
      .then(function (r) { return r.json(); })
      .then(buildGallery)
      .catch(function (e) { console.error("Could not load gallery:", e); });
  }
  if (document.getElementById("time-slots")) {
    fetch("/timeslots")
      .then(function (r) { return r.json(); })
      .then(function (slots) { buildTimeSlots(slots.map(function (s) { return s.slot_time; })); })
      .catch(function (e) { console.error("Could not load time slots:", e); });
  }
  if (document.getElementById("menu-cards-food")) {
    fetch("/menu")
      .then(function (r) { return r.json(); })
      .then(buildMenu)
      .catch(function (e) { console.error("Could not load menu:", e); });
  }
}

function buildTopPicks(picks) {
  var grid = document.getElementById("top-picks-grid");
  picks.forEach(function (pick) {
    var card = document.createElement("div");
    card.className = "pick-card";
    card.innerHTML =
      '<div class="pick-img-wrap">' +
        '<img src="' + escapeHtml(pick.img_src) + '" alt="' + escapeHtml(pick.img_alt) + '" loading="lazy" />' +
        '<span class="pick-price">£' + parseFloat(pick.price).toFixed(2) + '</span>' +
      '</div>' +
      '<div class="pick-body">' +
        '<h3>' + escapeHtml(pick.name) + '</h3>' +
        '<p>' + escapeHtml(pick.description) + '</p>' +
      '</div>';
    grid.appendChild(card);
  });
}

function buildMenu(items) {
  var map = { "Meals": "menu-cards-food", "Soups": "menu-cards-soups", "Drinks": "menu-cards-drinks" };
  items.forEach(function (item) {
    var containerId = map[item.category_name];
    if (!containerId) return;
    var container = document.getElementById(containerId);
    if (!container) return;
    var card = document.createElement("div");
    card.className = "menu-card";
    card.innerHTML =
      '<img src="' + escapeHtml(item.img_src) + '" alt="' + escapeHtml(item.img_alt) + '" loading="lazy" />' +
      '<div class="menu-card-body">' +
        '<div class="menu-card-top">' +
          '<h3>' + escapeHtml(item.name) + '</h3>' +
          '<span class="menu-card-price">£' + parseFloat(item.price).toFixed(2) + '</span>' +
        '</div>' +
        '<p>' + escapeHtml(item.description) + '</p>' +
      '</div>';
    container.appendChild(card);
  });
}

function setupMenuTabs() {
  var tabs = document.querySelectorAll(".menu-tab");
  if (!tabs.length) return;
  tabs.forEach(function (tab) {
    tab.addEventListener("click", function () {
      tabs.forEach(function (t) { t.classList.remove("active"); });
      document.querySelectorAll(".menu-category").forEach(function (c) {
        c.classList.remove("active");
      });
      tab.classList.add("active");
      document.getElementById("tab-" + tab.dataset.tab).classList.add("active");
    });
  });
}

function buildGallery(photos) {
  var grid = document.getElementById("gallery-grid");
  photos.slice(0, 6).forEach(function (photo) {
    var img = document.createElement("img");
    img.src = photo.img_src;
    img.alt = photo.img_alt;
    img.loading = "lazy";
    grid.appendChild(img);
  });
}

function buildTimeSlots(times) {
  var container = document.getElementById("time-slots");
  var hiddenInput = document.getElementById("chosen-time");
  times.forEach(function (time) {
    var btn = document.createElement("button");
    btn.type = "button";
    btn.className = "time-btn";
    btn.textContent = time;
    btn.addEventListener("click", function () {
      container.querySelectorAll(".time-btn").forEach(function (b) {
        b.classList.remove("selected");
      });
      btn.classList.add("selected");
      hiddenInput.value = time;
    });
    container.appendChild(btn);
  });
}

function setupForm() {
  var form = document.getElementById("reserve-form");
  var successBox = document.getElementById("success-box");
  var successMsg = document.getElementById("success-message");
  var bookAgain = document.getElementById("book-again");

  form.addEventListener("submit", function (event) {
    event.preventDefault();
    var firstName = document.getElementById("fname").value.trim();
    var lastName = document.getElementById("lname").value.trim();
    var email = document.getElementById("email").value.trim();
    var phone = document.getElementById("phone").value.trim();
    var date = document.getElementById("date").value;
    var guests = document.getElementById("guests").value;
    var chosenTime = document.getElementById("chosen-time").value;

    if (!firstName || !lastName) { alert("Please enter your full name."); return; }
    if (!email || email.indexOf("@") === -1) { alert("Please enter a valid email address."); return; }
    if (!phone) { alert("Please enter your phone number."); return; }
    if (!date) { alert("Please choose a date."); return; }
    if (!guests) { alert("Please choose the number of guests."); return; }
    if (!chosenTime) { alert("Please choose a time."); return; }

    var ref = "CHI-" + Math.floor(Math.random() * 90000 + 10000);
    var niceDate = new Date(date + "T00:00:00").toLocaleDateString("en-GB", {
      weekday: "long", day: "numeric", month: "long", year: "numeric"
    });

    successMsg.innerHTML =
      "Thank you, <strong>" + escapeHtml(firstName + " " + lastName) + "</strong>!<br><br>" +
      "Table for <strong>" + escapeHtml(guests) + " guest(s)</strong><br>" +
      "Date: <strong>" + niceDate + "</strong><br>" +
      "Time: <strong>" + escapeHtml(chosenTime) + "</strong><br><br>" +
      "Confirmation sent to: <strong>" + escapeHtml(email) + "</strong><br>" +
      "Booking Reference: <strong>" + ref + "</strong>";

    form.style.display = "none";
    successBox.style.display = "block";
  });

  bookAgain.addEventListener("click", function () {
    form.reset();
    document.querySelectorAll(".time-btn").forEach(function (b) {
      b.classList.remove("selected");
    });
    document.getElementById("chosen-time").value = "";
    form.style.display = "block";
    successBox.style.display = "none";
  });
}
