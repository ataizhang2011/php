<?php

$password = '1234';

$hash = password_hash($password, PASSWORD_DEFAULT);

echo 'hash -> '.$hash;
echo '<br>';

echo password_verify($password, $hash);