<p align="center"><img src="flutter/assets/logo.png" alt="Palace Remote" width="420"></p>

# Palace Remote

Acesso remoto da **Palace Certificação Digital**. Controle de tela, transferência de arquivos,
chat, impressão remota e acesso sem supervisão, com servidor próprio.

Baseado no [RustDesk](https://github.com/rustdesk/rustdesk) (AGPL-3.0). Veja [LICENCE](LICENCE)
e o README original em [README-RustDesk.md](README-RustDesk.md).

## Baixar

| Arquivo | Para quê |
|---|---|
| [PalaceRemote-x64.exe](https://github.com/IsaacBLozano/palace-remote/releases/download/latest/PalaceRemote-x64.exe) | Arquivo único. Abre direto (modo portátil) ou instala pelo botão **Instalar** dentro do app. |
| [PalaceRemote-x64.msi](https://github.com/IsaacBLozano/palace-remote/releases/download/latest/PalaceRemote-x64.msi) | Instalação em massa / silenciosa: `msiexec /i PalaceRemote-x64.msi /qn` |

Não há limite de máquinas: use o mesmo instalador em quantos computadores quiser.

## Servidor próprio (uma vez)

1. Crie uma VPS Linux (Ubuntu 22.04/24.04, 1 vCPU / 1 GB já basta) e libere no provedor
   **TCP 21114-21119** e **UDP 21116**.
2. Na VPS, como root:
   ```bash
   curl -fsSL https://raw.githubusercontent.com/IsaacBLozano/palace-remote/master/server/install-server.sh | sudo bash
   ```
3. O script imprime o IP e a chave. Cadastre em
   **GitHub > palace-remote > Settings > Secrets and variables > Actions**:
   - `PALACE_RENDEZVOUS_SERVER` = IP ou domínio da VPS
   - `PALACE_RS_PUB_KEY` = a chave impressa
4. Em **Actions > Palace Remote - Windows build > Run workflow**. Em ~50 min o novo
   `.exe`/`.msi` sai no release `latest`, já apontando para o seu servidor.

Sem os secrets, o app usa os servidores públicos do RustDesk (funciona, mas é compartilhado e mais lento).

## Como o build funciona

- `.github/workflows/palace-windows.yml` compila tudo no GitHub (Rust + Flutter + vcpkg).
- Nome e servidor: submódulo `libs/hbb_common` → fork `IsaacBLozano/palace-hbb-common`, branch `palace`.
- Marca: ícones em `res/`, `flutter/windows/runner/resources/app_icon.ico`, logos em `flutter/assets/`,
  cores em `MyTheme` (`flutter/lib/common.dart`).
- Atualização automática do RustDesk desativada (o app nunca se "atualiza" para o RustDesk).

## Code signing policy

Free code signing provided by [SignPath.io](https://about.signpath.io), certificate by [SignPath Foundation](https://signpath.org).

Veja [CODE_SIGNING_POLICY.md](CODE_SIGNING_POLICY.md) e a [política de privacidade](PRIVACY.md).

## Observação sobre assinatura

O executável não é assinado digitalmente, então o Windows SmartScreen pode mostrar
"Editor desconhecido" na primeira execução (**Mais informações > Executar assim mesmo**).
Para remover o aviso, assine com um certificado de assinatura de código (code signing).
