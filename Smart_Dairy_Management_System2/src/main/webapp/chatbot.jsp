<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AI Chatbot</title>
<style>
body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background: #e3e9f0;
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  margin: 0;
}
.chat-container { width: 100%; max-width: 600px; height: 80vh; background: #fff; border-radius: 20px; box-shadow: 0 8px 25px rgba(0,0,0,0.2); display:flex; flex-direction:column; overflow:hidden;}
.chat-header { background: linear-gradient(135deg, #4CAF50, #2E7D32); color:white; padding:20px; text-align:center; font-size:20px; font-weight:bold; letter-spacing:1px;}
#chatbox { flex:1; padding:15px; overflow-y:auto; background:#f7f9fc; display:flex; flex-direction:column;}
.user { background:#DCF8C6; align-self:flex-end; border-bottom-right-radius:2px; padding:10px; margin:5px 0;}
.bot { background:#E8EAF6; align-self:flex-start; border-bottom-left-radius:2px; padding:10px; margin:5px 0;}
.chat-input { display:flex; border-top:1px solid #ccc; padding:10px; background:#fff;}
.chat-input input { flex:1; padding:14px; border:1px solid #ccc; border-radius:25px; outline:none;}
.chat-input button { background:#4CAF50; color:white; border:none; padding:14px 20px; margin-left:10px; border-radius:25px; cursor:pointer;}
.chat-input button:hover { background:#45a049;}
</style>
</head>
<body>
<div class="chat-container">
  <div class="chat-header">🤖 Smart AI Chatbot</div>
  <div id="chatbox"></div>
  <div class="chat-input">
    <input type="text" id="userInput" placeholder="Type a message..." onkeypress="if(event.key==='Enter') sendMessage()"/>
    <button onclick="sendMessage()">Send</button>
  </div>
</div>

<script>
function sendMessage() {
    const input = document.getElementById('userInput').value.trim();
    if(!input) return;

    const chatbox = document.getElementById('chatbox');
    chatbox.innerHTML += `<div class="user">You: ${input}</div>`;
    chatbox.scrollTop = chatbox.scrollHeight;

    
    fetch('/webappmaven/chatMessage', {
    method: 'POST',
    headers: {'Content-Type':'application/x-www-form-urlencoded'},
    body: 'message=' + encodeURIComponent(input)
}).then(res => res.text())
    .then(data => {
    
        chatbox.innerHTML += `<div class="bot">Bot: ${data}</div>`;
        chatbox.scrollTop = chatbox.scrollHeight;
    })
    .catch(err => {
        chatbox.innerHTML += `<div class="bot">Bot Error: ${err}</div>`;
        chatbox.scrollTop = chatbox.scrollHeight;
    });

    document.getElementById('userInput').value = '';
}
</script>
</body>
</html>
