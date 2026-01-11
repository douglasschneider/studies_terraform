# Estudos do Terraform
Cria três instâncias na Oracle Cloud Infrastructure (OCI), utilizando a imagem do Oracle Linux 10, sendo que uma delas terá um IP público para acesso a internet.

### Como utilizar
Copie o arquivo **terraform.tfvars.examples** para **terraform.tfvars**, para criar o arquivo com as variáveis necessárias. Caso a chave da API tenha senha, utilizar a variável ***api_private_key_password*** no arquivo tfvars.