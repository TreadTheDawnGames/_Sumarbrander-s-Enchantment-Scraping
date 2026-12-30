# Forces a random curse to be added to the held item
$data modify storage escrape:data slot set value "$(slot)"
function escrape:enchant/add/_force_random_curse with storage escrape:data
say adding curse