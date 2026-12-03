%{
title: "Pesque: um PDS em elixir que caiu na rede ATproto",
event: "Elixir |> meetup.(SP, edição 28)",
location: "CCSL - IME, USP",
date: ~D[2026-11-28],
draft: false,
image: "/images/talks/elixir-meetup-2026.jpeg",
repo: "https://github.com/zoedsoupe/meetup-sp-2026-pesque",
slides: "https://github.com/zoedsoupe/meetup-sp-2026-pesque/blob/main/slides.md",
video: "https://youtu.be/GhmU-deRUeo?si=5Cavdz___aBIjgxG"
}
---

O Bluesky parece um app, mas por baixo é um protocolo federado. O ATproto define identidade, repositórios assinados, uma árvore de Merkle e um firehose. Nesta palestra, eu apresento o **pesque**: um PDS (Personal Data Server), o servidor que guarda a sua conta e os seus dados, escrito em Elixir e rodando num homelab com um arquivo SQLite, sem Postgres, sem S3 e sem cluster.

Da publicação pelo cliente oficial ao evento no firehose, a talk percorre repositórios assinados, commits, identidade e migração entre PDSs. No código, o recorte é **functional core, imperative shell**: um núcleo puro para o protocolo e OTP na borda, com um `RepoServer` por DID. Também mostro o que ficou de fora, como feeds, ranking, moderação, relay e AppView, e por que interoperar importa mais que "funciona na minha casa".
