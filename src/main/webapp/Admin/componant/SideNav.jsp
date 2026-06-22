<%
String ID = request.getParameter("ID");
%>

<nav class="col-md-2 d-none d-md-block bg-light sidebar">
  <div class="sidebar-sticky">
    <ul class="nav flex-column">
      <li class="nav-item">
        <a class="nav-link <%= "Dashboard".equals(ID) ? "active" : "" %>" href="Dashboard.jsp?ID=Dashboard">
          <span data-feather="home"></span>
          Dashboard <span class="sr-only">(current)</span>
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link <%= "Order".equals(ID) ? "active" : "" %>" href="Order.jsp?ID=Order">
          <span data-feather="file"></span>
          Orders
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link <%= "Product".equals(ID) ? "active" : "" %>" href="Product.jsp?ID=Product">
          <span data-feather="shopping-cart"></span>
          Products
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link <%= "Customer".equals(ID) ? "active" : "" %>" href="Customer.jsp?ID=Customer">
          <span data-feather="users"></span>
          Customers
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link <%= "Reports".equals(ID) ? "active" : "" %>" href="Reports.jsp?ID=Reports">
          <span data-feather="bar-chart-2"></span>
          Reports
        </a>
      </li>
      <li class="nav-item">
        <a class="nav-link <%= "Transaction".equals(ID) ? "active" : "" %>" href="Transaction.jsp?ID=Transaction">
          <span data-feather="layers"></span>
          Transaction
        </a>
      </li>
    </ul>
  </div>
</nav>
