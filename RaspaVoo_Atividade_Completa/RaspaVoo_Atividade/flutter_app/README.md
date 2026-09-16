# RaspaVoo - Atividade Prática Python API + Flutter

Projeto Flutter da atividade de integração com a API Python/Flask da Aula 19.

## Estrutura

lib/
- main.dart
- pages/home_page.dart
- pages/detalhes_page.dart
- providers/voo_provider.dart
- services/voo_service.dart

## 1. Backend Python

Abra um terminal na pasta `backend`:

```powershell
pip install -r requirements.txt
python app.py
```

Deixe esse terminal aberto.

Teste no navegador:

`http://127.0.0.1:5001/api`

ou:

`http://127.0.0.1:5001/api/voos?aeroporto=SBGR&tipo=chegadas`

## 2. Flutter

Abra outro terminal na pasta `flutter_app`:

```powershell
flutter pub get
flutter run -d chrome
```

O aplicativo foi configurado para Flutter Web e usa:

`http://127.0.0.1:5001/api/voos`

## Importante

Os dois terminais precisam continuar abertos durante o teste:

Terminal 1:
`python app.py`

Terminal 2:
`flutter run -d chrome`

## Se o projeto Flutter ainda não tiver as pastas de plataforma

Na pasta `flutter_app`, execute uma vez:

```powershell
flutter create .
flutter pub get
```

Esse comando cria as pastas padrão do Flutter sem substituir a pasta `lib`.
