// ==========================================
// Dmart Shopping Cart Logic (localStorage)
// ==========================================

let cart = JSON.parse(localStorage.getItem('dmart_cart')) || [];

// Function to add the current product viewed on ProductDetails.jsp to the cart
function addCurrentToCart() {
    // We need to pull the ProductId from the URL or a global variable if available
    let params = new URLSearchParams(window.location.search);
    let productId = params.get('Id') || "0"; 

    let title = document.getElementById('title') ? document.getElementById('title').innerText : "Product";
    
    // Clean up the price string (remove rupees symbol and non-numeric characters)
    let priceText = document.getElementById('pricec') ? document.getElementById('pricec').innerText : "0";
    let price = priceText.replace(/[^\d.]/g, ''); 

    let image = document.getElementById('mainImage') ? document.getElementById('mainImage').src : "";

    addToCart(productId, title, price, image);
}

// Function to add a product to the cart
function addToCart(productId, title, price, image) {
    // Check if the product is already in the cart
    let existingItem = cart.find(item => item.id === productId);
    
    if (existingItem) {
        existingItem.qty += 1;
    } else {
        cart.push({
            id: productId,
            title: title,
            price: parseFloat(price),
            image: image,
            qty: 1
        });
    }
    
    saveCart();
    updateCartUI();
    alert(title + " added to your cart!");
}

// Function to remove item from cart
function removeFromCart(productId) {
    cart = cart.filter(item => item.id !== productId);
    saveCart();
    updateCartUI();
}

// Function to change quantity
function changeQty(productId, change) {
    let item = cart.find(item => item.id === productId);
    if (item) {
        item.qty += change;
        if (item.qty <= 0) removeFromCart(productId);
        else {
            saveCart();
            updateCartUI();
        }
    }
}

// Save cart to browser storage
function saveCart() {
    localStorage.setItem('dmart_cart', JSON.stringify(cart));
}

// Generate the HTML for the Cart UI
function updateCartUI() {
    let cartContainer = document.getElementById('cart-items-container');
    let cartCount = document.getElementById('cart-count'); // The badge on the navbar cart icon
    let cartTotal = document.getElementById('cart-total');
    
    if(!cartContainer) return; // Only update if we are on a page with the cart modal

    if (cart.length === 0) {
        cartContainer.innerHTML = '<p class="text-center text-muted">Your cart is empty.</p>';
        if (cartCount) cartCount.innerText = "0";
        if (cartTotal) cartTotal.innerText = "0.00";
        return;
    }

    let html = '';
    let total = 0;
    let count = 0;

    cart.forEach(item => {
        let itemTotal = item.price * item.qty;
        total += itemTotal;
        count += item.qty;

        html += `
        <div class="d-flex justify-content-between align-items-center mb-3 border-bottom pb-2">
            <div>
                <h6 class="my-0">${item.title}</h6>
                <small class="text-muted">${item.price.toFixed(2)}</small>
            </div>
            <div class="d-flex align-items-center">
                <button class="btn btn-sm btn-outline-secondary px-2" onclick="changeQty('${item.id}', -1)">-</button>
                <span class="mx-2">${item.qty}</span>
                <button class="btn btn-sm btn-outline-secondary px-2" onclick="changeQty('${item.id}', 1)">+</button>
                <button class="btn btn-sm btn-danger ms-3" onclick="removeFromCart('${item.id}')">X</button>
            </div>
            <span class="text-muted">${itemTotal.toFixed(2)}</span>
        </div>`;
    });

    cartContainer.innerHTML = html;
    if (cartCount) cartCount.innerText = count;
    if (cartTotal) cartTotal.innerText = total.toFixed(2);
}

// Checkout function - Sends all items to Order Servlet
async function checkout() {
    if (cart.length === 0) {
        alert("Your cart is empty!");
        return;
    }

    // Get user details for order
    let name = document.getElementById('checkout-name').value;
    let mobile = document.getElementById('checkout-mobile').value;
    let address = document.getElementById('checkout-address').value;

    if (!name || !mobile || !address) {
        alert("Please fill in all checkout details!");
        return;
    }

    // Loop through each cart item and send it to the Java backend Order servlet
    try {
        for (let item of cart) {
            let form = new FormData();
            form.append("Type", "Insert");
            form.append("Name", name);
            form.append("Mobile", mobile);
            form.append("Address", address);
            form.append("Product", item.id);
            form.append("Amount", (item.price * item.qty).toString());
            form.append("Qty", item.qty.toString());

            await fetch("/Dmart/Order", {
                method: "POST",
                body: form
            });
        }
        
        // Success!
        alert("Order placed successfully!");
        cart = []; // Clear cart
        saveCart();
        updateCartUI();
        
        // Close modal or redirect to myOrders
        window.location.href = "/Dmart/myOrders.jsp";

    } catch (error) {
        console.error("Checkout failed:", error);
        alert("There was an error placing your order. Please try again.");
    }
}

// Initialize cart UI on page load
document.addEventListener('DOMContentLoaded', updateCartUI);
