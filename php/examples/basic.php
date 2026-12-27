<?php

// Example: credentials come from HITECHCLOUD_LICENSING_KEY / HITECHCLOUD_LICENSING_SECRET.
// Run from the repository root after `composer install`: php php/examples/basic.php

declare(strict_types=1);

require __DIR__ . '/../../vendor/autoload.php';

use HiTechCloud\Licensing\LicensingClient;
use HiTechCloud\Licensing\Exception\ApiError;

$client = new LicensingClient();

try {
    $result = $client->products->listProducts();
    echo json_encode($result, JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES), PHP_EOL;
} catch (ApiError $error) {
    fwrite(STDERR, sprintf("HTTP %d %s: %s\n", $error->status, $error->errorCode ?? '', $error->getMessage()));
    exit(1);
}
