

//top 10 product get 

	let produts;
   let form = new FormData();



    $.ajax({
        url: "/Dmart/ProductUser",
        method: "POST",
        data: form,
        processData: false,  // Important for FormData
        contentType: false,  // Important for FormData
        success: function (response) {
            
         
            produts=response.Data;

            Display(produts);
        },
        error: function (xhr, status, error) {
            console.error("Error:", error);
        }
    });

    
    
    function Display(array){
		
		let productList=document.getElementById('productList');
		productList.innerHTML="";
		array.forEach((item,index)=>{
			
			productList.innerHTML=productList.innerHTML+
			`
			 <div class="card">
                    <img src="./Gallery/${JSON.parse(item.Image)[0]}" class="card-img-top product-img" alt="${item.ProductTitle}">
                    <div class="card-body">
                        <h5 class="card-title two-line-ellipsis ">${item.ProductTitle}</h5>
                        <p class="card-text two-line-ellipsis ">${item.Description}</p>
                        <p class="card-text"><strong>₹ ${item.Price} </strong></p>
                        <a href="ProductDetails.jsp?Id=${item.Id}" class="btn btn-primary">View Details</a>
                    </div>
                </div>
         
         
			
			`;
			
			
			
		})
		
	}