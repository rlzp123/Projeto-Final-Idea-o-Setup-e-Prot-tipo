# VistoriaImóvel Locação — MVP Aluno 31

Aplicativo híbrido mobile-first para registrar vistorias de imóveis por cômodo, documentando o estado de conservação com observações e fotografias capturadas pela câmera do dispositivo.

## Problema real

Na entrega e devolução das chaves, inquilinos e proprietários precisam registrar como estão paredes, portas, janelas e instalações. Sem um histórico organizado, pode ser difícil consultar o estado de cada ambiente. O VistoriaImóvel centraliza esses registros em uma conta.

## Objetivo do MVP

- Autenticação com e-mail e senha usando Supabase Auth.
- Criar, listar, editar e excluir registros de vistoria.
- Identificar o cômodo e seu estado de conservação.
- Adicionar observações e fotografias usando `@capacitor/camera`.
- Restringir os dados para que cada usuário acesse somente os próprios registros por meio de RLS.

## Tecnologias

- React + Vite
- Tailwind CSS (plugin oficial do Vite)
- Capacitor
- `@capacitor/camera`
- Supabase Auth + Database + Row Level Security
- `@supabase/supabase-js`
- Lucide React

## Jornada das três telas principais

1. **Login / Cadastro:** entrar ou criar uma conta com e-mail e senha.
2. **Relatório por Cômodo:** visualizar registros, filtrar ambientes, consultar, editar e excluir.
3. **Fotografar Cômodo:** selecionar cômodo, informar conservação e observações, abrir a câmera nativa e salvar o registro.

Fluxo: Login/Cadastro → Relatório por Cômodo → Novo/Editar registro → Fotografar Cômodo → Salvar → Relatório atualizado.

## Protótipo — telas principais

As imagens abaixo mostram as três telas do protótipo mobile do VistoriaImóvel: acesso ao relatório, registro fotográfico do cômodo e a terceira tela complementar do fluxo.

### Tela 01 — Login / acesso

![Tela 01 — Login](./01.png)

### Tela 02 — Relatório por cômodo

![Tela 02 — Relatório por cômodo](./02.png)

### Tela 03 — Fotografar cômodo

![Tela 03 — Fotografar cômodo](./03.png)

## Escopo do MVP

**Incluído:** autenticação, CRUD de registros, classificação do estado de conservação, observações, captura de foto e isolamento dos dados por usuário.

**Fora do MVP:** assinatura digital, geração de PDF, comparação automática entre vistorias de entrada e saída e compartilhamento público de relatórios.

> O campo `foto_base64` segue o modelo mínimo solicitado na atividade. Para uma versão de produção, é recomendado armazenar os arquivos no Supabase Storage e guardar na tabela somente o caminho da imagem.

## Configuração do Supabase

1. Crie um projeto no Supabase.
2. Abra o SQL Editor e execute o arquivo [supabase/schema.sql](supabase/schema.sql).
3. Em Authentication, mantenha habilitado o login por e-mail.
4. Copie a Project URL e a chave publishable/anon do projeto.
5. Crie um arquivo `.env` na raiz usando o modelo abaixo:

```env
VITE_SUPABASE_URL=https://SEU-PROJETO.supabase.co
VITE_SUPABASE_ANON_KEY=SUA_CHAVE_PUBLICA
```

Nunca coloque a `service_role key` no frontend ou no repositório.

## Executar localmente

Requisitos: Node.js 20 ou superior e npm.

```bash
npm install
npm run dev
```

Para validar a compilação:

```bash
npm run build
npm run preview
```

## Executar no Android com Capacitor

```bash
npm install
npm run build
npx cap add android
npx cap sync android
npx cap open android
```

Se a pasta `android` já existir, não execute novamente `npx cap add android`; use `npx cap sync android`.

## Estrutura principal

```text
src/
  components/   # Componentes visuais reutilizáveis
  lib/
    camera.js   # Integração com a câmera do dispositivo
    supabase.js # Cliente e configuração do Supabase
  App.jsx       # Fluxo de autenticação, relatório e formulário
  index.css     # Estilos responsivos
  main.jsx      # Inicialização React
supabase/
  schema.sql    # Tabela, índices e políticas RLS
```

## Repositório

Projeto desenvolvido para a atividade de ideação, setup e protótipo — Aluno 31. O nome técnico solicitado no card é `mvp-aluno31-vistoriaimovel`.
