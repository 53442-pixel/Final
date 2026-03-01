<?php
header("Content-Type: application/json");
error_reporting(E_ALL);
ini_set('display_errors', 1);

$host = "localhost";
$user = "root";
$pass = "root";
$db   = "shopdb";

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die(json_encode(["status"=>"db_error"]));
}


if(isset($_GET['delete'])){
    $id = intval($_GET['delete']);

    $conn->query("DELETE FROM products WHERE id=$id");

    echo json_encode(["status"=>"deleted"]);
    exit;
}


if(isset($_POST['update'])){
    $id = intval($_POST['id']);
    $name = $conn->real_escape_string($_POST['name']);
    $price = intval($_POST['price']);
    $stock = intval($_POST['stock']);
    $image = $conn->real_escape_string($_POST['image']);
    $detail = $conn->real_escape_string($_POST['detail']);

    $conn->query("UPDATE products 
                  SET name='$name',
                      price=$price,
                      stock=$stock,
                      image='$image',
                      detail='$detail'
                  WHERE id=$id");

    echo json_encode(["status"=>"updated"]);
    exit;
}


if(isset($_POST['add'])){
    $name = $conn->real_escape_string($_POST['name']);
    $price = intval($_POST['price']);
    $stock = intval($_POST['stock']);
    $image = $conn->real_escape_string($_POST['image']);
    $detail = $conn->real_escape_string($_POST['detail']);

    $conn->query("INSERT INTO products (name, price, stock, image, detail)
                  VALUES ('$name', $price, $stock, '$image', '$detail')");

    echo json_encode(["status"=>"added"]);
    exit;
}


$sql = "SELECT * FROM products ORDER BY id ASC";
$result = $conn->query($sql);

$products = [];

while ($row = $result->fetch_assoc()) {
    $products[] = $row;
}

echo json_encode($products, JSON_UNESCAPED_UNICODE);

$conn->close();
?>