# Entrega Já — protótipo nacional (v0.2)

Este projeto é um protótipo Flutter com identidade visual inicial e seleção manual de cidade e UF. A interface está preparada para pensar o produto em escala nacional.

## Incluído
- Nome e identidade inicial Entrega Já.
- Seleção de cidade digitada e UF (27 unidades federativas).
- Perfis de cliente, loja e entregador.
- Navegação básica por perfil.
- Catálogo demonstrativo para cliente.

## Limitações importantes
A seleção de cidade/UF é digitada manualmente nesta versão. Ainda não há consulta automática à lista oficial de municípios do IBGE, geolocalização, autenticação, banco de dados conectado, cadastro real de lojas/produtos, pedidos, distribuição de entregas, pagamentos, notificações ou rastreamento. As telas de loja e entregador são apenas estruturas visuais. Não usar para operação comercial ou receber pagamentos.

## Executar
1. Instale Flutter SDK: https://docs.flutter.dev/get-started/install
2. Instale Android Studio: https://developer.android.com/studio
3. Extraia o ZIP e abra um terminal na pasta.
4. Execute:
   ```bash
   flutter create .
   flutter pub get
   flutter run
   ```

## Gerar pacote Android
Para gerar um AAB de teste:
```bash
flutter build appbundle
```
Saída esperada: `build/app/outputs/bundle/release/app-release.aab`.

## Próximas entregas de desenvolvimento
1. Municípios via API oficial do IBGE e busca de endereço/CEP.
2. Firebase Authentication e perfis com papéis.
3. Firestore com regras de segurança por usuário/loja/entregador.
4. Fluxo de pedido, aceite, retirada e entrega.
5. Geolocalização e mapas.
6. Pagamentos com provedor apropriado para marketplace e repasses.
7. Painel administrativo web, suporte, moderação e prevenção a fraude.
8. Política de privacidade, termos, exclusão de conta, testes e publicação na Play Store.

A cobertura nacional significa que o app poderá ser configurado para qualquer município; não significa que haverá lojas e entregadores ativos em todos eles no lançamento.
