%{
  title: "a saída precisa funcionar",
  description: "Implementei um PDS de AT Protocol do zero em Elixir e migrei minha conta real do Bluesky pro meu homelab: como a portabilidade funciona nos bytes, na identidade e na rede — e onde o self-hosting para.",
  tags: ~w(elixir atproto pesque open-social soberania-digital),
  series: "soberania-digital",
  series_index: 0,
  bsky_thread: "at://did:plc:4rt5dyqvarrbolr7qmfcbcsm/app.bsky.feed.post/3n3uebyrwxail",
}
---

Uns dias atrás eu migrei a `zoedsoupe.zeetech.io` dos servidores oficiais do Bluesky pro [pesque](https://github.com/zeeetech/pesque), um PDS (*Personal Data Server*) de AT Protocol que eu mesma escrevi do zero em Elixir e botei pra rodar no meu homelab — vulgo, uma caixa debaixo da mesa do escritório, um nó só, SQLite no disco, nenhum Kubernetes ferido.

A cena mais radical de todo o projeto foi assustadoramente sem graça. Eu terminei a migração, peguei o celular, abri o aplicativo oficial do Bluesky e publiquei um post. Apareceu na timeline de todo mundo normalmente. Depois abri o [quintal](/posts/the-quintal-is-open), publiquei uma prosa, e ela caiu no *mesmo* servidor, no *mesmo* repositório, debaixo da *mesma* mesa. Sem cliente especial, sem gambiarras pra rede me enxergar, sem perder histórico nem quem me segue.

Quando uma coisa que devia ser difícil fica chata assim, geralmente é sinal de que alguém teve de resolver problemas bem espinhosos por baixo. E, sendo honesta, tentar fazer o discurso bonito de "você é dona dos seus dados" funcionar de verdade com uma conta real me obrigou a encarar tudo o que normalmente fica escondido atrás da palavra *portabilidade* — inclusive o ponto exato em que rodar o próprio servidor deixa de resolver o problema.

## por que baixar um ZIP não é sair

Quase toda rede social grande hoje tem algum botão com cara de virtude cívica: "baixe seus dados". Você clica, espera dois dias e recebe um `ZIP` cheio de arquivos `JSON` e pastas de fotos com nomes criptografados. Tá tudo lá, tecnicamente seu — e praticamente inútil.

Dan Abramov coloca o dedo nessa ferida em [Open Social](https://overreacted.io/open-social/): antes das redes sociais, se você tinha um blog num domínio seu e enjoava da hospedagem, copiava os arquivos pra outro servidor, trocava um registro de DNS e nenhum link quebrava. Hospedagem era commodity, não cativeiro. As redes fechadas quebraram esse contrato porque juntaram tudo no mesmo banco de dados proprietário: sua identidade, o que você escreveu, quem te lê, a busca e o feed. Quando uma empresa dessas te entrega um `JSON`, ela te dá o que o Dan chama de *dados mortos* — um galho arrancado da árvore. É tipo receber uma foto bem tirada da sua sala depois que demoliram o prédio: prova que o sofá existiu, mas boa sorte tentando sentar nele.

Pra saída ser viva, o que viaja com você precisa continuar legível, verificável e endereçável pelo resto da rede. No AT Protocol, a conta não é um despejo de `JSON` solto; ela é um repositório organizado como uma **Merkle Search Tree (`MST`)**, prima da [árvore de Merkle](https://wikipedia.org/wiki/Merkle_tree).

O mecanismo parece intimidador pelo nome, mas a ideia central é bem elegante. Cada coisa que você faz vira um registro com endereço próprio — por exemplo, um post do Bluesky mora na coleção `app.bsky.feed.post` sob uma chave `rkey`, e uma prosa do Quintal mora em `place.quintal.*`. Pra decidir onde cada chave fica na árvore, o protocolo tira o `SHA-256` da chave e conta quantos pares de bits zero aparecem no começo: isso define a profundidade do nó. Dentro de cada nó, as chaves ficam ordenadas e com prefixos comuns comprimidos, serializadas em `DRISL-CBOR` (antes chamado de `DAG-CBOR`), um formato binário canônico. Cada bloco recebe um `CID`, que é uma impressão digital calculada a partir dos próprios bytes — se mudar um único bit em qualquer folha, o `CID` daquele nó muda, o do pai muda e o da raiz muda junto.

Toda vez que você publica ou edita alguma coisa, o PDS recalcula só o caminho alterado da árvore e gera um `commit`: um envelope pequeno contendo seu identificador, o `CID` da nova raiz da `MST`, uma revisão monotônica (`rev`) e uma assinatura criptográfica (`secp256k1`) feita com a chave privada da conta. A assinatura prova origem e integridade daquele histórico — não prova que o post diz a verdade `:P`, mas garante que nenhum intermediário adulterou o que você publicou. Na hora de mudar de casa, a árvore inteira vai empacotada num arquivo `CAR`, e imagens ou vídeos viajam separados como `blobs` referenciados por hash dentro dos registros.

É aqui que você sente a distância entre ler a especificação e escrever o código. Como a árvore precisa ser determinística, duas implementações completamente independentes têm que concordar **no byte exato**: mesma ordenação, mesma compressão de prefixo, mesma codificação CBOR, mesmo cálculo de profundidade. Se o meu código em Elixir divergir por um byte da implementação de referência, o `pesque` monta uma árvore impecável pra si mesmo — e o resto da rede recusa o `commit` na porta. Os testes de `MST` e `CID` do `pesque` comparam o resultado direto com implementações de referência por causa disso. Uma rede aberta começa num lugar bem pouco romântico: concordar sobre bytes.

E quando os bytes batem, a mágica de desacoplar dado e aplicativo aparece na prática. Quando eu posto pelo app oficial do Bluesky, ele chama `com.atproto.repo.applyWrites` no `pesque`, porque uma thread com regras de resposta (`threadgate` e `postgate`) precisa entrar atomicamente num único `commit`. Quando eu publico pelo Quintal, ele chama `com.atproto.repo.createRecord` direto, gravando outro vocabulário (*Lexicon*) no mesmo repositório. Dois aplicativos diferentes, dois modelos de interface, um único lugar canônico pros meus dados. Se um aplicativo fechar amanhã, os registros continuam ali, inteiros e verificáveis.

## mudar de endereço sem sumir do mapa

Ter uma mala criptograficamente impecável ainda não te deixa mudar de casa se ninguém souber seu novo endereço. A segunda peça do quebra-cabeça é separar *quem você é* de *onde seus arquivos moram*, exatamente o tema de [Where It's at://](https://overreacted.io/where-its-at/).

Muita gente confunde handle com identidade. `@zoedsoupe.zeetech.io` é só o nome legível na campainha — eu posso trocar de handle amanhã sem perder a conta. A âncora persistente é o [DID](https://www.w3.org/TR/did-core/) (`did:plc:...`), que aparece dentro dos endereços `at://did/coleção/rkey`. O handle aponta pro DID (via DNS ou HTTP) e o documento DID aponta de volta pro handle: essa confirmação nos dois sentidos impede que alguém simplesmente escreva o meu domínio no perfil dela e finja ser eu. E é dentro desse mesmo documento DID que ficam duas informações decisivas: qual chave pública assina seus commits e em qual endereço de PDS seu repositório está hospedado agora.

No AT Protocol existem dois jeitos principais de sustentar esse documento. Com `did:web`, o documento vive direto no seu domínio — simples e sem diretório extra, mas se você perder o domínio, perde a identidade junto. Com `did:plc`, que é o padrão usado no Bluesky e na migração automatizada do `pesque`, o histórico do documento fica num diretório PLC e só aceita mudanças assinadas por uma chave de rotação. Isso te deixa trocar de domínio e de servidor sem quebrar nenhum link, mas introduz um ponto de coordenação real (a gente vai voltar a falar desses centros na segunda parte da série).

Na prática, migrar uma conta ativa tem uma coreografia bem rígida — se você trocar dois passos de lugar, pode ficar com a conta partida ao meio:

1. O `pesque` cria a conta nova ainda **desativada** — ela existe no disco, mas ainda não responde pela identidade.
2. Importa o `CAR` completo do PDS antigo e baixa todos os `blobs` referenciados nos registros.
3. Assina um novo `commit` com uma `rev` mais recente do que a anterior, garantindo continuidade do histórico.
4. Gera a chave de assinatura e a chave de rotação recomendadas pro novo endereço.
5. Pede ao PDS antigo pra assinar a operação PLC que transfere o ponteiro pro `pesque` e envia essa operação pro diretório PLC.
6. Só então ativa a conta no `pesque` e desativa no PDS antigo.

Foi no passo 5 que um dos bugs mais bobos — e mais instrutivos — me travou por horas. Na hora de pedir pro PDS antigo assinar a operação PLC, meu código mandava `{}` no corpo da requisição HTTP. Aquele endpoint esperava um corpo literalmente vazio. Um par de chaves digitado no piloto automático bastou pra derrubar a migração inteira. Minha nossa. A especificação te diz o formato do contrato; a implementação de referência esconde as manias que você só descobre quebrando em produção.

E mesmo depois que o diretório PLC já apontava pro meu homelab, eu ainda não tinha "voltado" pra rede. Porque o AT Protocol divide o trabalho em quatro papéis distintos: o **PDS** guarda e assina seus registros; o **relay** escuta milhares de PDSs e agrega tudo num fluxo contínuo (*firehose*); a **AppView** consome esse fluxo pra indexar perfis, buscas, notificações e timelines; e o **cliente** é o app no seu celular consultando essa projeção.

Trocar o PDS sem avisar o resto da cadeia é como mudar de casa sem avisar os Correios. No final da migração, o `pesque` precisa emitir eventos `#identity`, `#account` e `#sync` no firehose — e a ordem importa: o PDS novo tem que anunciar *por último*, depois de tudo pronto e ativado, além de mandar um `requestCrawl` pro relay voltar a se conectar e puxar os eventos daqui. Só quando o relay lê esse novo fluxo e a AppView atualiza o índice é que você existe de novo na tela dos outros.

## por dentro do pesque — e a conta de morar sozinha

Pro pessoal que chega aqui por causa de Elixir, vale abrir o capô do `pesque` rapidinho, porque a arquitetura dele explica tanto o que deu certo quanto o limite honesto do projeto.

Eu montei o `pesque` com um recorte bem claro de *functional core, imperative shell*. O núcleo do protocolo — `Pesque.Mst`, `Pesque.Commit`, `CBOR`, `CID` e `Car` — é 100% código puro: entram valores, saem valores, sem nenhuma ideia de que Phoenix, Bandit, HTTP ou SQLite existem. Isso faz com que testar compatibilidade byte a byte com a especificação seja rápido e previsível.

Na borda, OTP entra onde faz sentido, sem teatro de sistema distribuído. Em vez de um processo global enfileirando o servidor inteiro, cada DID ativo tem seu próprio `RepoServer` (um `GenServer`), encontrado via `Registry` e mantido por um `DynamicSupervisor`. Resultado: contas diferentes concorrem livremente, enquanto as escritas dentro da *mesma* conta entram em fila, mantendo a `rev` monotônica e validando condições como `swapCommit` sem corrida. Quando chega uma escrita, o `RepoServer` valida tudo antes de tocar no disco, calcula a nova `MST` e a assinatura, e abre uma única transação no SQLite com `mode: :immediate` pra gravar blocos, registros, o novo `head` e o frame binário do evento do firehose juntos. O broadcast pros assinantes do WebSocket só acontece *depois* que a transação fechou no disco — e o firehose aplica contrapressão real: cada consumidor tem fila limitada em quantidade de mensagens e em bytes, e quem ficar lento demais leva `ConsumerTooSlow` e cai antes de derrubar o nó.

Tudo isso roda numa única VM do BEAM, um arquivo SQLite e um diretório de `blobs`, com backup vivo via `VACUUM INTO`, modo de ensaio na restauração e um comando `doctor` pra checar saúde e conectividade. No meu homelab, o pico observado ficou em torno de 500 MB de RAM — pico observado no meu uso, não benchmark formal, que fique claro.

Pois bem: essa é a parte bonita. Agora vamos pra conta que chega no dia seguinte.

O `pesque` é pequeno de propósito. Ele não implementa relay, AppView, ranking, labeler de moderação, painel web de administração, proxy TLS embutido nem envio de e-mail. Se precisa de código de confirmação ou token de operação PLC, quem opera lê no log ou no terminal e encaminha na mão. Essa escolha mantém o código enxuto e honesto, mas escancara uma verdade incômoda sobre self-hosting: DNS, certificado TLS, espaço em disco, proteção das chaves de rotação, atualização que quebra no domingo e teste real de restauração de backup não desaparecem num protocolo aberto. Eles só saem do colo da empresa e caem no seu.

E existe um segundo limite que nenhuma operação impecável resolve: **portabilidade não é privacidade**. Repositórios no AT Protocol são públicos por desenho; o sentido do firehose é justamente permitir que relays, AppViews e arquivadores repliquem tudo em tempo real. Se eu apagar um post — ou apagar minha conta inteira no `pesque` — eu apago os arquivos e chaves da minha caixa e emito um pedido de remoção. Isso não funciona como um aspirador mágico recolhendo cada fotocópia que já circulou pela rede.

## o que a migração resolveu — e o que ficou intacto

Mesmo com essa lista de ressalvas, valeu cada minuto. Não porque eu virei uma ilha soberana — essa expressão descreve melhor um delírio de VPS do que uma vida digital real —, mas porque uma dependência deixou de ser obrigatória. Eu sei, porque testei com minha conta de verdade, que posso sair de um provedor levando minha identidade e meu histórico sem pedir licença.

Só que o experimento também me deixou sem nenhuma ilusão sobre o alcance disso. Construir e rodar o `pesque` resolveu duas camadas bem específicas: **custódia** (onde meus bytes dormem) e **hospedagem** (qual servidor responde pelo meu DID). Ele não encostou na camada que decide o que aparece na minha tela, quem modera a praça pública, qual algoritmo alcança milhões de pessoas numa eleição ou como fazer esse direito de saída valer pra quem não escreve servidor em Elixir no fim de semana.

Uma liberdade que exige saber operar SQLite, TLS, chaves de rotação e contrapressão de WebSocket não é liberdade pública — é um hobby técnico com boa assessoria de imprensa.

Na segunda parte desta série, em [soberania digital não é o fim dos centros](/posts/soberania-digital-nao-e-o-fim-dos-centros), eu fecho o terminal e abro o feed pra olhar pro Brasil de 2026: o que acontece quando o poder está concentrado na distribuição e no custo de troca, por que a resposta não é nem "sem centro nenhum" nem uma rede estatal opaca, e como construir capacidade coletiva fora da linha de comando.

## referências

- [pesque, código-fonte e documentação](https://github.com/zeeetech/pesque), incluindo o [manual de operação](https://github.com/zeeetech/pesque/blob/main/docs/operations.md).
- Dan Abramov: [Open Social](https://overreacted.io/open-social/) e [Where It's at://](https://overreacted.io/where-its-at/).
- AT Protocol: [Protocol Overview](https://atproto.com/guides/overview), [The AT Stack](https://atproto.com/guides/the-at-stack), [Repository](https://atproto.com/specs/repository), [Sync](https://atproto.com/specs/sync), [Account Migration](https://atproto.com/guides/account-migration) e [Accounts and deletions](https://atproto.com/guides/account-lifecycle).
- W3C: [Decentralized Identifiers (DIDs)](https://www.w3.org/TR/did-core/).
- Posts anteriores deste blog na mesma linha: [comentários que vivem na atmosfera](/posts/comments-from-the-atmosphere) e [o quintal tá aberto](/posts/the-quintal-is-open).
