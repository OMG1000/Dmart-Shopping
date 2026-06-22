
const urlParams = new URLSearchParams(window.location.search);
const id = urlParams.get('Id');
let product=null;

let images=[] ;
let currentIndex = 0;

  const mainImage = document.getElementById("mainImage");
  const thumbnails = document.getElementById("thumbnails");

if(id){
	
	
		$.ajax({
	        url: "/Dmart/productDetails?Id="+id, // Replace with your API route
	        method: "GET",
	        success: function (response) {
	        	
	        	console.log(response);
	        	product=response.Data[0];
	        	
	        	document.getElementById('title').innerHTML=response.Data[0].ProductTitle;
	        	document.getElementById('description').innerHTML=response.Data[0].Description;
	        	document.getElementById('pricec').innerHTML="Price: ₹"+ response.Data[0].Price;
	        	
	        	//imageUrls=JSON.parse(response.Data[0].Image);
	        	JSON.parse(response.Data[0].Image).forEach((item)=>{
					
					images.push("./Gallery/"+item);
				})
	            updateMainImage();
	        	
	        },
	        error: function (xhr, status, error) {
	            console.error("Error:", error);
	        }
	    });
	
}



function Order(){
	
	let qty=document.getElementById('qty').value;
	let name=document.getElementById('customerName').value;
	let address=document.getElementById('address').value;
	let mobile=document.getElementById('mobileNumber').value;
	
	
	let form = new FormData();

    form.append('Type', 'Insert');
    form.append('Name', name);
    form.append('Mobile', mobile);
    form.append('Address', address);
    form.append('Product', id );
    form.append('Amount',(parseInt(qty)*product.Price) );
    form.append('Qty', qty);
  
  
    $.ajax({
        url: "/Dmart/Order",
        method: "POST",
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




 function renderThumbnails() {
    thumbnails.innerHTML = '';
    images.forEach((img, index) => {
      const thumb = document.createElement("img");
      thumb.src = img;
      thumb.classList.toggle("active", index === currentIndex);
      thumb.onclick = () => {
        currentIndex = index;
        updateMainImage();
      };
      thumbnails.appendChild(thumb);
    });
  }

  function updateMainImage() {
    mainImage.src = images[currentIndex];
    renderThumbnails();
  }

  function nextImage() {
    currentIndex = (currentIndex + 1) % images.length;
    updateMainImage();
  }

  function prevImage() {
    currentIndex = (currentIndex - 1 + images.length) % images.length;
    updateMainImage();
  }

  function openFullscreen() {
    document.getElementById("fullscreenImage").src = images[currentIndex];
    document.getElementById("fullscreenModal").style.display = "flex";
  }

  function closeFullscreen() {
    document.getElementById("fullscreenModal").style.display = "none";
  }
  
  
  
   function calculateTotal(){
	   let qty=$('#qty').val();
	   
	   document.getElementById('total-Bill').innerHTML="Total: ₹"+(parseInt(qty)*product.Price);
   }

