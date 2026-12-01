<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Order Page</title>
    <style>
        body { background-color: #90EE90; font-family: Arial, sans-serif; margin: 0; padding: 20px; }
        .header { text-align: center; font-weight: bold; font-size: 18px; margin-bottom: 20px;}
        .main-table { width: 800px; margin: 0 auto; border-collapse: collapse; }
        .main-table td { vertical-align: top; padding: 10px; }
        .label { font-weight: bold; font-size: 12px; margin-bottom: 5px; display: block;}
        .input-box { border: 1px solid #777; padding: 3px; width: 150px; margin-bottom: 15px;}
        .list-box { border: 1px solid #777; background-color: white; width: 200px; height: 120px; }
        .cart-box { border: 1px solid #777; background-color: white; width: 250px; height: 120px; margin-bottom: 10px; font-family: monospace; padding: 5px;}
        .btn { background-color: #e0e0e0; border: 1px solid #777; padding: 5px 15px; cursor: pointer; font-weight: bold; font-size: 12px;}
        .pay-btn { background-color: #ff0000; color: white; padding: 5px 20px; border: none; cursor: pointer; font-weight: bold; margin-top: 20px;}
    </style>
</head>
<body>
    <div class="header">DOMINION BOOKSTORE ORDER PAGE</div>
    <form action="PlaceOrderServlet" method="post">
        <table class="main-table">
            <tr>
                <td width="35%">
                    <span class="label">USERNAME: <span style="color: blue;"><%= session.getAttribute("user") %></span></span>
                    <span class="label" style="margin-top: 20px;">BOOK TITLE:</span>
                    <select name="book_title" class="list-box" size="5">
                        <option>Success Buttons</option>
                        <option>Covenant Wealth</option>
                    </select>
                </td>
                <td width="35%" align="center">
                    <span class="label" style="text-align: left;">UNIT PRICE: <input type="text" name="price" value="500" class="input-box" readonly style="width: 80px;"></span>
                    <span class="label" style="text-align: left;">QUANTITY: <input type="number" name="quantity" value="1" class="input-box" style="width: 80px;"></span>
                    <button type="button" class="btn">ADD TO CART</button>
                    <span class="label" style="margin-top: 20px;">DELIVERY ADDRESS:</span>
                    <textarea name="address" rows="3" style="width: 90%; border: 1px solid #777;"></textarea>
                </td>
                <td width="30%">
                    <span class="label">CART:</span>
                    <div class="cart-box"></div>
                    <span class="label">COST (=N=): <input type="text" name="total_cost" value="0" class="input-box" style="width: 80px;" readonly></span>
                </td>
            </tr>
            <tr>
                <td colspan="3" align="center" style="padding-top: 30px;">
                    <span class="label">PAYMENT</span><br><br>
                    <span class="label" style="display: inline;">CARD NUMBER: <input type="text" style="width: 250px; border: 1px solid #777;"></span>
                    <span class="label" style="display: inline; margin-left: 20px;">CARD PIN: <input type="password" style="width: 100px; border: 1px solid #777;"></span>
                    <br>
                    <button type="submit" class="pay-btn">PAY</button>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>