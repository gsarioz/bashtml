#!/bin/bash
while true; do
{
cat <<'EOF'
HTTP/1.1 200 OK
Content-Type: text/html

<!doctype html>
<html>
<head>
<meta charset="utf-8">
<title>Bash Powered Website</title>

<style>
body{
    margin:0;
    height:100vh;
    overflow:hidden;
    background:#020617;
    font-family:Courier New, monospace;
    display:flex;
    justify-content:center;
    align-items:center;
    color:#22c55e;
}

.scanlines{
    position:fixed;
    inset:0;
    background:
    repeating-linear-gradient(
        to bottom,
        rgba(255,255,255,0.03),
        rgba(255,255,255,0.03) 1px,
        transparent 2px,
        transparent 4px
    );
    pointer-events:none;
    animation:flicker .15s infinite;
}

@keyframes flicker{
    0%{opacity:.95}
    50%{opacity:1}
    100%{opacity:.96}
}

.box{
    width:800px;
    max-width:90%;
    background:#0f172a;
    border:2px solid #22c55e;
    border-radius:20px;
    padding:30px;
    box-shadow:0 0 50px #22c55e66;
    position:relative;
}

.top{
    display:flex;
    gap:10px;
    margin-bottom:20px;
}

.dot{
    width:15px;
    height:15px;
    border-radius:50%;
}

.r{background:#ef4444;}
.y{background:#facc15;}
.g{background:#22c55e;}

.typing{
    font-size:32px;
    overflow:hidden;
    white-space:nowrap;
    border-right:3px solid #22c55e;
    width:0;
    animation:
        typing 3s steps(40,end) forwards,
        blink .8s infinite;
}

@keyframes typing{
    from{width:0}
    to{width:100%}
}

@keyframes blink{
    50%{border-color:transparent}
}

pre{
    margin-top:30px;
    color:#38bdf8;
    font-size:17px;
}

.footer{
    margin-top:25px;
    color:#facc15;
    animation:spin 4s linear infinite;
    display:inline-block;
}

@keyframes spin{
    from{transform:rotate(-2deg)}
    50%{transform:rotate(2deg)}
    to{transform:rotate(-2deg)}
}

.glow{
    position:absolute;
    inset:-100px;
    background:radial-gradient(circle,#22c55e22,transparent 70%);
    z-index:-1;
}
</style>
</head>

<body>

<div class="scanlines"></div>

<div class="box">
<div class="glow"></div>

<div class="top">
<div class="dot r"></div>
<div class="dot y"></div>
<div class="dot g"></div>
</div>

<div class="typing">
$ echo "HEY I'M A WEBSITE RUNNING IN BASH"
</div>

<pre>
        .--.
       |o_o |
       |:_/ |
      //   \ \
     (|     | )
    /'\_   _/`\
    \___)=(___/

bash + nc = enterprise web hosting
</pre>

<div class="footer">
root@internet:~# deployed successfully
</div>

</div>

</body>
</html>
EOF
} |  ncat -l 5009 --keep-open
