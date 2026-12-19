<%@ page contentType="text/html;charset=UTF-8" %>
<%
String[][] products = {
    {"MacBook Pro", "189999", "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600"},
    {"Sony Headphones", "24999", "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600"},
    {"Smart Watch", "12999", "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600"},
    {"iPhone", "79999", "https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?w=600"}
};

java.util.Map<String,Integer> cart =
    (java.util.Map<String,Integer>) session.getAttribute("cart");

if (cart == null) {
    cart = new java.util.LinkedHashMap<>();
    session.setAttribute("cart", cart);
}

String action = request.getParameter("action");
String id = request.getParameter("id");

if ("add".equals(action) && id != null) {
    try {
        int index = Integer.parseInt(id);
        if (index >= 0 && index < products.length) {
            cart.put(id, cart.getOrDefault(id, 0) + 1);
        }
    } catch (NumberFormatException ignored) {}
}

if ("remove".equals(action) && id != null) {
    cart.remove(id);
}

if ("clear".equals(action)) {
    cart.clear();
}

long total = 0;
int count = 0;

for (String key : cart.keySet()) {
    int index = Integer.parseInt(key);
    int quantity = cart.get(key);
    total += Long.parseLong(products[index][1]) * quantity;
    count += quantity;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>TECHZONE | Online Store</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<header>
    <h1>TECH<span>ZONE.</span></h1>
    <nav>
        <a href="#products">Products</a>
        <a href="#cart">Cart (<%= count %>)</a>
    </nav>
</header>

<section class="hero">
    <p>THE FUTURE OF TECHNOLOGY</p>
    <h2>Upgrade Your<br>Digital Life.</h2>
    <a href="#products" class="shop-btn">Shop Now →</a>
</section>

<section id="products" class="products">
    <h2>Featured Products</h2>

    <div class="grid">
    <% for (int i = 0; i < products.length; i++) { %>
        <div class="product">
            <img src="<%= products[i][2] %>" alt="Product">
            <h3><%= products[i][0] %></h3>
            <p>₹<%= products[i][1] %></p>
            <a class="add-btn" href="?action=add&id=<%= i %>">
                Add to Cart
            </a>
        </div>
    <% } %>
    </div>
</section>

<section id="cart" class="cart">
    <h2>Your Shopping Cart</h2>

    <% if (cart.isEmpty()) { %>
        <p>Your cart is empty.</p>
    <% } else { %>
        <% for (String key : cart.keySet()) {
            int i = Integer.parseInt(key);
        %>
            <div class="cart-item">
                <span><%= products[i][0] %></span>
                <span>Quantity: <%= cart.get(key) %></span>
                <span>₹<%= Long.parseLong(products[i][1]) * cart.get(key) %></span>
                <a href="?action=remove&id=<%= i %>">Remove</a>
            </div>
        <% } %>

        <h3>Total: ₹<%= total %></h3>
        <a class="add-btn" href="?action=clear">Clear Cart</a>
        <button class="add-btn" onclick="alert('Demo checkout! No payment processed.')">
            Checkout
        </button>
    <% } %>
</section>

<footer>
    TECHZONE © 2026 | Built with Java, Maven & Jenkins
</footer>

</body>
</html>