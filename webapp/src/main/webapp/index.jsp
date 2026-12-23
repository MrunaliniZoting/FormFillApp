
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Your Account</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 15px;
            background: linear-gradient(135deg, #667eea, #764ba2);
        }

        .container {
            width: 100%;
            max-width: 650px;
            background: white;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.2);
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header h1 {
            color: #333;
            font-size: 30px;
            margin-bottom: 8px;
        }

        .header p {
            color: #777;
            font-size: 14px;
        }

        .form-row {
            display: flex;
            gap: 20px;
        }

        .form-group {
            flex: 1;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #444;
            font-weight: 600;
            font-size: 14px;
        }

        input, select {
            width: 100%;
            padding: 13px;
            border: 1px solid #ddd;
            border-radius: 8px;
            outline: none;
            font-size: 14px;
            background: #fafafa;
            transition: 0.3s;
        }

        input:focus, select:focus {
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 5px rgba(102,126,234,0.2);
        }

        .gender-options {
            display: flex;
            gap: 20px;
            padding: 12px 0;
        }

        .gender-options label {
            font-weight: normal;
            display: flex;
            align-items: center;
            gap: 6px;
            margin: 0;
        }

        .gender-options input {
            width: auto;
        }

        .terms {
            display: flex;
            gap: 10px;
            align-items: center;
            margin: 5px 0 22px;
            font-size: 13px;
            color: #555;
        }

        .terms input {
            width: auto;
        }

        .terms label {
            margin: 0;
            font-weight: normal;
        }

        .buttons {
            display: flex;
            gap: 15px;
        }

        button {
            flex: 1;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .register-btn {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
        }

        .register-btn:hover {
            opacity: 0.9;
            transform: translateY(-2px);
        }

        .reset-btn {
            background: #eee;
            color: #444;
        }

        .reset-btn:hover {
            background: #ddd;
        }

        .login-link {
            text-align: center;
            margin-top: 22px;
            color: #777;
            font-size: 14px;
        }

        .login-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: bold;
        }

        @media (max-width: 550px) {
            .form-row {
                flex-direction: column;
                gap: 0;
            }

            .container {
                padding: 25px 20px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <div class="header">
        <h1>Create Account</h1>
        <p>Join us today! Fill in your details to get started.</p>
    </div>

    <form id="registrationForm">

        <div class="form-row">
            <div class="form-group">
                <label for="firstName">First Name *</label>
                <input type="text" id="firstName"
                       placeholder="Enter first name" required>
            </div>

            <div class="form-group">
                <label for="lastName">Last Name *</label>
                <input type="text" id="lastName"
                       placeholder="Enter last name" required>
            </div>
        </div>

        <div class="form-group">
            <label for="email">Email Address *</label>
            <input type="email" id="email"
                   placeholder="example@gmail.com" required>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="phone">Phone Number *</label>
                <input type="tel" id="phone"
                       placeholder="Enter phone number"
                       pattern="[0-9]{10}" maxlength="10" required>
            </div>

            <div class="form-group">
                <label for="dob">Date of Birth *</label>
                <input type="date" id="dob" required>
            </div>
        </div>

        <div class="form-group">
            <label>Gender *</label>
            <div class="gender-options">
                <label><input type="radio" name="gender"
                       value="Male" required> Male</label>
                <label><input type="radio" name="gender"
                       value="Female"> Female</label>
                <label><input type="radio" name="gender"
                       value="Other"> Other</label>
            </div>
        </div>

        <div class="form-group">
            <label for="country">Country *</label>
            <select id="country" required>
                <option value="">Select your country</option>
                <option>India</option>
                <option>United States</option>
                <option>United Kingdom</option>
                <option>Canada</option>
                <option>Australia</option>
            </select>
        </div>

        <div class="form-group">
            <label for="password">Password *</label>
            <input type="password" id="password"
                   placeholder="Create a password"
                   minlength="8" required>
        </div>

        <div class="form-group">
            <label for="confirmPassword">Confirm Password *</label>
            <input type="password" id="confirmPassword"
                   placeholder="Re-enter your password" required>
        </div>

        <div class="terms">
            <input type="checkbox" id="terms" required>
            <label for="terms">
                I agree to the Terms & Conditions.
            </label>
        </div>

        <div class="buttons">
            <button type="submit" class="register-btn">
                Create Account
            </button>

            <button type="reset" class="reset-btn">
                Reset
            </button>
        </div>

    </form>

    <div class="login-link">
        Already have an account? <a href="#">Login here</a>
    </div>

</div>

<script>
    const form = document.getElementById("registrationForm");

    form.addEventListener("submit", function(event) {
        event.preventDefault();

        const password = document.getElementById("password").value;
        const confirmPassword =
            document.getElementById("confirmPassword").value;

        if (password !== confirmPassword) {
            alert("Passwords do not match!");
            return;
        }

        alert("Registration successful! Welcome aboard.");
        form.reset();
    });
</script>

</body>
</html>

