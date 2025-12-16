<?php
// search.php
require_once 'config.php';

$searchText = isset($_GET['q']) ? trim($_GET['q']) : '';

if (empty($searchText)) {
    echo json_encode([]);
    exit;
}

try {
    $searchTerm = "%" . $searchText . "%";
    
    $sql = "SELECT c.category_name, i.title, i.value, i.description 
            FROM items i 
            JOIN categories c ON i.category_id = c.id 
            WHERE CONCAT(i.title, ' ', i.value, ' ', IFNULL(i.description, '')) LIKE ? 
            ORDER BY c.sort_order, i.sort_order";
    
    $stmt = $pdo->prepare($sql);
    $stmt->execute([$searchTerm]);
    $results = $stmt->fetchAll();
    
    echo json_encode($results, JSON_UNESCAPED_UNICODE);
    
} catch(PDOException $e) {
    echo json_encode(['error' => 'Ошибка поиска: ' . $e->getMessage()]);
}
?>