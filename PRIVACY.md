# Privacy policy / Política de privacidade

**Palace Remote** is a remote desktop program. To let two computers find each other it connects to an
ID/relay server (rendezvous server). In the current builds this is the public RustDesk server
infrastructure (`rs-ny.rustdesk.com` and its relay servers); builds may instead point to a server run
by Palace Certificação Digital.

What is sent to that server:

- the device ID, public key and network address, so other devices can find this computer;
- connection requests, and — only when a direct connection is not possible — the encrypted session
  traffic relayed between the two computers. Sessions are end-to-end encrypted.

Nobody can view or control the computer without the ID and the password shown on its screen (or a
permanent password set by the person operating it). No other information is transferred to other
networked systems unless specifically requested by the user or the person installing or operating it.

The installer explains this before installing and can be declined; the program can be uninstalled
from Windows "Apps" settings at any time.

---

O **Palace Remote** é um programa de acesso remoto. Para que dois computadores se encontrem, ele se
conecta a um servidor de ID/retransmissão. Hoje esse servidor é a infraestrutura pública do RustDesk.
São enviados o ID do aparelho, sua chave pública e endereço de rede e, somente quando a conexão direta
não é possível, o tráfego criptografado da sessão. Ninguém acessa o computador sem o ID e a senha
exibidos na tela. Nenhuma outra informação é transferida sem pedido do usuário. O instalador explica
isso antes de instalar e pode ser recusado; o programa pode ser desinstalado a qualquer momento.
