<?php

require_once 'BlockIPGenerator.php';

$generator = new BlockIPGenerator(__DIR__ . '/firewall');
$generator->update();

echo "Blacklist aggiornata.\n";

