<?php
// Include or require the file where the database connection is established
include 'server.php'; // Update with the correct path

// Check if form data is submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Receive all input values from the form
    $entry_title = mysqli_real_escape_string($db, $_POST['entry_title']);
    $content = mysqli_real_escape_string($db, $_POST['content']);

    // Associate the entry with the user
  
    $username = isset($_SESSION['username']) ? $_SESSION['username'] : 'guest';

    // Check if the user exists
    $check_user_query = "SELECT id FROM users WHERE username = '$username'";
    $check_user_result = mysqli_query($db, $check_user_query);

    if ($check_user_row = mysqli_fetch_assoc($check_user_result)) {
        $user_id = $check_user_row['id'];

        // Check if the entry already exists for the user
        $check_entry_query = "SELECT * FROM entries WHERE user_id = $user_id AND entry_title = '$entry_title'";
        $check_entry_result = mysqli_query($db, $check_entry_query);

        if (!$check_entry_result) {
            // Handle query error
            echo "Error checking existing entry: " . mysqli_error($db);
        } else {
            if (mysqli_num_rows($check_entry_result) > 0) {
                // Update the existing entry
                $update_query = "UPDATE entries SET content = '$content', created_at = NOW() WHERE user_id = $user_id AND entry_title = '$entry_title'";
                $update_result = mysqli_query($db, $update_query);

                if (!$update_result) {
                    // Handle query error
                    echo "Error updating entry: " . mysqli_error($db);
                } else {
                    echo "Autosaved successfully";
                }
            } else {
                // Insert a new entry
                $insert_query = "INSERT INTO entries (user_id, entry_title, content, created_at) VALUES ($user_id, '$entry_title', '$content', NOW())";
                $insert_result = mysqli_query($db, $insert_query);

                if (!$insert_result) {
                    // Handle query error
                    echo "Error inserting new entry: " . mysqli_error($db);
                } else {
                    echo "Autosaved successfully";
                }
            }
        }
    } else {
        echo "User not found";
    }
}
?>
