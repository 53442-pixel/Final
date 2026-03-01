<?php
header("Content-Type: application/json");
error_reporting(E_ALL);
ini_set('display_errors', 1);

$conn = new mysqli("localhost", "root", "root", "shopdb");

if ($conn->connect_error) {
    die(json_encode(["status"=>"db_error"]));
}

$orderId = isset($_GET['orderId']) ? intval($_GET['orderId']) : 0;

if($orderId <= 0){
    echo json_encode(["status"=>"notfound"]);
    exit;
}


$orderResult = $conn->query("SELECT * FROM orders WHERE orderId = $orderId");

if($orderResult->num_rows == 0){
    echo json_encode(["status"=>"notfound"]);
    exit;
}

$order = $orderResult->fetch_assoc();


$itemResult = $conn->query("
    SELECT oi.qty, oi.price, p.name 
    FROM order_items oi
    JOIN products p ON oi.product_id = p.id
    WHERE oi.order_id = $orderId
");

$items = [];

while($row = $itemResult->fetch_assoc()){
    $items[] = [
        "name"=>$row["name"],
        "qty"=>$row["qty"],
        "price"=>$row["price"]
    ];
}


$statusMap = [
    "pending" => "รอตรวจสอบ",
    "paid" => "ชำระเงินแล้ว",
    "shipped" => "จัดส่งแล้ว",
    "completed" => "สำเร็จ"
];

$order["statusText"] = isset($statusMap[$order["status"]])
    ? $statusMap[$order["status"]]
    : $order["status"];

$order["items"] = $items;

echo json_encode([
    "status"=>"found",
    "order"=>$order
]);

$conn->close();
?>