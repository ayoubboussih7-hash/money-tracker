<?php

$amount = 750;
$type = "expense";


if($type === 'expense' && $amount > 500){
    echo 'High expense';
}elseif($type === 'expense' && $amount < 500){
    echo 'Normal expense.';
}else {
    echo 'Income transaction';
}