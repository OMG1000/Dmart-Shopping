let products;
let token = sessionStorage.getItem("authToken"); 
ReadProduct("","");
	
function ReadProduct(searchText,catogory){
		
		
		
			$.ajax({
	        url: "/Dmart/Product?searchText="+searchText+"&catogory="+catogory, // Replace with your API route
	        method: "GET",
	        headers: {
            "Authorization": token // Send token in request header
        		},
	        success: function (response) {
	        	products=response;
	        	let trow=document.getElementById('list');
	        	trow.innerHTML="";
	        	response.Data.forEach((item,index)=>{
	        		
	        		
	        		trow.innerHTML+=`<tr>
						<td>${index+1}</td>
						<td><img class="img-product" src="../Gallery/${JSON.parse(item.Image)[0]}" /></td>
					    <td>${item.ProductTitle}</td>
						<td>${item.Description}</td>
						<td>₹${item.Price}</td>
						<td>${item.Stoke}</td>
						<td>
						<button onClick="Delete(${index});" class="btn btn-secondary m-1"><i class="bi bi-trash"></i></button>
						<button onClick="Edit(${index});" data-bs-toggle="modal" data-bs-target="#popupEditModal" class="btn btn-primary m-1"><i class="bi bi-pencil-square"></i></button>
						</td>

					</tr>`;
	        	})
	        	
	        	
	        },
	        error: function (xhr, status, error) {
	            console.error("Error:", error);
	        }
	    });
	}
	
	
	
	  $("#uploadProductBtn").on("click", function () {
        let token = sessionStorage.getItem("authToken");

        // Create FormData
        let formData = new FormData();
        formData.append("Type", $("#Type").val());
        formData.append("Title", $("#Title").val());
        formData.append("Descripton", $("#Descripton").val());
        formData.append("Price", $("#Price").val());
        formData.append("Stoke", $("#Stoke").val());
        formData.append("Catogory", $("#Catogory").val());

        // Append all selected files
        let files = $("#Image")[0].files;
        for (let i = 0; i < files.length; i++) {
            formData.append("Image", files[i]);
        }

        $.ajax({
            url: "/Dmart/Product",
            method: "POST",
            headers: {
                "Authorization": token
            },
            data: formData,
            processData: false,
            contentType: false,
            success: function (response) {
                console.log("Product uploaded:", response);
                window.location.reload();
            },
            error: function (xhr, status, error) {
                console.error("Error uploading product:", error);
            }
        });
    }); 
	    
	    
function Delete(index) {
    let form = new FormData();

    form.append('Type', 'Delete');
    form.append('Id', products.Data[index].Id);

    $.ajax({
        url: "/Dmart/Product",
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


function Edit(index){
	
	document.getElementById('id').value=products.Data[index].Id;
	document.getElementById('title').value=products.Data[index].ProductTitle;
	document.getElementById('descripton').innerHTML=products.Data[index].Description;
	document.getElementById('price').value=products.Data[index].Price;
	document.getElementById('stoke').value=products.Data[index].Stoke;
    document.getElementById('catagery').value=products.Data[index].Category;
	
}
	    
	    
	//========================Search========================
	
	$('#searchText').on('keyup',function(){
		
		let searchText=$('#searchText').val();
		let catogory=$('#catogory').val();
	
		ReadProduct(searchText,catogory);
	
	}) ;
	
	$('#catogory').on('change',function(){
		
		let searchText=$('#searchText').val();
		let catogory=$('#catogory').val();
	
		ReadProduct(searchText,catogory);
	})
	    
	    
	    