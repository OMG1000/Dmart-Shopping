
Transaction();

function Transaction(){
	
		let form = new FormData();

    form.append('Type', 'ReadordersAdmin');
    form.append('Status', "Delivered");
  
  
    $.ajax({
        url: "/Dmart/Order",
        method: "POST",
        data: form,
        processData: false,  // Important for FormData
        contentType: false,  // Important for FormData
        success: function (response) {
			displayTransction(response.Data)
        },
        error: function (xhr, status, error) {
            console.error("Error:", error);
        }
    });
	
}

function displayTransction(data){
	
	 let list = document.getElementById('list');
    list.innerHTML = ""; // clear existing rows if needed
    
    let amount=0;
    data.forEach((item, index) => {
       
        const currentStatus = item.Status || "Pending";
        
        amount=amount+item.Amout;
        list.innerHTML += `
        <tr>
            <td>${index + 1}</td>
            <td>${item.id}</td>
            
            <td>${Bill(item.Name, item.Mobile, item.Address)}</td>
            <td>${item.Amout}</td>
            <td>COD</td>
        </tr>
        `;
    });
    
    document.getElementById('total').innerHTML="Total: ₹"+amount;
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
