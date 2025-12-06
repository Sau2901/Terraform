#! /bin/bash
#
#
sudo apt update -y

sudo apt install apache2 -y

sudo systemctl enable apache2

sudo systemctl start apache2

echo "<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Aesthetic Webpage</title>

<style>
    body{
        margin:0;
        font-family: Arial, sans-serif;
        background:#f8f9fc;
        color:#333;
    }
    header{
        background:#4b6ef5;
        padding:40px 20px;
        text-align:center;
        color:#fff;
    }
    header h1{
        margin:0;
        font-size:38px;
        letter-spacing:1px;
    }
    .container{
        max-width:900px;
        margin:40px auto;
        background:#fff;
        padding:30px;
        border-radius:12px;
        box-shadow:0 4px 15px rgba(0,0,0,0.1);
    }
    .container h2{
        margin-top:0;
        font-size:26px;
        color:#4b6ef5;
    }
    .btn{
        display:inline-block;
        padding:12px 22px;
        background:#4b6ef5;
        color:#fff;
        text-decoration:none;
        border-radius:8px;
        margin-top:20px;
    }
    .btn:hover{
        background:#3454d1;
    }
    footer{
        text-align:center;
        padding:20px;
        color:#666;
    }
</style>

</head>
<body>

<header>
    <h1>Welcome to My Webpage</h1>
</header>

<div class="container">
    <h2>About This Page</h2>
    <p>
        This is a simple and aesthetic HTML + CSS webpage designed to look clean and modern.
        You can customize text, colors, and layout easily as per your needs.
    </p>

    <a href="#" class="btn">Learn More</a>
</div>

<footer>
    © 2025 My Webpage
</footer>

</body>
</html>" | sudo tee /var/www/html/index.html

