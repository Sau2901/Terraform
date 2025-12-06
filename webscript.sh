#! /bin/bash
#
#
sudo apt update -y

sudo apt install apache2 -y

sudo systemctl enable apache2

sudo systemctl start apache2

#create HTML file
#
#
echo "<html lang="en">
<head>
<meta charset="UTF-8">
<title>Saurav Kumar — Portfolio</title>
<style>
  body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #0d1117;
    color: #e6edf3;
    padding: 30px;
  }
  .card {
    max-width: 750px;
    margin: auto;
    background: #161b22;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 0 25px rgba(0,0,0,0.3);
  }
  h1, h2 { margin-bottom: 10px;color:#58a6ff }
  p { line-height: 1.6; }
  .sec { margin-top: 25px; padding-top: 10px; border-top: 1px solid #30363d; }
</style>
</head>
<body>

<div class="card">

  <h1>Saurav Kumar</h1>
  <p><strong>Email:</strong> sk0884518@gmail.com<br>
     <strong>Phone:</strong> +91-9798127831<br>
     <strong>LinkedIn:</strong> linkedin.com/in/SauravKumar<br>
     <strong>GitHub:</strong> github.com/sau2901</p>

  <div class="sec">
    <h2>Education</h2>
    <p>B.Tech. Electronics & Communication Engineering<br>
    Haldia Institute of Technology — CGPA 8.18 (2025)</p>
  </div>

  <div class="sec">
    <h2>Experience</h2>
    <p><strong>Associate — DCG Data Core System Pvt Ltd</strong> (Apr 2025 – Current)<br>
    Document processing, data extraction, report generation.</p>

    <p><strong>Data Analyst — Devtown</strong> (Feb 2023 – May 2023)<br>
    Analyzed project datasets, improved efficiency by 15%.</p>
  </div>

  <div class="sec">
    <h2>Projects</h2>
    <p><strong>Instagram Clone</strong><br>
    HTML, CSS, JS — Interactive social platform UI.</p>

    <p><strong>Loan Dataset Analysis</strong><br>
    Python, Pandas — Analyzed 5000+ loan records.</p>

    <p><strong>Fire Fighting Bot</strong><br>
    Arduino, C++ — 90% accuracy in fire detection.</p>
  </div>

  <div class="sec">
    <h2>Skills</h2>
    <p>HTML, CSS, JavaScript, Python, C++, SQL, IoT, Data Analysis</p>
  </div>

  <div class="sec">
    <h2>Achievements</h2>
    <p>270+ LeetCode problems solved<br>
       Wipro Talent Next (4 months)<br>
       Devtown Internship (4 months)
    </p>
  </div>

</div>

</body>
</html>" | sudo tee /var/www/html/index.html
