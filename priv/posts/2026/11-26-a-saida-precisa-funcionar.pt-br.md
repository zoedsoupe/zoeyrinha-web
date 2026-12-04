%{
  title: "a saída precisa funcionar",
  description: "Ou, a saga que vivi implementando um PDS ATproto do 0 e migrando minha conta do BlueSky de verdade: portabilidade, identidade, operação e os limites do self-hosting.",
  tags: ~w(elixir atproto pesque open-social soberania-digital),
  series: "soberania-digital",
  series_index: 0,
  bsky_thread: "at://did:plc:4rt5dyqvarrbolr7qmfcbcsm/app.bsky.feed.post/3n3uebyrwxail",
}
---

Eu migrei a `zoedsoupe.zeetech.io` pra um [PDS](https://atproto.com/guides/the-at-stack) (Personal Data Server, o servidor que guarda sua conta e fornece seus dados aos aplicativos) que eu mesma implementei. O servidor é o [pesque](https://github.com/zeeetech/pesque), escrito totalmente em Elixir, rodando no meu homelab (vulgo, uma caixa debaixo da mesa do meu escritorio). Desde então, uso a conta diariamente pelo aplicativo oficial do Bluesky, sem precisar de um cliente especial nem de ritual pra fazer a rede me enxergar.

A parte mais gratificante do projeto foi justamente o que parece mais banal: abrir o aplicativo no celular e estar tudo lá. Minha identidade, meus registros e minhas mídias tinham mudado de casa, rodando no servidor debaixo da minha mesa, e o restante da atmosfera continuou conversando comigo como se nada tivesse acontecido.

Fazer essa promessa bonita de "você pode sair" funcionar de verdade com uma conta real me obrigou a encarar tudo o que normalmente fica escondido atrás do discurso de portabilidade.

## sair levando mais do que um arquivo

Quando uma plataforma oferece um botão pra baixar seus dados, ela costuma entregar um `ZIP` caprichado ou um `JSON` cuja única função prática é ocupar espaço num disco externo. Tudo o que você publicou pode até estar ali dentro, mas sem o contexto que fazia aquilo ser social: os endereços pelos quais outras pessoas te encontravam, as referências entre registros, os aplicativos que sabiam ler aquilo e os serviços que distribuíam suas atualizações.

Dan Abramov chama isso de dados mortos em [Open Social](https://overreacted.io/open-social/). É como mudar de apartamento recebendo apenas uma foto dos móveis: a foto documenta o que existia, mas você não consegue sentar no sofá.

No AT Protocol, a unidade que viaja com você é outra. Cada conta tem um repositório de registros públicos organizado como uma Merkle Search Tree (`MST`), uma estrutura aparentada da [árvore de Merkle](https://wikipedia.org/wiki/Merkle_tree). Pense nela como um fichário ordenado: ela representa as fichas que estão ali agora, e cada bloco recebe um `CID` (uma impressão digital calculada a partir do conteúdo; se um byte muda, o identificador muda junto). Quando você publica ou edita alguma coisa, o servidor gera um `commit`, uma fotografia assinada do fichário depois daquela mudança. Na hora de migrar, o repositório inteiro vai empacotado num arquivo `CAR` (a caixa de mudança que reúne esses blocos), enquanto fotos e vídeos viajam separados como `blobs` referenciados pelas fichas.

Isso explica por que "guardar `JSON`" passa longe do problema real. Duas implementações diferentes do protocolo precisam ordenar chaves, codificar valores, calcular profundidades, comprimir prefixos e gerar identificadores exatamente do mesmo jeito. Se uma delas divergir num detalhe, monta um fichário perfeitamente razoável pra si mesma que falha na assinatura esperada pelo resto da rede.

Implementar a `MST` me mostrou a distância entre entender o desenho do protocolo e fazer ele interoperar. A estrutura precisa ser canônica e determinística: a mesma coleção de registros tem que produzir a mesma árvore e os mesmos identificadores, não importa qual código faça a conta. Só assim terceiros conseguem verificar que um post realmente pertence àquele histórico assinado. Uma rede aberta começa num lugar bem pouco épico: concordar sobre bytes.

## a mudança tem uma ordem

O repositório é só metade da bagagem. Pra migrar uma conta, o pesque cria primeiro um cadastro desativado, importa o `CAR`, baixa todos os `blobs` e prepara as credenciais da identidade. Só depois disso faz sentido atualizar o documento DID pra apontar pro novo PDS.

Se o PDS é a casa e o handle é o nome na porta, o [DID](https://www.w3.org/TR/did-core/) é a identidade que continua sua depois da mudança. Ele é a referência estável usada nos endereços `at://`, enquanto o handle que as pessoas leem pode mudar. O documento DID funciona como um aviso público dizendo onde você mora agora e qual chave assina seus registros. No caso de `did:plc`, essa atualização passa pelo diretório PLC e exige operações assinadas com chaves de rotação.

Um dos bugs que mais me segurou estava exatamente nessa fronteira. Quando o pesque pedia ao PDS antigo pra assinar a operação PLC, eu enviava `{}` no corpo da requisição, e o endpoint esperava um corpo vazio. Um par de chaves, desses que a gente digita no piloto automático, bastou pra travar a mudança inteira. Minha nossa. Interoperar com código que você não controla significa descobrir, quebrando em produção, todas as suposições que a especificação deixou implícitas.

Mesmo depois de copiar tudo e atualizar o DID, a conta ainda não apareceu de volta na rede. A divisão de trabalho no protocolo ajuda a entender o porquê: o PDS guarda os registros, o relay distribui os avisos de que algo mudou, o AppView monta as visões da rede (perfis, feeds, buscas) e o cliente mostra tudo na tela.

Esses outros servidores precisam ficar sabendo da casa nova. O pesque emite eventos de identidade, conta e sincronização, ativa a conta nova, desativa a antiga e só então anuncia o estado final e pede ao relay que venha buscar as atualizações (o tal `crawl`).

A ordem importa. Se o PDS antigo anunciar a desativação tarde demais, um AppView pode ficar preso achando que a conta inteira foi desativada. Se o relay ainda não acompanha o servidor novo, ele simplesmente não descobre que aquele PDS existe. "Meus dados estão aqui" e "a rede sabe me encontrar aqui" são duas coisas bem diferentes.

Por isso, o alívio real só veio quando fechei o terminal, abri o cliente oficial do Bluesky e vi que servidores que eu não opero tinham aceitado a mudança. A porta de saída só existe de verdade quando o outro lado também a reconhece.

## quatro coisas que a gente chama de soberania

Depois de atravessar essa migração, ficou difícil ouvir "soberania digital" como se fosse um bloco só. Na prática, quatro camadas diferentes apareceram separadas, e cada uma tem seus próprios donos e falhas.

A primeira é custódia dos dados. No pesque, tudo mora num banco SQLite (um banco de dados que cabe num único arquivo) e num diretório de `blobs`. Eu consigo inspecionar, copiar e restaurar esse estado sem pedir permissão a nenhuma plataforma. É um ganho concreto, embora um backup que nunca foi testado valha mais como torcida do que como garantia.

A segunda é identidade. Meu DID continuou o mesmo quando troquei de PDS, o que impede a hospedagem de virar meu nome permanente. Ainda assim, `did:plc` depende do diretório PLC e da guarda das chaves de rotação. Quem escolhe `did:web` troca essa dependência pela responsabilidade de manter um domínio sempre sob controle. Toda identidade digital continua ancorada em alguém mantendo alguma coisa.

A terceira é nome e endereçamento: [DNS](https://developer.mozilla.org/pt-BR/docs/Learn/Getting_started_with_the_web/How_the_Web_works), handle, HTTPS e certificados. Um servidor pode estar saudável por dentro e invisível pra federação por fora. O pesque até reclama na inicialização se a URL pública estiver sem HTTPS ou com um endereço IP no lugar de um nome resolvível. Ter um domínio próprio vem junto com a obrigação chata de renovar, configurar e vigiar esse domínio.

A quarta é descoberta e experiência. Um PDS não faz o papel de relay, AppView, busca, feed, notificações ou cliente. Meu aplicativo oficial continuar funcionando prova interoperabilidade, mas entre o meu repositório e a tela do celular ainda existem outros operadores, outras políticas e outros incentivos.

Quando a gente mistura tudo isso numa palavra só, acaba achando que resolver uma camada resolve o resto. Guardar meus próprios arquivos resolve a custódia; manter o DID resolve a hospedagem. Nenhuma das duas decide, sozinha, o que aparece no meu feed ou chega pra quem me segue.

## a parte invisível chama manutenção

No diretório de dados do pesque moram as chaves de assinatura por DID, a chave de rotação PLC, a chave OAuth, o segredo do servidor, o banco SQLite e os `blobs`. O backup usa `VACUUM INTO` pra tirar uma cópia consistente com o serviço rodando, a restauração tem modo de ensaio e existe um comando `doctor` pra checar configuração e conectividade.

Nada disso é perfeccionismo. É o mínimo pra que "rode seu próprio servidor" deixe de ser uma irresponsabilidade. TLS, DNS, atualização, espaço em disco, recuperação de desastre e proteção das chaves continuam existindo num protocolo aberto; só mudam de colo.

O pesque também não envia e-mail sozinho. Quem opera precisa encaminhar manualmente códigos de confirmação, recuperação e PLC. Essa escolha mantém o projeto enxuto, mas escancara o peso do self-hosting: a autonomia individual facilmente vira uma pilha de tarefas operacionais que antes estavam escondidas atrás de um botão.

E existe um limite que nem a melhor operação resolve: portabilidade não é privacidade. Os registros de um repositório ATProto são públicos por protocolo, e relays e AppViews replicam tudo. Apagar a conta remove os dados e as chaves do meu PDS, mas apagar a conta da minha casa não recolhe as fotocópias que já foram distribuídas pela rede.

Mesmo com tudo isso, continuo achando que valeu a pena. Não porque agora sou uma ilha soberana, expressão que descreve melhor um delírio de VPS do que uma vida digital, mas porque uma dependência deixou de ser obrigatória. Se amanhã eu quiser trocar de servidor ou de implementação, existe um caminho real pra isso, e eu já testei esse caminho com minha conta de verdade.

O problema é que uma liberdade que exige saber operar banco, chaves, DNS, TLS, backups e eventos de federação continua distribuída de forma muito desigual. A saída funcionou pra mim porque eu me divirto escrevendo o próprio servidor. O desafio seguinte é fazer essa saída funcionar sem exigir que todo mundo vire administradora de sistemas.

Na segunda parte desta série, em [soberania digital não é o fim dos centros](/posts/soberania-digital-nao-e-o-fim-dos-centros), saio do `yby` pra olhar pro Brasil: o que acontece quando o poder está no feed, por que federar de verdade depende de instituições que possamos contestar e como construir capacidade coletiva fora do terminal.

é isso o post 💜

## referências

- [pesque, código-fonte e documentação](https://github.com/zeeetech/pesque), incluindo o [manual de operação](https://github.com/zeeetech/pesque/blob/main/docs/operations.md).
- AT Protocol: [Repository](https://atproto.com/specs/repository), [Account Migration](https://atproto.com/guides/account-migration), [Accounts and deletions](https://atproto.com/guides/account-lifecycle), [The AT Stack](https://atproto.com/guides/the-at-stack) e [Protocol Overview](https://atproto.com/guides/overview).
- W3C: [Decentralized Identifiers (DIDs)](https://www.w3.org/TR/did-core/).
- MDN: [Como a Web funciona](https://developer.mozilla.org/pt-BR/docs/Learn/Getting_started_with_the_web/How_the_Web_works).
- Dan Abramov: [Open Social](https://overreacted.io/open-social/) e [Where It's at://](https://overreacted.io/where-its-at/).
- Textos anteriores deste blog sobre a mesma trajetória: [comentários que vivem na atmosfera](/posts/comments-from-the-atmosphere) e [o quintal está aberto](/posts/the-quintal-is-open).
