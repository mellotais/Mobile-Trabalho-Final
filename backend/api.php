<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

// Arquivo JSON como "banco de dados"
$dataFile = __DIR__ . '/books.json';

// Criar arquivo se não existir
if (!file_exists($dataFile)) {
    file_put_contents($dataFile, json_encode([]));
}

// Ler dados
function readData() {
    global $dataFile;
    $content = file_get_contents($dataFile);
    return json_decode($content, true) ?? [];
}

// Salvar dados
function saveData($data) {
    global $dataFile;
    file_put_contents($dataFile, json_encode($data, JSON_PRETTY_PRINT));
}

$method = $_SERVER['REQUEST_METHOD'];

try {
    switch ($method) {
        case 'GET':
            // Listar todos os livros
            $books = readData();
            echo json_encode(array_values($books));
            break;

        case 'POST':
            // Adicionar novo livro
            $input = json_decode(file_get_contents('php://input'), true);
            
            if (!isset($input['id']) || !isset($input['title'])) {
                http_response_code(400);
                echo json_encode(['error' => 'ID e título são obrigatórios']);
                exit();
            }

            $books = readData();
            $books[$input['id']] = $input;
            saveData($books);
            
            echo json_encode(['success' => true, 'message' => 'Livro salvo']);
            break;

        case 'PUT':
            // Atualizar status do livro
            $input = json_decode(file_get_contents('php://input'), true);
            
            if (!isset($input['id']) || !isset($input['status'])) {
                http_response_code(400);
                echo json_encode(['error' => 'ID e status são obrigatórios']);
                exit();
            }

            $books = readData();
            
            if (isset($books[$input['id']])) {
                $books[$input['id']]['status'] = $input['status'];
                saveData($books);
                echo json_encode(['success' => true, 'message' => 'Status atualizado']);
            } else {
                http_response_code(404);
                echo json_encode(['error' => 'Livro não encontrado']);
            }
            break;

        case 'DELETE':
            // Deletar livro
            if (!isset($_GET['id'])) {
                http_response_code(400);
                echo json_encode(['error' => 'ID é obrigatório']);
                exit();
            }

            $books = readData();
            $id = $_GET['id'];
            
            if (isset($books[$id])) {
                unset($books[$id]);
                saveData($books);
                echo json_encode(['success' => true, 'message' => 'Livro deletado']);
            } else {
                http_response_code(404);
                echo json_encode(['error' => 'Livro não encontrado']);
            }
            break;

        default:
            http_response_code(405);
            echo json_encode(['error' => 'Método não permitido']);
    }
} catch (Exception $e) {
    http_response_code(500);
    echo json_encode(['error' => $e->getMessage()]);
}
?>