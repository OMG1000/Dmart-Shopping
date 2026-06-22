
const firebaseConfig = {
	apiKey: "AIzaSyC0geJIobkMM5S6hAaWjX_9puzw8eezAnU",
	authDomain: "dmrt-60761.firebaseapp.com",
	projectId: "dmrt-60761",
	storageBucket: "dmrt-60761.firebasestorage.app",
	messagingSenderId: "359879455680",
	appId: "1:359879455680:web:fe4356fdfe153f2a0c8e25",
	measurementId: "G-XKCWR2RGS0"
};


// ✅ Initialize Firebase
firebase.initializeApp(firebaseConfig);
const auth = firebase.auth();






function SignUp() {
	let name = document.getElementById('floatingName').value.trim();
	let email = document.getElementById('floatingEmail').value.trim();
	let password = document.getElementById('floatingPassword').value;
	let confirmPassword = document.getElementById('floatingConfirmPassword').value;
	let error = document.getElementById('error');

	// Clear previous error
	error.innerText = '';

	// Check for empty fields
	if (!name || !email || !password || !confirmPassword) {
		error.innerText = "All fields are required.";
		return false;
	}

	// Email format validation (basic)
	const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
	if (!emailRegex.test(email)) {
		error.innerText = "Invalid email format.";
		return false;
	}

	// Password strength validation
	if (password.length < 8) {
		error.innerText = "Password must be at least 8 characters long.";
		return false;
	}

	// Confirm password match
	if (password !== confirmPassword) {
		error.innerText = "Passwords do not match.";
		return false;
	}

	// All validations passed
	error.innerText = "";

	//=================firebase SignUp Code
	auth.createUserWithEmailAndPassword(email, password)
  .then((userCredential) => {
    const user = userCredential.user;

    // 🔹 Update user's display name
    return user.updateProfile({
      displayName: name
    }).then(() => {
      // 🔹 Send email verification
      return user.sendEmailVerification();
    });
  })
  .then(() => {
    showMsg("✅ Sign Up Successful! Verification email sent.");
  })
  .catch((error) => {
    showMsg("❌ " + error.message);
  });
//===============================================


}


async function SignIn(){
	
	 const email = document.getElementById('email').value;
  const password = document.getElementById('password').value;

  // 🔍 Validation
  if (!email || !password) {
    alert("Email and password are required.");
    return;
  }

  if (!validateEmailFormat(email)) {
    alert("Invalid email format.");
    return;
  }

  if (password.length < 8) {
    alert("Password must be at least 8 characters.");
    return;
  }

  // 🔐 Firebase Sign In
  try {
    const userCredential = await auth.signInWithEmailAndPassword(email, password);
    const user = userCredential.user;


    
let form = new FormData();
form.append('DocId', user.uid);

$.ajax({
    url: "/Dmart/login",
    method: "POST",
    data: form,
    processData: false,  // Important for FormData
    contentType: false,  // Important for FormData
    success: function (data, textStatus, jqXHR) {
        // Get Authorization header from response
        let token = jqXHR.getResponseHeader("Authorization");

        if (token) {
            // Store token in sessionStorage
            sessionStorage.setItem("authToken", token);
            window.location.reload();
        }
        // Optionally reload page
        // window.location.reload();
    },
    error: function (xhr, status, error) {
        console.error("Error:", error);
    }
});

    
    
    
    
  } catch (error) {
    console.error("Login error:", error.message);
    alert("Login failed: " + error.message);
  }
	
}


async function ForgotPassword(){
	 const email = document.getElementById('email').value;
	  // 🔍 Validation
  if (!email ) {
    alert("Email  are required.");
    return;
  }

  if (!validateEmailFormat(email)) {
    alert("Invalid email format.");
    return;
  }
  
  
  try{
	  
	  await auth.sendPasswordResetEmail(email);
	  document.getElementById('success').innerHTML="Password reset link send successfull.";
	  
  }catch(e){
	  
  }
  
}



async function LogOut(){
	await auth.signOut();
	
	 let form = new FormData();

    $.ajax({
        url: "/Dmart/logOut",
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





function showMsg(msg){
	alert(msg);
}

function validateEmailFormat(email) {
  const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  return re.test(email);
}



