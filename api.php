<?php
header('Content-Type: application/json');
require_once 'db.php';

if (isset($_GET['get_prompts'])) {
    $stmt = $pdo->query("SELECT text FROM prompts");
    echo json_encode($stmt->fetchAll());
    exit;
}

if (isset($_GET['query'])) {
    $query = $_GET['query'];

    // 1. Search for articles
    $stmt = $pdo->prepare("SELECT * FROM articles WHERE MATCH(content, title) AGAINST(? IN NATURAL LANGUAGE MODE) OR title LIKE ? LIMIT 1");
    $stmt->execute([$query, "%$query%"]);
    $article = $stmt->fetch();

    // 2. Search for products
    $stmt = $pdo->prepare("SELECT * FROM products WHERE MATCH(name, description) AGAINST(? IN NATURAL LANGUAGE MODE) OR name LIKE ? OR description LIKE ? LIMIT 5");
    $stmt->execute([$query, "%$query%", "%$query%"]);
    $products = $stmt->fetchAll();

    if ($article) {
        $response = [
            'type' => 'text',
            'content' => $article['content']
        ];

        // If there are also products, we might want to mention them or handle in next turn
        // For simplicity, if we have an article, we send it.
    } elseif (!empty($products)) {
        $response = [
            'type' => 'products',
            'message' => 'Вот что я нашел по вашему запросу:',
            'products' => $products
        ];
    } else {
        // Generic fallback
        $response = [
            'type' => 'text',
            'content' => 'К сожалению, я не смог найти точного ответа на ваш вопрос. Попробуйте спросить о габе, улунах или чае для вечера.'
        ];
    }

    echo json_encode($response);
    exit;
}

echo json_encode(['error' => 'Invalid request']);
?>
