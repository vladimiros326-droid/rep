// DOM Elements
const floatingAssistant = document.getElementById('floatingAssistant');
const openChatBtn = document.getElementById('openChatBtn');
const chatModalFullscreen = document.getElementById('chatModalFullscreen');
const closeChatBtn = document.getElementById('closeChatBtn');
const chatInput = document.getElementById('chatInput');
const sendBtn = document.getElementById('sendBtn');
const chatMessages = document.getElementById('chatMessages');
const chatSuggestions = document.getElementById('chatSuggestions');

// State
let cartItems = 0;
let favorites = new Set();
let firstMessageSent = false;

// Open/Close Chat
function openChat() {
    chatModalFullscreen.classList.add('active');
    document.body.style.overflow = 'hidden';
}

function closeChat() {
    chatModalFullscreen.classList.remove('active');
    document.body.style.overflow = 'auto';
}

// Event Listeners
if (floatingAssistant) floatingAssistant.addEventListener('click', openChat);
if (openChatBtn) {
    openChatBtn.addEventListener('click', openChat);
}
if (closeChatBtn) closeChatBtn.addEventListener('click', closeChat);

// Close on Escape
document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && chatModalFullscreen.classList.contains('active')) {
        closeChat();
    }
});

// Close modal when clicking outside
chatModalFullscreen.addEventListener('click', (e) => {
    if (e.target === chatModalFullscreen) {
        closeChat();
    }
});

// Chat Input Handling
sendBtn.addEventListener('click', sendMessage);
chatInput.addEventListener('keydown', (e) => {
    if (e.key === 'Enter' && !e.shiftKey) {
        e.preventDefault();
        sendMessage();
    }
});

// Auto-resize textarea
chatInput.addEventListener('input', () => {
    chatInput.style.height = 'auto';
    chatInput.style.height = Math.min(chatInput.scrollHeight, 100) + 'px';
});

// Send Message Function
function sendMessage() {
    const text = chatInput.value.trim();

    if (!text) return;

    addMessage(text, 'user');
    chatInput.value = '';
    chatInput.style.height = 'auto';

    if (!firstMessageSent) {
        chatSuggestions.classList.add('hidden');
        firstMessageSent = true;
    }

    showLoader();

    // Call API instead of mock
    fetch('api.php?query=' + encodeURIComponent(text))
        .then(response => response.json())
        .then(data => {
            removeLoader();
            if (data.type === 'text') {
                addMessage(data.content, 'bot');
            } else if (data.type === 'products') {
                addMessage(data.message, 'bot');
                renderProducts(data.products);
            }
        })
        .catch(error => {
            console.error('Error:', error);
            removeLoader();
            addMessage('Извините, произошла ошибка при обработке вашего запроса.', 'bot');
        });
}

// Add Message to Chat
function addMessage(text, type) {
    const messageDiv = document.createElement('div');
    messageDiv.className = `message ${type}-message`;

    const p = document.createElement('p');
    p.textContent = text;

    messageDiv.appendChild(p);
    chatMessages.appendChild(messageDiv);

    chatMessages.scrollTop = chatMessages.scrollHeight;
}

function renderProducts(products) {
    if (!products || products.length === 0) return;

    const productsDiv = document.createElement('div');
    productsDiv.className = 'message bot-message products-carousel';

    let html = '<div class="chat-products-grid">';
    products.forEach(product => {
        html += `
            <div class="chat-product-card">
                <img src="${product.image}" alt="${product.name}">
                <div class="chat-product-info">
                    <h4>${product.emoji} ${product.name}</h4>
                    <p>${product.price}</p>
                    <div class="chat-product-actions">
                        <a href="${product.url}" class="view-btn">Посмотреть</a>
                        <button class="add-to-cart-btn-chat" data-name="${product.name}">В корзину</button>
                    </div>
                </div>
            </div>
        `;
    });
    html += '</div>';

    productsDiv.innerHTML = html;
    chatMessages.appendChild(productsDiv);

    // Add event listeners to new buttons
    productsDiv.querySelectorAll('.add-to-cart-btn-chat').forEach(btn => {
        btn.addEventListener('click', () => {
            cartItems++;
            updateCartIndicator();
            alert(`Товар "${btn.getAttribute('data-name')}" добавлен в корзину!`);
        });
    });

    chatMessages.scrollTop = chatMessages.scrollHeight;
}

// Show Loader
function showLoader() {
    const loaderDiv = document.createElement('div');
    loaderDiv.className = 'loader';
    loaderDiv.id = 'messageLoader';

    for (let i = 0; i < 3; i++) {
        const dot = document.createElement('div');
        dot.className = 'loader-dot';
        loaderDiv.appendChild(dot);
    }

    chatMessages.appendChild(loaderDiv);
    chatMessages.scrollTop = chatMessages.scrollHeight;
}

// Remove Loader
function removeLoader() {
    const loader = document.getElementById('messageLoader');
    if (loader) {
        loader.remove();
    }
}

// Load suggestions from DB
function loadSuggestions() {
    fetch('api.php?get_prompts=1')
        .then(response => response.json())
        .then(data => {
            chatSuggestions.innerHTML = '';
            data.forEach(prompt => {
                const btn = document.createElement('button');
                btn.className = 'suggestion-btn';
                btn.textContent = prompt.text;
                btn.addEventListener('click', () => {
                    chatInput.value = prompt.text;
                    sendMessage();
                });
                chatSuggestions.appendChild(btn);
            });
        });
}

// Initial load
loadSuggestions();

// Add to Cart
document.querySelectorAll('.add-to-cart-btn').forEach(btn => {
    btn.addEventListener('click', (e) => {
        e.stopPropagation();
        cartItems++;
        updateCartIndicator();
        alert('Товар добавлен в корзину!');
    });
});

// Update Cart Indicator
function updateCartIndicator() {
    const indicator = document.querySelector('.cart-indicator');
    if (cartItems > 0 && indicator) {
        indicator.style.display = 'block';
    }
}

// Loader Animation Styles
const style = document.createElement('style');
style.textContent = `
@keyframes bounce {
    0%, 80%, 100% { opacity: 0.3; transform: translateY(0); }
    40% { opacity: 1; transform: translateY(-10px); }
}

.loader {
    display: flex;
    gap: 4px;
    padding: 12px 0;
}

.loader-dot {
    width: 8px;
    height: 8px;
    border-radius: 50%;
    background: #A4A4A5;
    animation: bounce 1.4s infinite;
}

.loader-dot:nth-child(2) {
    animation-delay: 0.2s;
}

.loader-dot:nth-child(3) {
    animation-delay: 0.4s;
}

.chat-products-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
    gap: 12px;
    padding-bottom: 8px;
    width: 100%;
}

.chat-product-card {
    min-width: 150px;
    background: #f9f9f9;
    border-radius: 8px;
    overflow: hidden;
    border: 1px solid #eee;
}

.chat-product-card img {
    width: 100%;
    height: 100px;
    object-fit: cover;
}

.chat-product-info {
    padding: 8px;
}

.chat-product-info h4 {
    font-size: 14px;
    margin: 0 0 4px 0;
}

.chat-product-info p {
    font-weight: bold;
    color: #4DB027;
    margin: 0 0 8px 0 !important;
    background: none !important;
    padding: 0 !important;
}

.chat-product-actions {
    display: flex;
    gap: 4px;
    flex-wrap: wrap;
}

.view-btn, .add-to-cart-btn-chat {
    display: inline-block;
    padding: 6px 8px;
    background: #4DB027;
    color: white;
    text-decoration: none;
    font-size: 12px;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    font-family: inherit;
}

.add-to-cart-btn-chat {
    background: #333;
}

.add-to-cart-btn-chat:hover {
    background: #555;
}
`;
document.head.appendChild(style);
