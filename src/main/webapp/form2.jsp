<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Themed Beautiful Form</title>
    <style>
       

        @import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&display=swap');

        body {
            font-family: 'Montserrat', sans-serif;
            margin: 0;
            padding: 40px 20px;
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .form-container {
            background: #ffffff;
            padding: 30px 40px;
            max-width: 600px;
            width: 100%;
            border-radius: 16px;
            box-shadow: 0 12px 30px rgba(38, 30, 97, 0.3);
            transition: transform 0.3s ease;
        }
        .form-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 16px 40px rgba(38, 30, 97, 0.5);
        }

        h1 {
            text-align: center;
            font-weight: 600;
            font-size: 2.4rem;
            background: -webkit-linear-gradient(45deg, #6a11cb, #ff6a00);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 30px;
        }

        label {
            display: block;
            font-weight: 600;
            margin-bottom: 8px;
            color: #3a3a3a;
            font-size: 1rem;
        }

        input[type="text"],
        textarea {
            width: 100%;
            padding: 12px 16px;
            margin-bottom: 20px;
            border: 2px solid #ddd;
            border-radius: 10px;
            font-size: 1rem;
            transition: border-color 0.3s;
            box-sizing: border-box;
            font-family: 'Montserrat', sans-serif;
        }

        input[type="text"]:focus,
        textarea:focus {
            outline: none;
            border-color: #6a11cb;
            box-shadow: 0 0 8px rgba(106, 17, 203, 0.4);
        }

        textarea {
            resize: vertical;
            min-height: 100px;
        }

        /* Radio group container with nice spacing */
        .radio-group,
        .hobby-group {
            margin-bottom: 25px;
        }

        .radio-item {
            display: inline-flex;
            align-items: center;
            margin-right: 25px;
            cursor: pointer;
            position: relative;
            font-size: 1rem;
            color: #3a3a3a;
            user-select: none;
            transition: color 0.3s;
        }

        /* Hide  native radio input */
        .radio-item input[type="radio"] {
            position: absolute;
            opacity: 0;
            cursor: pointer;
            height: 0;
            width: 0;
        }

        /* Custom radio circle */
        .radio-custom {
            width: 22px;
            height: 22px;
            border: 2.5px solid #6a11cb;
            border-radius: 50%;
            margin-right: 10px;
            box-sizing: border-box;
            transition: border-color 0.3s;
        }

        /* Checked state for radio */
        .radio-item input[type="radio"]:checked ~ .radio-custom {
            background: #6a11cb;
            border-color: #6a11cb;
            box-shadow: 0 0 6px #6a11cb;
        }

        .radio-item:hover {
            color: #6a11cb;
        }

        .radio-item:hover .radio-custom {
            border-color: #ff6a00;
        }

        input[type="submit"] {
            background: linear-gradient(45deg, #6a11cb, #ff6a00);
            color: white;
            font-weight: 600;
            font-size: 1.2rem;
            padding: 14px 0;
            width: 100%;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            box-shadow: 0 8px 20px rgba(255, 106, 0, 0.4);
            transition: background 0.3s ease, box-shadow 0.3s ease;
            user-select: none;
            font-family: 'Montserrat', sans-serif;
        }

        input[type="submit"]:hover {
            background: linear-gradient(45deg, #ff6a00, #6a11cb);
            box-shadow: 0 10px 24px rgba(106, 17, 203, 0.6);
        }

        /* Responsive for smaller devices */
        @media (max-width: 480px) {
            .form-container {
                padding: 20px;
            }
            .radio-item {
                margin-right: 15px;
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>

    <div class="form-container">
        <h1>Form 2</h1>
        <form>
            <label for="firstname">First Name</label>
            <input type="text" name="firstname" id="firstname" required />

            <label for="email">Email</label>
            <input type="text" name="email" id="email" required />

            <label for="password">Password</label>
            <input type="text" name="password" id="password" required />

            <label>Enter Your Gender</label>
            <div class="radio-group" aria-label="Gender selection">
                <label class="radio-item" for="male">
                    <input type="radio" id="male" name="gender" value="Male" required />
                    <span class="radio-custom"></span> Male
                </label>
                <label class="radio-item" for="female">
                    <input type="radio" id="female" name="gender" value="Female" />
                    <span class="radio-custom"></span> Female
                </label>
                <label class="radio-item" for="other">
                    <input type="radio" id="other" name="gender" value="Other" />
                    <span class="radio-custom"></span> Other
                </label>
            </div>

            <label>Hobby</label>
            <div class="hobby-group" aria-label="Hobby selection">
                <label class="radio-item" for="cricket">
                    <input type="radio" id="cricket" name="hobby" value="cricket" required />
                    <span class="radio-custom"></span> Cricket
                </label>
                <label class="radio-item" for="volleyball">
                    <input type="radio" id="volleyball" name="hobby" value="volleyball" />
                    <span class="radio-custom"></span> Volleyball
                </label>
                <label class="radio-item" for="pickleball">
                    <input type="radio" id="pickleball" name="hobby" value="pickleball" />
                    <span class="radio-custom"></span> Pickleball
                </label>
            </div>

            <label for="address">Address</label>
            <textarea id="address" name="address" placeholder="Enter your address here..."></textarea>

            <label for="city">City</label>
            <input type="text" id="city" name="city" required />

            <input type="submit" value="Submit" />
        </form>
    </div>

</body>
</html>

