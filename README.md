<h1 align="center">
 <img width="400" src="https://github.com/user-attachments/assets/87e1d3ab-e046-48de-bf6b-3c54d198f4d4" />
</h1>

<p align="center">
Coleção de widgets e automações para Rainmeter, com foco em monitoramento de dispositivos, servidores, rede e hardware.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Status-Em%20Expansão-brightgreen">
  <img src="https://img.shields.io/badge/Versão-1.7-blue">
  <img src="https://img.shields.io/badge/Linguagem-Python-blue">
  <img src="https://img.shields.io/badge/Integração-Rainmeter-lightgrey">
  <img src="https://img.shields.io/badge/Language-PT--BR%20%7C%20EN-orange">
</p>

---

## 📌 Sobre

O **Side Meters Suite** é uma aplicação criada para centralizar a configuração e automação de widgets do Rainmeter.

A aplicação permite configurar dispositivos, monitorar servidores e rede, atualizar skins e integrar o **LibreHardwareMonitor** para exibição das temperaturas de CPU e GPU.

---

## 🧩 Módulos atuais

A interface é organizada nas abas **Status de Dispositivos**, **Status do Servidor** e **Rainmeter** (com as subabas **Network** e **System**).

* **SideMeterDevices** - Gerenciamento de dispositivos monitorados;
* **CRT Terminal** - Monitoramento de servidores através de API;
* **Link Speed** - Monitoramento da velocidade do link;
* **System CPU/RAM** - Monitoramento de CPU e memória;
* **LibreHardwareMonitor** - Instalação, ativação e monitoramento de temperaturas de CPU e GPU;
* **Redefinir Tudo** - Recria as skins no modelo da versão atual, mantendo os dispositivos cadastrados.

---

## 🌐 Idiomas

O Side Meters Suite detecta automaticamente o idioma do Windows:

* **Português (Brasil)** - quando o Windows está em PT-BR;
* **Inglês** - para qualquer outro idioma.

A tradução vale para a interface, as mensagens, os diálogos e o programa **SideMeterDevices**.

---

## ⚙️ Principais funcionalidades

### SideMeterDevices

* Cadastro, edição e remoção de dispositivos
* Suporte a IP, Hostname e DDNS
* Lista em ordem alfabética, ignorando maiúsculas e acentos, na interface e na skin
* As alterações são gravadas ao clicar em **Atualizar**
* Geração automática do `devices.ini`
* Verificação em segundo plano a cada 5 segundos (ping, ou porta quando informada como `host:porta`)
* Sem resposta ao ping, tenta resolver o nome por DNS e, se o **Tailscale** estiver instalado, usa o `tailscale ping`
* Encerra o monitor anterior antes de gerar o novo, para aplicar a lista atualizada
* Indicação **ONLINE** / **OFFLINE** no Rainmeter

### CRT Terminal

* Configuração de servidor através de API HTTP (`http://servidor:porta/api/monitor`)
* Teste de conexão
* Validação dos campos esperados
* Aviso antes de gravar quando o servidor não responde ou faltam campos
* Recupera o endereço já configurado ao abrir o programa
* Atualização dos dados utilizados pelo Rainmeter a cada 2 segundos
* Exibe CPU, temperatura, memória, swap, disco, IP, download e upload

Campos esperados na resposta da API, no formato `CAMPO=valor`:

```text
CPU_USAGE  CPU_TEMP  RAM_PERCENT  SWAP_PERCENT  DISK_PERCENT
DISK_USED  DISK_TOTAL  LAN_IP  DOWNLOAD  UPLOAD
```

### Link Speed

* Identificação automática da interface de rede
* Prioridade para Ethernet
* Fallback para Wi-Fi
* Filtragem de interfaces virtuais, VPN e Hyper-V
* Monitoramento de velocidade, download e upload

### System

* CPU e RAM
* Memória disponível
* Temperaturas de CPU e GPU, em processadores e placas Intel, AMD e outras reconhecidas pelo LibreHardwareMonitor
* Identificação do processador e GPU
* Identifica skins no modelo anterior, permitindo aplicar a atualização

### LibreHardwareMonitor

* Instalação automática através do WinGet
* Instalação das dependências necessárias
* Configuração do Web Server na porta `8085`
* Inicialização automática no logon com privilégios administrativos
* Reinício do programa quando está aberto sem o servidor
* Verificação automática do status do servidor
* Aplicação da skin `System` depois que o servidor é ativado
* Sem o WinGet, abre a página de downloads para instalação manual

### Redefinir Tudo

* Fecha o Rainmeter e os scripts em execução
* Recria as skins System, Network (com Link Speed) e Status de Dispositivos
* Mantém os dispositivos cadastrados
* Gera cópia `.bak`, com data e hora, das skins System e Network e dos scripts do Link Speed
* Reabre o Rainmeter, mesmo em caso de falha

---

## 🌡️ LibreHardwareMonitor

O LibreHardwareMonitor faz parte do fluxo de configuração do módulo **System**.

Caso não esteja instalado, o Side Meters Suite permite realizar a instalação diretamente pela interface.

Após a instalação, o programa pode configurar e iniciar o LibreHardwareMonitor com o Web Server disponível em:

```text
http://localhost:8085/data.json
```

A skin System utiliza o primeiro destes sensores que encontrar:

| Componente | Sensores |
|---|---|
| CPU | `CPU Package`, `Core (Tctl/Tdie)`, `Core (Tctl)`, `Core (Tdie)` |
| GPU | `GPU Core`, `GPU Hot Spot`, `GPU VR SoC` |

Caso o LibreHardwareMonitor já esteja aberto, mas o Web Server esteja desativado, clique em **Ativar** para reiniciá-lo com o servidor ligado. Se o servidor não responder, habilite-o manualmente em:

```text
Options > Remote Web Server > Run
```

---

## 🚀 Como utilizar

1. Instale o **Rainmeter** e carregue as skins **Network** e **System** do tema `illustro`.
2. Mantenha o `SideMeterDevices.exe` na pasta de onde o Side Meters Suite é executado.
3. Execute o **Side Meters Suite** e selecione o módulo desejado.
4. Configure os parâmetros.
5. Clique em **Adicionar** / **Add**, **Atualizar** / **Update** ou **Testar Conexão** / **Test Connection**, conforme o módulo.
6. O programa gera ou atualiza os arquivos necessários e ativa a skin correspondente.

Para o monitoramento de temperatura:

```text
Rainmeter
   └── System
       └── LibreHardwareMonitor
           ├── Instalar
           ├── Ativar
           └── Status (atualizado automaticamente)
```

### Executando a partir do código-fonte

Requer Windows e Python 3 com Tkinter. Para gerar o executável usado pela interface:

```bash
pip install pyinstaller
pyinstaller --onefile SideMeterDevices.py
```

Copie o `dist/SideMeterDevices.exe` para a pasta do projeto e, a partir dela, execute:

```bash
python SideMetersSuiteUI.py
```

---

## 📂 Estrutura

A pasta `Skins` é lida do `SkinPath` no `Rainmeter.ini`; o caminho abaixo é o padrão. A pasta `Scripts` e o `network_status.txt` ficam sempre em `Documents/Rainmeter`.

```text
Documents/
└── Rainmeter/
    ├── network_status.txt
    ├── Scripts/
    │   ├── devices.ini
    │   ├── check_network.ps1
    │   ├── check_network.bat
    │   ├── start_hidden.vbs
    │   └── network.lua
    │
    └── Skins/
        ├── illustro/
        │   ├── NetworkDevices/
        │   │   └── SideMeterDevices.ini
        │   │
        │   ├── Network/
        │   │   ├── Network.ini
        │   │   ├── LinkSpeed.ps1
        │   │   ├── RunLinkSpeed.vbs
        │   │   └── linkspeed.txt
        │   │
        │   └── System/
        │       └── System.ini
        │
        └── ServerMonitor/
            ├── ServerMonitor.ini
            ├── Scripts/
            │   ├── start_api.bat
            │   ├── run_hidden.vbs
            │   └── update_api.ps1
            └── @Resources/
                └── api.txt
```

---

## 🛠 Tecnologias

* Python
* Tkinter
* Rainmeter
* PowerShell
* VBScript
* Lua
* WinGet
* LibreHardwareMonitor
* PawnIO
* HTTP API
* Tailscale (opcional)
* WebParser

---

## 📸 Preview

<p align="center">
  <img width="300" src="https://github.com/user-attachments/assets/7a463a2c-68ad-4772-9e84-c19a04d90dee" />
  <img width="300" src="https://github.com/user-attachments/assets/3f7d841e-ad60-4180-b1c8-f861f7bb9b60" />
  <br>
  <img width="300" src="https://github.com/user-attachments/assets/1b6fc158-895e-4a2d-9d1d-b1d27209d19e" />
  <img width="300" src="https://github.com/user-attachments/assets/e14134ad-d11d-4988-900f-ddc2906459eb" />
</p>

---

<p align="center">
<b>Side Meters Suite</b> centraliza a configuração e automação dos seus widgets Rainmeter em uma única aplicação. 🤖
</p>
