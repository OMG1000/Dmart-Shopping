
ReadOrder("Pending")

function SearchProductByStatus(value) {

	ReadOrder(value);

}



function ReadOrder(status) {

	let form = new FormData();

	form.append('Type', 'ReadordersAdmin');
	form.append('Status', status);


	$.ajax({
		url: "/Dmart/Order",
		method: "POST",
		data: form,
		processData: false,  // Important for FormData
		contentType: false,  // Important for FormData
		success: function(response) {
			console.log(response);
			displaydata(response.Data)
		},
		error: function(xhr, status, error) {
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
            <td>${item.ProductTitle}</td>
            <td>${item.Description}</td>
            <td>${Bill(item.Name, item.Mobile, item.Address)}</td>
            <td>${item.Qty}</td>
            <td>${item.Amout}</td>
            <td>
               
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
		data: form,
		processData: false,  // Important for FormData
		contentType: false,  // Important for FormData
		success: function(response) {
			window.location.reload();
		},
		error: function(xhr, status, error) {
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



function Print() {





	$.ajax({
		url: "/Dmart/Order",
		method: "GET",
		processData: false,  // Important for FormData
		contentType: false,  // Important for FormData
		success: function(response) {

			printDiv("printdata");


		},
		error: function(xhr, status, error) {
			console.error("Error:", error);
		}
	});

}

function printDiv(divId) {
    // Get the HTML of the div
    var divContents = document.getElementById(divId).innerHTML;

    // Open a new blank window
    var printWindow = window.open('', '', 'height=600,width=800');

    // Write HTML with custom CSS
    printWindow.document.write(`
        <html>
        <head>
            <title>Print</title>
            <style>
                table {
                    width: 100%;
                    border-collapse: collapse;
                }
                th, td {
                    border: 1px solid black;
                    padding: 8px;
                    text-align: left;
                }
                th {
                    font-weight: bold;
                    background-color: #f2f2f2;
                }
            </style>
        </head>
        <body>
            ${divContents}
        </body>
        </html>
    `);

    // Close the document stream
    printWindow.document.close();

    // Print after load
    printWindow.onload = function () {
        printWindow.print();
        printWindow.close();
    };
}
