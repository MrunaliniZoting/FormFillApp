
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Join Us | Create Account</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Inter', sans-serif;
    min-height: 100vh;
    background: linear-gradient(-45deg,
        #5146d8, #7864e9, #397bdc, #9b59d0);
    background-size: 400% 400%;
    animation: gradientMove 12s ease infinite;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 35px 20px;
    overflow-x: hidden;
}

@keyframes gradientMove {
    0% {background-position: 0% 50%;}
    50% {background-position: 100% 50%;}
    100% {background-position: 0% 50%;}
}

/* Floating circles */

.circle {
    position: fixed;
    border-radius: 50%;
    background: rgba(255,255,255,.12);
    animation: float 8s ease-in-out infinite;
    pointer-events: none;
}

.circle.one {
    width: 180px;
    height: 180px;
    top: 8%;
    left: 5%;
}

.circle.two {
    width: 120px;
    height: 120px;
    right: 8%;
    bottom: 8%;
    animation-delay: 2s;
}

.circle.three {
    width: 65px;
    height: 65px;
    right: 20%;
    top: 10%;
    animation-delay: 3s;
}

@keyframes float {
    0%,100% {transform: translateY(0) rotate(0deg);}
    50% {transform: translateY(-30px) rotate(20deg);}
}

/* Main wrapper */

.wrapper {
    width: 100%;
    max-width: 1150px;
    min-height: 700px;
    display: grid;
    grid-template-columns: .9fr 1.1fr;
    background: white;
    border-radius: 28px;
    overflow: hidden;
    box-shadow: 0 30px 90px rgba(20,15,75,.3);
    position: relative;
    z-index: 2;
    animation: appear .8s ease;
}

@keyframes appear {
    from {
        opacity: 0;
        transform: translateY(30px) scale(.98);
    }
    to {
        opacity: 1;
        transform: translateY(0) scale(1);
    }
}

/* Left panel */

.left-panel {
    background: linear-gradient(150deg,#302b83,#5546c8 60%,#7771e8);
    color: white;
    padding: 55px 40px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    position: relative;
    overflow: hidden;
}

.brand {
    font-size: 23px;
    font-weight: 800;
    letter-spacing: 1px;
}

.brand i {
    margin-right: 10px;
}

.left-content {
    position: relative;
    z-index: 1;
}

.left-content h2 {
    font-size: 39px;
    line-height: 1.25;
    margin-bottom: 20px;
}

.left-content h2 span {
    color: #a9e5ff;
}

.left-content p {
    color: #e2e0ff;
    font-size: 14px;
    line-height: 1.9;
    max-width: 340px;
}

.art {
    margin: 35px 0;
    height: 175px;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
}

.art-card {
    width: 190px;
    height: 135px;
    background: rgba(255,255,255,.17);
    border: 1px solid rgba(255,255,255,.35);
    backdrop-filter: blur(15px);
    border-radius: 20px;
    transform: rotate(-8deg);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 55px;
    box-shadow: 0 15px 35px rgba(0,0,0,.15);
    animation: cardFloat 4s ease-in-out infinite;
}

@keyframes cardFloat {
    0%,100% {transform: rotate(-8deg) translateY(0);}
    50% {transform: rotate(-4deg) translateY(-12px);}
}

.benefits {
    display: grid;
    gap: 17px;
}

.benefit {
    display: flex;
    align-items: center;
    gap: 13px;
    font-size: 13px;
    color: #eeeaff;
}

.benefit i {
    width: 28px;
    height: 28px;
    border-radius: 50%;
    display: grid;
    place-items: center;
    background: rgba(255,255,255,.17);
    color: #a9e5ff;
}

.left-footer {
    font-size: 12px;
    color: #d4d1ff;
}

/* Right panel */

.right-panel {
    padding: 45px 55px;
    background: #fff;
}

.topline {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 28px;
}

.step {
    font-size: 12px;
    font-weight: 700;
    color: #7161d9;
    background: #f1efff;
    padding: 9px 14px;
    border-radius: 30px;
}

.login {
    font-size: 12px;
    color: #777;
}

.login a {
    color: #6553d2;
    text-decoration: none;
    font-weight: 700;
}

.heading {
    margin-bottom: 25px;
}

.heading h1 {
    font-size: 29px;
    color: #252344;
    font-weight: 800;
    margin-bottom: 8px;
}

.heading p {
    color: #9998a8;
    font-size: 13px;
}

/* Progress bar */

.progress-info {
    display: flex;
    justify-content: space-between;
    font-size: 11px;
    font-weight: 600;
    color: #88879a;
    margin-bottom: 8px;
}

.progress {
    height: 5px;
    border-radius: 20px;
    background: #eeedf5;
    margin-bottom: 25px;
    overflow: hidden;
}

.progress-fill {
    width: 0%;
    height: 100%;
    background: linear-gradient(90deg,#6555d8,#38a9ef);
    border-radius: 20px;
    transition: width .3s ease;
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 17px 15px;
}

.form-group {
    min-width: 0;
}

.full {
    grid-column: span 2;
}

label {
    display: block;
    color: #3b3952;
    font-size: 12px;
    font-weight: 700;
    margin-bottom: 8px;
}

.field {
    position: relative;
}

.field i {
    position: absolute;
    top: 50%;
    left: 14px;
    transform: translateY(-50%);
    color: #9995b4;
    font-size: 13px;
}

.field input, .field select {
    width: 100%;
    height: 47px;
    padding: 0 38px;
    border: 1px solid #e7e6ef;
    border-radius: 10px;
    outline: none;
    background: #fafaff;
    color: #333;
    font-family: inherit;
    font-size: 12px;
    transition: .25s;
}

.field input:focus, .field select:focus {
    background: white;
    border-color: #7868df;
    box-shadow: 0 0 0 3px rgba(120,104,223,.12);
}

.field input:valid:not(:placeholder-shown) {
    border-color: #7bc9a3;
}

.password-toggle {
    position: absolute;
    right: 13px;
    top: 50%;
    transform: translateY(-50%);
    border: none;
    background: none;
    cursor: pointer;
    color: #89869e;
}

/* Gender */

.gender-row {
    display: flex;
    gap: 10px;
}

.gender-option {
    flex: 1;
}

.gender-option input {
    display: none;
}

.gender-option span {
    display: block;
    text-align: center;
    padding: 13px 5px;
    border: 1px solid #e7e6ef;
    border-radius: 10px;
    font-size: 12px;
    color: #68667c;
    cursor: pointer;
    transition: .2s;
}

.gender-option input:checked + span {
    background: #f0edff;
    color: #6552d1;
    border-color: #7563dc;
    font-weight: 700;
}

.terms {
    display: flex;
    gap: 9px;
    align-items: flex-start;
    font-size: 11px;
    color: #88869b;
    line-height: 1.6;
    margin-top: 20px;
}

.terms input {
    accent-color: #6958d8;
    margin-top: 3px;
}

.terms a {
    color: #6653d3;
    text-decoration: none;
    font-weight: 700;
}

.submit-btn {
    margin-top: 22px;
    width: 100%;
    height: 49px;
    border: none;
    border-radius: 11px;
    background: linear-gradient(110deg,#5b4bc9,#8170e9,#4199e6);
    background-size: 200%;
    color: white;
    font-size: 14px;
    font-weight: 700;
    cursor: pointer;
    box-shadow: 0 8px 18px rgba(100,82,210,.25);
    transition: .3s;
}

.submit-btn:hover {
    background-position: right;
    transform: translateY(-2px);
    box-shadow: 0 12px 24px rgba(100,82,210,.35);
}

.submit-btn i {
    margin-left: 8px;
}

.message {
    margin-top: 12px;
    text-align: center;
    font-size: 12px;
    color: #27966b;
    display: none;
}

@media(max-width:850px) {
    .wrapper {
        max-width: 650px;
        grid-template-columns: 1fr;
    }

    .left-panel {
        padding: 30px;
        min-height: 330px;
    }

    .left-content h2 {
        font-size: 30px;
    }

    .art {
        display: none;
    }

    .benefits {
        margin-top: 22px;
    }

    .left-footer {
        margin-top: 25px;
    }
}

@media(max-width:520px) {
    body {
        padding: 12px;
    }

    .right-panel {
        padding: 28px 20px;
    }

    .form-grid {
        grid-template-columns: 1fr;
    }

    .full {
        grid-column: span 1;
    }

    .heading h1 {
        font-size: 25px;
    }
}
</style>
</head>

<body>

<div class="circle one"></div>
<div class="circle two"></div>
<div class="circle three"></div>

<div class="wrapper">

    <!-- LEFT SIDE -->

    <section class="left-panel">

        <div class="brand">
            <i class="fa-solid fa-cube"></i> YOUR BRAND
        </div>

        <div class="left-content">

            <h2>Start your<br>
            journey with<br>
            <span>something amazing.</span></h2>

            <p>
                Create your account and unlock a smarter,
                simpler and more exciting digital experience.
            </p>

            <div class="art">
                <div class="art-card">
                    <i class="fa-solid fa-user-astronaut"></i>
                </div>
            </div>

            <div class="benefits">
                <div class="benefit">
                    <i class="fa-solid fa-shield-halved"></i>
                    Secure and protected account
                </div>

                <div class="benefit">
                    <i class="fa-solid fa-bolt"></i>
                    Quick and easy registration
                </div>

                <div class="benefit">
                    <i class="fa-solid fa-star"></i>
                    Enjoy a better experience
                </div>
            </div>

        </div>

        <div class="left-footer">
            © 2026 Your Brand. All rights reserved.
        </div>

    </section>

    <!-- RIGHT SIDE -->

    <section class="right-panel">

        <div class="topline">
            <span class="step">01 / CREATE ACCOUNT</span>
            <div class="login">
                Already a member? <a href="#">Login</a>
            </div>
        </div>

        <div class="heading">
            <h1>Create Account ✨</h1>
            <p>Enter your details and let's get you started.</p>
        </div>

        <div class="progress-info">
            <span>Profile completion</span>
            <span id="percentage">0%</span>
        </div>

        <div class="progress">
            <div class="progress-fill" id="progressFill"></div>
        </div>

        <form id="registerForm">

            <div class="form-grid">

                <div class="form-group">
                    <label>First Name *</label>
                    <div class="field">
                        <i class="fa-regular fa-user"></i>
                        <input name="firstName" type="text"
                        placeholder="First name" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Last Name *</label>
                    <div class="field">
                        <i class="fa-regular fa-user"></i>
                        <input name="lastName" type="text"
                        placeholder="Last name" required>
                    </div>
                </div>

                <div class="form-group full">
                    <label>Email Address *</label>
                    <div class="field">
                        <i class="fa-regular fa-envelope"></i>
                        <input name="email" type="email"
                        placeholder="yourname@example.com" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Phone Number *</label>
                    <div class="field">
                        <i class="fa-solid fa-phone"></i>
                        <input name="phone" type="tel"
                        placeholder="10 digit number"
                        pattern="[0-9]{10}" maxlength="10" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Date of Birth *</label>
                    <div class="field">
                        <i class="fa-regular fa-calendar"></i>
                        <input name="dob" type="date" required>
                    </div>
                </div>

                <div class="form-group full">
                    <label>Gender *</label>
                    <div class="gender-row">

                        <label class="gender-option">
                            <input type="radio" name="gender"
                            value="Male" required>
                            <span><i class="fa-solid fa-mars"></i> Male</span>
                        </label>

                        <label class="gender-option">
                            <input type="radio" name="gender"
                            value="Female">
                            <span><i class="fa-solid fa-venus"></i> Female</span>
                        </label>

                        <label class="gender-option">
                            <input type="radio" name="gender"
                            value="Other">
                            <span>Other</span>
                        </label>

                    </div>
                </div>

                <div class="form-group full">
                    <label>Country *</label>
                    <div class="field">
                        <i class="fa-solid fa-globe"></i>
                        <select name="country" required>
                            <option value="">Select your country</option>
                            <option>India</option>
                            <option>United States</option>
                            <option>United Kingdom</option>
                            <option>Canada</option>
                            <option>Australia</option>
                            <option>Singapore</option>
                            <option>Other</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label>Password *</label>
                    <div class="field">
                        <i class="fa-solid fa-lock"></i>
                        <input name="password" id="password"
                        type="password" placeholder="Create password"
                        minlength="8" required>
                        <button type="button" class="password-toggle"
                        onclick="togglePassword('password',this)">
                            <i class="fa-regular fa-eye"></i>
                        </button>
                    </div>
                </div>

                <div class="form-group">
                    <label>Confirm Password *</label>
                    <div class="field">
                        <i class="fa-solid fa-lock"></i>
                        <input name="confirmPassword" id="confirmPassword"
                        type="password" placeholder="Confirm password"
                        minlength="8" required>
                        <button type="button" class="password-toggle"
                        onclick="togglePassword('confirmPassword',this)">
                            <i class="fa-regular fa-eye"></i>
                        </button>
                    </div>
                </div>

            </div>

            <div class="terms">
                <input type="checkbox" id="terms" required>
                <span>
                    I agree to the <a href="#">Terms & Conditions</a>
                    and <a href="#">Privacy Policy</a>.
                </span>
            </div>

            <button type="submit" class="submit-btn">
                Create My Account
                <i class="fa-solid fa-arrow-right"></i>
            </button>

            <div class="message" id="successMessage">
                <i class="fa-solid fa-circle-check"></i>
                Form validated successfully!
            </div>

        </form>

    </section>
</div>

<script>

// Live progress

const form = document.getElementById("registerForm");

function updateProgress() {

    const fields = [
        "firstName", "lastName", "email", "phone",
        "dob", "country", "password", "confirmPassword"
    ];

    let completed = 0;

    fields.forEach(name => {
        const input = form.elements[name];

        if (input && input.value.trim() !== "" && input.checkValidity()) {
            completed++;
        }
    });

    if (form.querySelector('input[name="gender"]:checked')) {
        completed++;
    }

    if (document.getElementById("terms").checked) {
        completed++;
    }

    const percent = Math.round(completed / 10 * 100);

    document.getElementById("progressFill").style.width =
        percent + "%";

    document.getElementById("percentage").textContent =
        percent + "%";
}

form.addEventListener("input", updateProgress);
form.addEventListener("change", updateProgress);

// Show / hide password

function togglePassword(id, button) {

    const input = document.getElementById(id);

    input.type = input.type === "password" ? "text" : "password";

    button.innerHTML = input.type === "password"
        ? '<i class="fa-regular fa-eye"></i>'
        : '<i class="fa-regular fa-eye-slash"></i>';
}

// Form submission

form.addEventListener("submit", function(e) {

    e.preventDefault();

    const password = document.getElementById("password").value;
    const confirm = document.getElementById("confirmPassword").value;

    if (password !== confirm) {
        alert("Passwords do not match!");
        return;
    }

    if (!form.checkValidity()) {
        form.reportValidity();
        return;
    }

    document.getElementById("successMessage").style.display = "block";

});

</script>

</body>
</html>

