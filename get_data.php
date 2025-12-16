<?php
// get_data.php
require_once 'config.php';

try {
    // Получаем все категории с сортировкой
    $stmt = $pdo->query("SELECT * FROM categories ORDER BY sort_order");
    $categories = $stmt->fetchAll();
    
    $result = [];
    
    foreach ($categories as $category) {
        // Получаем элементы для каждой категории
        $stmt = $pdo->prepare("SELECT * FROM items WHERE category_id = ? ORDER BY sort_order");
        $stmt->execute([$category['id']]);
        $items = $stmt->fetchAll();
        
        // Формируем структуру как в оригинальном JavaScript
        $categoryData = [
            'category' => $category['category_name'],
            'expanded' => false,
            'items' => array_map(function($item) {
                return [
                    'title' => $item['title'],
                    'value' => $item['value'],
                    'description' => $item['description']
                ];
            }, $items)
        ];
        
        $result[] = $categoryData;
    }
    
    echo json_encode($result, JSON_UNESCAPED_UNICODE);
    
} catch(PDOException $e) {
    echo json_encode(['error' => 'Ошибка получения данных: ' . $e->getMessage()]);
}
?>