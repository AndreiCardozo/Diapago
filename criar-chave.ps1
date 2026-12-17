# Cria a chave de assinatura do DiaPago (rode uma vez só).
# GUARDE o arquivo diapago-chave.jks e a senha: sem eles você não atualiza o app na Play Store.
$ErrorActionPreference = 'Stop'
$dir = Join-Path $PSScriptRoot 'android'
$jks = Join-Path $dir 'diapago-chave.jks'
if (Test-Path $jks) { Write-Host 'A chave já existe. Nada foi feito.'; exit }
$sec = Read-Host 'Escolha uma senha para a chave (mínimo 6 caracteres)' -AsSecureString
$pw = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($sec))
if ($pw.Length -lt 6) { Write-Host 'Senha curta demais.'; exit 1 }
$nome = Read-Host 'Seu nome (aparece no certificado)'
keytool -genkeypair -v -keystore $jks -alias diapago -keyalg RSA -keysize 2048 -validity 10000 -storepass $pw -keypass $pw -dname "CN=$nome, O=DiaPago, C=BR"
@"
storeFile=diapago-chave.jks
storePassword=$pw
keyAlias=diapago
keyPassword=$pw
"@ | Set-Content -Encoding ascii (Join-Path $dir 'keystore.properties')
Write-Host ''
Write-Host 'Chave criada! Faça uma cópia de android\diapago-chave.jks e anote a senha em lugar seguro.'
