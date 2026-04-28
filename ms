<!DOCTYPE html>
<html lang="th">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MS Official</title>
<style>
body { font-family:sans-serif; background:#f0f6ff; text-align:center; padding:40px; }
.box { background:white; padding:20px; border-radius:12px; max-width:350px; margin:auto; box-shadow:0 10px 30px rgba(0,0,0,0.1);}
input { width:100%; padding:10px; margin:10px 0; border-radius:8px; border:1px solid #ccc;}
button { width:100%; padding:10px; border:none; border-radius:8px; background:#1A56DB; color:white; font-weight:bold;}
#dashboard { display:none; }
</style>
</head>
<body>

<div class="box" id="auth">
<h2>สมัคร / เข้าสู่ระบบ</h2>
<input id="username" placeholder="ชื่อผู้ใช้">
<input id="password" type="password" placeholder="รหัสผ่าน">
<button onclick="register()">สมัครสมาชิก</button>
<button onclick="login()">เข้าสู่ระบบ</button>
</div>

<div class="box" id="dashboard">
<h2>ยินดีต้อนรับ <span id="user"></span> 🎉</h2>
<p>คุณเข้าสู่ระบบแล้ว</p>
<button onclick="logout()">ออกจากระบบ</button>
</div>

<script>
let users = JSON.parse(localStorage.getItem("users")) || {};

function register(){
  let u = username.value;
  let p = password.value;
  if(!u || !p) return alert("กรอกให้ครบ");
  if(users[u]) return alert("มีผู้ใช้นี้แล้ว");

  users[u] = p;
  localStorage.setItem("users", JSON.stringify(users));
  alert("สมัครสำเร็จ");
}

function login(){
  let u = username.value;
  let p = password.value;

  if(users[u] === p){
    localStorage.setItem("login", u);
    showDashboard();
  } else {
    alert("ผิด");
  }
}

function showDashboard(){
  let u = localStorage.getItem("login");
  if(!u) return;

  auth.style.display="none";
  dashboard.style.display="block";
  user.innerText = u;
}

function logout(){
  localStorage.removeItem("login");
  location.reload();
}

showDashboard();
</script>

</body>
</html>
