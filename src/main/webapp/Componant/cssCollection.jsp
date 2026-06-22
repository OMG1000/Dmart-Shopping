    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="./assets/css/header.css" rel="stylesheet"/>
   <!-- Custom styles for this template -->
    <link href="../assets/css/dashboard.css" rel="stylesheet">
    
  <style>
 
 
 .two-line-ellipsis {
  display: -webkit-box;
  -webkit-line-clamp: 1;       /* Limit to 2 lines */
  -webkit-box-orient: vertical;
  overflow: hidden;
  text-overflow: ellipsis;
}
 
 .product-img{
 
     height: 216px;
    object-fit: contain;
 }
  
  		.h-74{
  		    height: 74%;
  		}
  
        /* Custom style for horizontal scroll */
        .scrollable-row {
            display: flex;
            overflow-x: auto;
            padding: 10px 0;
            gap: 15px; /* Space between product cards */
        }

        .card {
            flex: 0 0 auto; /* Prevent cards from growing or shrinking */
            width: 18rem;
        }
        
         footer {
            background-color: #343a40;
            color: white;
            padding: 1rem 0;
        }
    
   
       /*
 Extra small devices (portrait phones, less than 576px)
 No media query for `xs` since this is the default in Bootstrap

Small devices (landscape phones, 576px and up)

*/
@media (min-width: 576px) { 

	.mobile-text{
	
	    display: block !important;
	
	}
	
	.desktop-show{
	
	display:none !important;
	}

	
	}

/*// Medium devices (tablets, 768px and up)*/
@media (min-width: 768px) { 

	.mobile-text{
	
	    display: block !important;
	
	}
	
	.desktop-show{
	
	display:none !important;
	}
	

}

/*// Large devices (desktops, 992px and up)*/
@media (min-width: 992px) { 

 .mobile-text{
	
	    display: none !important;
	
	}
	
	.desktop-show{
	
	display:block !important;
	}
	
}
   
    
    
    </style>