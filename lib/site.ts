export const site = {
  name: "Muriell Bernardo Engenharia e Sustentabilidade",
  shortName: "Muriell Bernardo",
  url: "https://muriellbernardo.com.br",
  title: "Engenharia SanitÃ¡ria e Ambiental em Garopaba, FlorianÃ³polis e todo o Brasil",
  description:
    "Consultoria tÃ©cnica especializada em saneamento, recursos hÃ­dricos, auditoria, due diligence, viabilidade sanitÃ¡ria e conformidade ambiental. Base em Garopaba e FlorianÃ³polis, atuaÃ§Ã£o nacional.",
  rt: {
    nome: "Muriell Bernardo",
    cargo: "Engenheira Sanitarista e Ambiental",
    crea: "CREA-SC 222578-3",
    formacao: "Universidade Federal de Santa Catarina (UFSC)",
  },
  contato: {
    whatsapp: "5548991774510",
    whatsappLabel: "(48) 99177-4510",
    linkedin: "https://www.linkedin.com/in/muriellbernardo/",
    googleBusiness: "https://maps.app.goo.gl/ZogadbPbqYHVACDL8?g_st=ic",
    endereco: "Garopaba, Santa Catarina, Brasil",
  },
  atuacao: [
    "Garopaba e regiÃ£o",
    "FlorianÃ³polis e Grande FlorianÃ³polis",
    "Litoral de Santa Catarina",
    "Demais regiÃµes de SC",
    "Todo o Brasil (viagens tÃ©cnicas)",
    "Atendimento remoto nacional",
  ],
  app: {
    nome: "Saneamento360",
    url: "https://saneamento360app-ruddy.vercel.app",
  },
  credenciais: {
    reviews: "5,09",
  },
};

export const whatsappLink = (message?: string) => {
  const base = `https://wa.me/${site.contato.whatsapp}`;
  return message ? `${base}?text=${encodeURIComponent(message)}` : base;
};
