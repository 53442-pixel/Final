<?php
header("Content-Type: application/json");

$conn = new mysqli("localhost", "root", "root", "shopdb");

if ($conn->connect_error) {
    echo json_encode(["status"=>"db_error"]);
    exit;
}

$name = $_POST['name'] ?? '';
$address = $_POST['address'] ?? '';
$phone = $_POST['phone'] ?? '';
$total = intval($_POST['total'] ?? 0);
$items = json_decode($_POST['items'] ?? '[]', true);

if(!$name || !$address || !$phone || !$items){
    echo json_encode(["status"=>"error"]);
    exit;
}

$conn->begin_transaction();

try {

    // ✅ เช็คสต๊อก
    foreach($items as $item){
        $id = intval($item['id']);
        $qty = intval($item['qty']);

        $check = $conn->query("SELECT stock FROM products WHERE id=$id");
        $row = $check->fetch_assoc();

        if($row['stock'] < $qty){
            throw new Exception("stock_error");
        }
    }

    // ✅ อัปโหลดสลิป
    $slipPath = "";
    if(isset($_FILES['slip'])){
        $folder = "uploads/";
        if(!is_dir($folder)){
            mkdir($folder);
        }

        $fileName = time() . "_" . basename($_FILES["slip"]["name"]);
        $targetFile = $folder . $fileName;

        move_uploaded_file($_FILES["slip"]["tmp_name"], $targetFile);
        $slipPath = $targetFile;
    }

    // ✅ บันทึกออเดอร์
    $stmt = $conn->prepare("INSERT INTO orders (name,address,phone,total,status,slip)
                            VALUES (?,?,?,?,?,?)");
    $status = "pending";
    $stmt->bind_param("sssiss", $name,$address,$phone,$total,$status,$slipPath);
    $stmt->execute();

    $orderId = $stmt->insert_id;

    // ✅ บันทึกรายการสินค้า
    foreach($items as $item){
        $id = intval($item['id']);
        $qty = intval($item['qty']);
        $price = intval($item['price']);

        $conn->query("INSERT INTO order_items (order_id,product_id,qty,price)
                      VALUES ($orderId,$id,$qty,$price)");

        $conn->query("UPDATE products 
                      SET stock = stock - $qty 
                      WHERE id = $id");
    }

    $conn->commit();

    echo json_encode([
        "status"=>"success",
        "orderId"=>$orderId
    ]);

} catch (Exception $e){

    $conn->rollback();

    if($e->getMessage() == "stock_error"){
        echo json_encode(["status"=>"stock_error"]);
    } else {
        echo json_encode(["status"=>"error"]);
    }
}

$conn->close();
?>