%{
  title: "soberania digital não é o fim dos centros",
  description: "Federar de verdade, escolher algoritmos, exigir portabilidade e construir capacidade coletiva no Brasil, sem transformar soberania em autarquia.",
  tags: ~w(open-social atproto activitypub soberania-digital brasil taina),
  series: "soberania-digital",
  series_index: 1,
  bsky_thread: "at://did:plc:4rt5dyqvarrbolr7qmfcbcsm/app.bsky.feed.post/3n3uebywmnjil",
}
---

No [post anterior](/posts/a-saida-precisa-funcionar), contei como migrei minha conta pro pesque e continuei usando o aplicativo oficial do Bluesky no dia a dia. Meu DID continuou o mesmo, meu repositório atravessou a mudança e a rede reconheceu o novo PDS.

Quando fecho o terminal e abro o feed, porém, outra pergunta continua intacta: quem decide o que eu vejo?

De nada adianta poder trocar o galpão onde meus dados dormem se a rua entre mim e outras pessoas continua pertencendo ao mesmo dono. Soberania digital também passa por distribuição, descoberta, recomendação, moderação e direito de contestar decisões. É aí que a conversa sai da hospedagem e entra na política.

## o algoritmo também é uma fronteira

O [vídeo do Átila Iamarino](https://www.youtube.com/watch?v=ZUm1UfhoJS4) sobre soberania digital coloca o dedo nessa ferida de um jeito bem concreto. Ele relata uma IA da Meta sugerindo o número 22 pra uma eleição no Brasil enquanto recusava alternativas, além de diferenças gritantes de distribuição pro mesmo conteúdo entre TikTok, Instagram e YouTube. São relatos dele, não uma auditoria independente que eu tenha reproduzido. Ainda assim, deixam claro um problema estrutural que independe de provar intenção maligna: nenhuma empresa privada deveria ter poder incontestável sobre o que circula no debate público.

Outro episódio que ele conta bate ainda mais perto do cotidiano. Ao sair do Twitter, Átila perdeu o acesso direto a cerca de 1,5 milhão de seguidores. Esse custo de saída explica por que plataformas continuam retendo gente mesmo quando pioram visivelmente: sua rede, seu trabalho e sua reputação viram caução pra você continuar ali dentro.

Portabilidade ataca uma metade desse cativeiro; escolha algorítmica ataca a outra. Uma navegação minimamente saudável exige poder seguir pessoas sem uma otimização invisível furando a fila o tempo todo. Feed cronológico (as publicações na ordem em que aconteceram, sem um ranking escolhendo prioridades), escolha real entre algoritmos, opção de desligar recomendações e explicações inteligíveis sobre moderação são condições básicas pra que publicar e ser lida não fiquem reféns de uma única empresa.

Em época de eleição, isso deixa de ser incômodo individual. Plataformas estrangeiras participam diretamente da formação do espaço público brasileiro, mas suas decisões sobre alcance, suspensão, publicidade e recomendação ficam trancadas como segredo comercial, sem prestar contas à sociedade que vive as consequências.

Publicar o código de um algoritmo de ranking também ajuda menos do que parece se a mesma empresa continua controlando os dados, o aplicativo, o grafo social e os incentivos de atenção. Liberdade de escolha só ganha lastro quando existem clientes diferentes, fornecedores alternativos e uma saída que não destrua anos de convivência.

## centros podem coordenar ou capturar

Quando esse debate aparece no Brasil, muita gente cai numa oposição preguiçosa entre centralização e descentralização, como se todo centro fosse opressão e toda ausência de centro fosse liberdade.

Eu não defendo uma rede social do governo só pra existir uma alternativa nacional, nem a troca de um senhor feudal estrangeiro por um órgão estatal com o mesmo poder opaco. Mudar a bandeira da infraestrutura não muda sozinho quem manda nela.

Ao mesmo tempo, também não acho que tudo precise ser descentralizado. O Banco Central importa, regras comuns importam e instituições com capacidade de financiar, auditar e cobrar obrigações fazem diferença. O que define soberania aqui é saber quem coordena cada centro, com qual mandato, sob quais regras e com quais caminhos pra contestar abusos.

Um centro pode existir pra manter regras comuns e responder publicamente por elas, ou pode existir pra transformar dependência em modelo de negócio. É essa diferença que torna o [Open Finance](https://aprendervalor.bcb.gov.br/estabilidadefinanceira/cliente-open-finance) tão interessante politicamente: ele não cabe no slogan "descentralize tudo", mas obriga instituições diferentes a interoperar sob coordenação pública. Quem usa o sistema não precisa torcer pela boa vontade de dois bancos pra levar seus dados de um lado pro outro.

No texto [O protocolo que falta](https://yaso.substack.com/p/o-protocolo-que-falta-open-finance), Yaso aproxima esse arranjo do Open Social e marca bem as diferenças técnicas: no Open Finance, as instituições continuam ancorando a identidade e medeiam o acesso aos dados; no AT Protocol, uma identidade persistente aponta pra repositórios assinados que podem mudar de hospedagem. São desenhos diferentes que apontam pra mesma lição prática: reduzir cativeiro costuma exigir protocolo, instituições e regulação trabalhando juntos.

O que vale trazer do Pix e do Open Finance pra conversa sobre redes sociais é a pergunta de fundo: quais capacidades precisam funcionar como infraestrutura comum pra que nenhum participante consiga nos revender o direito de sair?

## federado de verdade

Preferir algo federado de verdade significa olhar além da contagem de servidores num diagrama. Uma rede pode ter mil máquinas rodando em lugares diferentes e continuar politicamente concentrada se houver um único cliente usável, um diretório inevitável, um relay dominante ou um grupo fechado decidindo todas as regras.

Uma federação consistente precisa de operadores independentes, padrões abertos, clientes substituíveis, migração que funcione na prática e porta aberta pra novas instituições entrarem sem pedir bênção ao maior participante. Precisa também de maneiras claras de lidar com abuso, spam e moderação, sem virar terra sem lei nem entregar o botão de desligar a uma autoridade única.

O e-mail serve de referência e de alerta ao mesmo tempo: provedores diferentes trocam mensagens sem pertencer à mesma empresa, mas o protocolo aberto não impediu que poucos gigantes concentrassem quase toda a experiência cotidiana.

ActivityPub e AT Protocol recortam esse problema de jeitos distintos. O [ActivityPub](https://www.w3.org/TR/activitypub/) especifica tanto a federação entre servidores quanto a API entre cliente e servidor, organizada em torno de atores e caixas de entrada e saída. O [AT Protocol](https://atproto.com/guides/overview) separa identidade, repositórios pessoais, PDS, relays e AppViews (a camada que transforma registros em perfis, feeds e buscas), usando o documento DID pra indicar onde a conta mora. Essa diferença pesa bastante na migração e na circulação dos dados, embora nenhum dos dois protocolos entregue governança democrática pronta de fábrica.

No AT Protocol, o PLC continua sendo um centro sensível de governança pra `did:plc`. Relays agregam eventos, AppViews constroem as telas de leitura e clientes medeiam quase tudo o que uma pessoa comum enxerga como "a rede". Commits assinados permitem conferir a procedência dos dados sem confiar cegamente num cache, mas continuam sem impedir que um intermediário dominante deixe de distribuir, indexar ou mostrar aquele conteúdo.

Assumir que esses centros existem ajuda a tratá-los como infraestrutura que precisa ser governada. Isso pede diversidade de relays e AppViews, clientes que fujam do mesmo funil, diretórios de identidade responsáveis e caminhos reais de recuperação. Instituições públicas podem financiar ou operar partes dessa base, como serviços de backup, migração e identificadores, sem transformar o Estado no único destino social do país.

A comparação que o Átila faz com o SUS encaixa bem aqui: infraestrutura pública funciona como piso. Ela sustenta capacidades comuns e impede que quem não pode pagar fique sem opção, sem exigir que todo serviço da sociedade seja estatal.

## uma porta de saída obrigatória

Protocolo aberto sozinho raramente convence quem já domina o mercado. Plataformas com grande poder de mercado operando no Brasil, onde se organizam relações sociais, comerciais e políticas em escala, deveriam ser obrigadas a oferecer interoperabilidade e portabilidade efetivas.

A telefonia ajuda a separar duas coisas: portabilidade é trocar de operadora sem perder seu número; interoperabilidade é conseguir ligar pra quem usa outra operadora. Nas redes sociais, precisamos das duas.

Chamar essa obrigação de "efetiva" evita que ela vire teatro. Um export anual de JSON, uma API liberada só pra parceiros escolhidos ou uma migração que salva textos enquanto apaga identidade, mídias, permissões e conexões deixam a pessoa igualmente presa. A saída precisa estar disponível a qualquer momento, ser compreensível, segura e compatível com concorrentes, inclusive alternativas nacionais.

Na prática, o caminho mais sensato é exigir padrões abertos e interfaces razoáveis de quem concentra poder de mercado, em vez de forçar redes pequenas a negociar integrações sob medida com cada gigante. Compras públicas e financiamento de tecnologia também podem priorizar software livre, documentação, portabilidade e capacidade local de manutenção.

E a mesma regra precisa valer pras alternativas brasileiras. Uma plataforma nacional que prende identidade e audiência continua praticando cativeiro, só com CNPJ daqui. Soberania não pode servir de desculpa pra repetir em escala menor o que criticamos nas Big Techs.

## nem autarquia, nem apagamento mágico

Olhar só pras redes sociais também deixa metade do problema de fora. O [Digital Sovereignty Index](https://www.bricstechforum.org/dsi) compara capacidades em hardware, software, cognição e governança, justamente porque um protocolo aberto rodando inteiro sobre máquinas, redes e nuvens controladas de fora continua exposto nas camadas de baixo.

Um estudo do [CGEE](https://www.cgee.org.br/documents/37878/227235/CGEE_GA_01_Sumario_Executivo_Soberania_Digital_EN_DEFESO.pdf/de58520e-9b3e-8897-9449-c176c1692227?t=1789743912482&version=1.0) sobre soberania digital no Brasil bate numa tecla parecida: capacidade técnica, institucional e humana, coordenação de longo prazo e cooperação internacional. Soberania não é autarquia (a tentativa de produzir tudo dentro de casa e não depender de ninguém). O objetivo realista é entender, desenvolver, regular e sustentar as tecnologias de que dependemos pra que nenhuma decisão externa consiga travar arbitrariamente a vida do país.

A entrevista de James Görgen ao [DigiLabour](https://digilabour.com.br/pt/o-plano-governamental-brasileiro-de-soberania-digital-entrevista-com-james-gorgen) traz isso pro chão: mesmo uma infraestrutura pública como o Pix pode depender da camada física e de processamento de provedores estrangeiros. Quando a gente olha só pra regra visível do sistema, esquece o chão onde ela está apoiada.

E existem limites dentro do próprio Open Social. Repositórios ATProto são públicos por padrão e pensados pra circulação verificável, o que cria atrito direto com expectativas de apagamento e obrigações de proteção de dados. Consentimento sozinho resolve pouco depois que o dado já foi replicado por vários serviços. Reduzir coleta desnecessária, definir visibilidades honestas, responsabilizar quem redistribui e deixar claro o que a arquitetura consegue ou não garantir dá mais trabalho do que prometer controle absoluto sobre cada cópia, mas pelo menos é verdade.

## construir capacidade também é pedir ajuda

Implementar um PDS me deixou ainda mais convencida de que infraestrutura acontece nos dias comuns: restaurar backup, observar alguém tentando instalar, corrigir uma atualização que quebrou, explicar uma decisão e continuar por perto quando a novidade passa.

É daí que vem a ponte com o [Tainá](https://github.com/taina-labs/taina), meu projeto de nuvem privada comunitária. O Tainá não é uma rede social, não usa ATProto e ainda não federa; o escopo atual é uma caixa por comunidade pra guardar arquivos e fotos, espelhar o rolo da câmera e manter backups externos criptografados com recuperação equivalente. A `casa` é privada por padrão, a `praça` é compartilhada e quem opera a máquina não ganha acesso automático ao conteúdo privado das outras pessoas.

O projeto ainda está sendo construído e precisa ser testado justamente onde os diagramas costumam falhar. Por isso, aproveito este final pra pedir ajuda. Quero encontrar de duas a três comunidades dispostas a pilotar o Tainá e pessoas pra acompanhar instalações e recuperações feitas por quem não vive dentro de um terminal. Preciso testar restauração, atualização e rollback (voltar pra versão anterior quando uma atualização quebra), backup externo, Android, iOS e hardware como Raspberry Pi, além de ajuda com Elixir, Flutter, Nix, UX e documentação.

Não precisa saber programar pra contribuir. Descobrir onde alguém desiste, qual instrução assusta ou o que acontece quando a pessoa zeladora da comunidade viaja é conhecimento de infraestrutura tanto quanto escrever um módulo. O backend está em [taina-labs/taina](https://github.com/taina-labs/taina) e o aplicativo móvel em [taina-labs/tekoa](https://github.com/taina-labs/tekoa).

Não acredito numa arquitetura final que resolva poder digital de uma vez por todas. O que muda o jogo no dia a dia é juntar saída real, centros que possamos contestar e gente capaz de sustentar a própria infraestrutura quando algum fornecedor decide ir embora.

Antes de fechar, um valeu à distância pro Átila Iamarino e pro Yaso. Não conheço nenhum dos dois pessoalmente, mas o vídeo e os textos deles me deram vocabulário, provocações e boas referências pra organizar estas ideias. Obrigada por falarem e escreverem em público sobre problemas que atravessam código, instituições e vida cotidiana.

é isso o post 💜

## referências

- [a saída precisa funcionar](/posts/a-saida-precisa-funcionar), primeira parte desta série, com a migração para o pesque.
- Átila Iamarino: [vídeo sobre soberania digital, regulação e a ideia de um "Pix das redes sociais"](https://www.youtube.com/watch?v=ZUm1UfhoJS4).
- Yaso: [O protocolo que falta: Open Finance, Open Social, Open Health, open everything](https://yaso.substack.com/p/o-protocolo-que-falta-open-finance).
- Banco Central: [O que é Open Finance](https://aprendervalor.bcb.gov.br/estabilidadefinanceira/cliente-open-finance).
- Dan Abramov: [Open Social](https://overreacted.io/open-social/) e [Where It's at://](https://overreacted.io/where-its-at/).
- AT Protocol: [Protocol Overview](https://atproto.com/guides/overview), [The AT Stack](https://atproto.com/guides/the-at-stack), [Repository](https://atproto.com/specs/repository), [Sync](https://atproto.com/specs/sync) e [Accounts](https://atproto.com/specs/account).
- W3C: [ActivityPub Recommendation](https://www.w3.org/TR/activitypub/).
- CGEE: [Digital Sovereignty in Brazil: Assessment, Challenges and Pathways from the Perspective of Science, Technology and Innovation](https://www.cgee.org.br/documents/37878/227235/CGEE_GA_01_Sumario_Executivo_Soberania_Digital_EN_DEFESO.pdf/de58520e-9b3e-8897-9449-c176c1692227?t=1789743912482&version=1.0).
- BRICS Tech Forum, GEPSI UnB e GETIP USP: [Digital Sovereignty Index](https://www.bricstechforum.org/dsi).
- DigiLabour: [O plano governamental brasileiro de soberania digital, entrevista com James Görgen](https://digilabour.com.br/pt/o-plano-governamental-brasileiro-de-soberania-digital-entrevista-com-james-gorgen).
- Tainá: [repositório do backend](https://github.com/taina-labs/taina) e [aplicativo móvel Tekoa](https://github.com/taina-labs/tekoa).
