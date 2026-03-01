<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
header("Content-Type: application/json");

$conn = new mysqli("localhost","root","root","shopdb");

if ($conn->connect_error) {
    echo json_encode([
        "status" => "db_error",
        "message" => $conn->connect_error
    ]);
    exit;
}


if(isset($_POST['send'])){

    if(!isset($_POST['name'], $_POST['email'], $_POST['message'])){
        echo json_encode([
            "status"=>"error",
            "message"=>"Missing form data"
        ]);
        exit;
    }

    $name = $conn->real_escape_string($_POST['name']);
    $email = $conn->real_escape_string($_POST['email']);
    $message = $conn->real_escape_string($_POST['message']);

    $sql = "INSERT INTO contacts (name,email,message)
            VALUES ('$name','$email','$message')";

    if($conn->query($sql)){
        echo json_encode(["status"=>"success"]);
    } else {
        echo json_encode([
            "status"=>"sql_error",
            "message"=>$conn->error
        ]);
    }

    exit;
}



$result = $conn->query("SELECT * FROM contacts ORDER BY id DESC");

if(!$result){
    echo json_encode([
        "status"=>"sql_error",
        "message"=>$conn->error
    ]);
    exit;
}

$data = [];

while($row = $result->fetch_assoc()){
    $data[] = $row;
}

echo json_encode($data, JSON_UNESCAPED_UNICODE);

$conn->close();
?>