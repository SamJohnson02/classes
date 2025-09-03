$(document).ready(function () {
  $("#submit").click(function () {
      var selectedValue = $("#dropdown").val();
      console.log("Selected value: " + selectedValue);  // Debug log for selected value

      $.ajax({
          url: 'http://18.235.146.131:5000/api',  // EC2 public IP
          type: 'POST',
          contentType: 'application/json',  // Ensure the content type is JSON
          data: JSON.stringify({ choice: selectedValue }),  // Send the data as JSON
          success: function (response) {
              console.log("API Response:", response);  // Log response for debugging
              if (response.redirectUrl) {
                  window.location.href = response.redirectUrl; // Redirect based on API response
              } else {
                  console.log("Redirect URL not found in response.");
              }
          },
          error: function (error) {
              console.error("Error:", error);  // Enhanced error logging
              alert("Error: Unable to connect to Flask API. Check the console for more details.");
          }
      });
  });
});
