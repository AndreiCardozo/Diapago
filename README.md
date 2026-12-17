# DiaPago

App Android para quem ganha por diária: marque os dias trabalhados no calendário e veja o total da semana, do mês e do ano. Tudo fica salvo só no celular.

**Baixar:** https://andreicardozo.github.io/Diapago/

## Estrutura
- `www/` — o app (HTML/CSS/JS)
- `android/` — projeto Android (Capacitor)
- `docs/` — site de download (GitHub Pages)

## Gerar o app
```
npm install
npx cap sync android
cd android
./gradlew assembleRelease   # APK
./gradlew bundleRelease     # AAB para a Play Store
```
A assinatura precisa de `android/diapago-chave.jks` e `android/keystore.properties` (criados por `criar-chave.ps1`), que não ficam no repositório.
