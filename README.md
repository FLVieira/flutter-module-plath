# Módelo de detalhes do evento

Aplicação Flutter para visualização de eventos com consumo de dados via mock API.

## 📱 Funcionalidades

- Lista de eventos disponíveis
- Tela de detalhes de cada evento
- Estados de carregamento e erro
- Pull-to-refresh
- Interface moderna e responsiva

## 🛠️ Tecnologias

- **Flutter** - Framework de desenvolvimento
- **Provider** - Gerenciamento de estado
- **HTTP** - Simulação de chamadas REST
- **Mock API** - Dados simulados com delay e tratamento de erro

## 🚀 Como executar

1. **Clone o repositório**
```bash
git clone <seu-repositório>
cd event_details_app
```

2. **Instale as dependências**
```bash
flutter pub get
```

3. **Execute a aplicação**
```bash
flutter run
```

## 📦 Dependências

- `provider: ^6.1.1` - Gerenciamento de estado
- `http: ^1.1.0` - Requisições HTTP (para mock)

## 📁 Estrutura do Projeto

```
lib/
├── main.dart                    # Ponto de entrada da aplicação
├── models/
│   └── event_model.dart        # Model do evento
├── providers/
│   └── event_provider.dart     # Provider com lógica de negócio
├── services/
│   └── api_service.dart         # Mock da API REST
├── screens/
│   ├── home_screen.dart         # Tela principal com lista
│   └── event_details_screen.dart       # Tela de detalhes
└── widgets/
    └── event_card.dart         # Card customizado para eventos
```

## 🎯 Recursos Implementados

- ✅ Consumo de API mock com delay simulado
- ✅ Gerenciamento de estado com Provider
- ✅ Tratamento completo de loading e error
- ✅ Interface responsiva e moderna
- ✅ Navegação entre telas
- ✅ Pull-to-refresh na lista

## 📱 Telas

### Lista de Eventos
- Exibe todos os eventos disponíveis
- Cards com informações básicas
- Pull-to-refresh para recarregar
- Estados de loading, erro e lista vazia

### Detalhes do Evento
- Informações completas do evento
- Layout visual atrativo com gradientes
- Cores dinâmicas por tipo de evento
- Botão de inscrição (demonstrativo)

---

**Desenvolvido com Flutter** 💙