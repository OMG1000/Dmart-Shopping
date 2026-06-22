


let form = new FormData();

    form.append('Type', 'Myorder');

  
  
    $.ajax({
        url: "/Dmart/Order",
        method: "POST",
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
    
    
    let p;
    function displaydata(data){
		
		let list=document.getElementById('list');
		data.forEach((item,index)=>{
			console.log();
			p=item.Product;
			list.innerHTML+=`
			<tr>
					<td>${index+1}</td>
					<td><img class="image" src="./Gallery/${JSON.parse(item.Image)[0]}" /></td>
					<td>${item.ProductTitle}</td>
					<td>${item.Description}</td>
					<td>${Bill(item.Name,item.Mobile,item.Address)}</td>
					<td>${item.Status}</td>
				</tr>
			`;
			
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

	