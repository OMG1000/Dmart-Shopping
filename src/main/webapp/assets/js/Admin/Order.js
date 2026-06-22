let token = sessionStorage.getItem("authToken"); 
ReadOrder("Pending")

function SearchProductByStatus(value){
	
	ReadOrder(value);
	
}



function ReadOrder(status){
	
	let form = new FormData();

    form.append('Type', 'ReadordersAdmin');
    form.append('Status', status);
  
  
    $.ajax({
        url: "/Dmart/Order",
        method: "POST",
         headers: {
            "Authorization": token // Send token in request header
        		},
        data: form,
        processData: false,  // Important for FormData
        contentType: false,  // Important for FormData
        success: function (response) {
			console.log(response);
			displaydata(response.Data)
        },
        error: function (xhr, status, error) {
            console.error("Error:", error);
        }
    });
	
}


  
    let p;

function displaydata(data) {
    let list = document.getElementById('list');
    list.innerHTML = ""; // clear existing rows if needed

    data.forEach((item, index) => {
        console.log(item);
        p = item.Product;

        const currentStatus = item.Status || "Pending";

        list.innerHTML += `
        <tr>
            <td>${index + 1}</td>
            <td><img class="image" src="../Gallery/${JSON.parse(item.Image)[0]}" /></td>
            <td>${item.ProductTitle}</td>
            <td>${item.Description}</td>
            <td>${Bill(item.Name, item.Mobile, item.Address)}</td>
            <td>${item.Qty}</td>
            <td>${item.Amout}</td>
            <td>
                <select  onchange="updateStatus('${item.id}', this.value)">
                    <option value="Pending" ${currentStatus === "Pending" ? "selected" : ""}>Pending</option>
                    <option value="Cancel" ${currentStatus === "Cancel" ? "selected" : ""}>Cancel</option>
                    <option value="Delivered" ${currentStatus === "Delivered" ? "selected" : ""}>Delivered</option>
                    <option value="Out of Delivery" ${currentStatus === "Out of Delivery" ? "selected" : ""}>Out of Delivery</option>
                </select>
            </td>
        </tr>
        `;
    });
}


function updateStatus(orderId, newStatus) {
    console.log(`Updating Order ID: ${orderId} to Status: ${newStatus}`);

 	let form = new FormData();

    form.append('Type', 'UpdateStatus');
    form.append('Id', orderId);
    form.append('Status', newStatus);
    
  
  
    $.ajax({
        url: "/Dmart/Order",
        method: "POST",
         headers: {
            "Authorization": token // Send token in request header
        		},
        data: form,
        processData: false,  // Important for FormData
        contentType: false,  // Important for FormData
        success: function (response) {
			window.location.reload();
        },
        error: function (xhr, status, error) {
            console.error("Error:", error);
        }
    });
}


	function Bill(Name, Mobile, Address) {
    return `
        <div style="">
            <p><strong>Name:</strong> ${Name}</p>
            <p><strong>Mobile:</strong> ${Mobile}</p>
            <p><strong>Address:</strong><br>${Address}</p>
        </div>
    `;
}




	