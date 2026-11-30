import Link from "next/link";
import { whatsappLink, site } from "@/lib/site";

const areas = [
  { titulo: "Saneamento e Infraestrutura", descricao: "DiagnÃ³stico, avaliaÃ§Ã£o tÃ©cnica e projetos de sistemas de Ã¡gua, esgoto, drenagem e resÃ­duos.", href: "/servicos/saneamento-infraestrutura" },
  { titulo: "Auditoria e Due Diligence", descricao: "Auditoria de concessÃµes, due diligence de ativos, verificaÃ§Ã£o de indicadores e metas.", href: "/servicos/auditoria-due-diligence" },
  { titulo: "AutodepuraÃ§Ã£o e Recursos HÃ­dricos", descricao: "Estudos de capacidade de assimilaÃ§Ã£o, modelagem de qualidade da Ã¡gua e avaliaÃ§Ã£o de lanÃ§amento.", href: "/servicos/autodepuracao" },
  { titulo: "Viabilidade SanitÃ¡ria", descricao: "AvaliaÃ§Ã£o prÃ©via de soluÃ§Ãµes de Ã¡gua e esgoto para loteamentos, condomÃ­nios e empreendimentos.", href: "/servicos/viabilidade-sanitaria" },
  { titulo: "Obras e GestÃ£o Ambiental", descricao: "Acompanhamento tÃ©cnico e ambiental de obras, fiscalizaÃ§Ã£o e supervisÃ£o ambiental.", href: "/servicos/obras-fiscalizacao" },
  { titulo: "Licenciamento e Conformidade", descricao: "Licenciamento, regularizaÃ§Ã£o, atendimento a condicionantes e gestÃ£o de resÃ­duos.", href: "/servicos/conformidade-ambiental" },
  { titulo: "Planejamento Municipal", descricao: "PMSB, PMGIRS, EVTE para concessÃµes e assessoria tÃ©cnica a municÃ­pios.", href: "/servicos/planejamento-municipal" },
  { titulo: "RegularizaÃ§Ã£o Rural e ESG", descricao: "CAR, APP, Reserva Legal, PSA, PRAD e consultoria em sustentabilidade.", href: "/servicos/rural-esg" },
];

export default function Home() {
  return (
    <>
      <section className="max-w-content mx-auto px-6 pt-20 pb-24">
        <p className="text-xs uppercase tracking-[0.2em] text-accent font-semibold mb-6">
          Engenharia SanitÃ¡ria e Ambiental Â· Garopaba Â· FlorianÃ³polis Â· Brasil
        </p>
        <h1 className="font-display text-4xl md:text-6xl leading-[1.05] text-primary max-w-4xl">
          DecisÃµes tÃ©cnicas sustentadas por evidÃªncias.
        </h1>
        <p className="mt-8 text-lg text-graphite/70 max-w-2xl">
          Consultoria tÃ©cnica em saneamento, infraestrutura, recursos hÃ­dricos, auditoria,
          due diligence e conformidade ambiental. Equipe multidisciplinar com base em Garopaba
          e FlorianÃ³polis, atuaÃ§Ã£o em todo o Brasil.
        </p>
        <div className="mt-10 flex flex-wrap gap-3">
          <a href={whatsappLink("OlÃ¡! Gostaria de conversar sobre os serviÃ§os de engenharia sanitÃ¡ria e ambiental.")} target="_blank" rel="noopener noreferrer" className="rounded-full bg-primary text-white px-7 py-3.5 text-sm font-medium hover:bg-primary-light transition">
            Solicitar proposta
          </a>
          <Link href="/servicos" className="rounded-full border border-primary/20 text-primary px-7 py-3.5 text-sm font-medium hover:bg-primary/5 transition">
            Conhecer os serviÃ§os
          </Link>
        </div>
        <p className="mt-8 text-xs text-graphite/50">â˜… {site.credenciais.reviews} no Google Â· CREA-SC 222578-3 Â· Atendimento nacional</p>
      </section>

      <section className="max-w-content mx-auto px-6 pb-24">
        <div className="flex items-end justify-between mb-10">
          <h2 className="font-display text-3xl md:text-4xl text-primary">Ãreas de atuaÃ§Ã£o</h2>
          <Link href="/servicos" className="hidden md:inline text-sm text-primary hover:underline">Ver todos os serviÃ§os â†’</Link>
        </div>
        <div className="grid gap-4 md:grid-cols-2 lg:grid-cols-4">
          {areas.map((area) => (
            <Link key={area.titulo} href={area.href} className="group rounded-2xl border border-black/5 bg-white p-6 hover:border-primary/20 transition">
              <h3 className="font-display text-base text-primary leading-tight">{area.titulo}</h3>
              <p className="mt-3 text-xs text-graphite/70 leading-relaxed">{area.descricao}</p>
              <span className="mt-4 inline-block text-[10px] uppercase tracking-widest text-accent font-semibold">Saiba mais</span>
            </Link>
          ))}
        </div>
      </section>

      <section className="bg-primary text-white py-24">
        <div className="max-w-content mx-auto px-6 grid md:grid-cols-2 gap-12 items-center">
          <div>
            <p className="text-xs uppercase tracking-[0.2em] text-accent-light font-semibold mb-4">Saneamento360</p>
            <h2 className="font-display text-3xl md:text-4xl leading-tight">Plataforma digital para anÃ¡lise tÃ©cnica em saneamento.</h2>
            <p className="mt-6 text-white/70 max-w-md">
              29 modelos exploratÃ³rios organizados em 7 Ã¡reas: rios, hidrologia, qualidade,
              esgoto, lagos, redes e campo. EquaÃ§Ãµes, unidades e referÃªncias Ã  vista.
            </p>
            <div className="mt-8 flex flex-wrap gap-3">
              <a href={site.app.url} target="_blank" rel="noopener noreferrer" className="rounded-full bg-white text-primary px-7 py-3.5 text-sm font-medium hover:bg-sand transition">
                Acessar o Saneamento360
              </a>
              <Link href="/saneamento360" className="rounded-full border border-white/30 text-white px-7 py-3.5 text-sm font-medium hover:bg-white/10 transition">
                Saber mais
              </Link>
            </div>
          </div>
          <div className="aspect-[4/3] rounded-2xl bg-primary-light/40 border border-white/10 flex items-center justify-center">
            <span className="text-white/40 text-sm">Screenshot do app (a adicionar)</span>
          </div>
        </div>
      </section>

      <section className="max-w-content mx-auto px-6 py-24 grid md:grid-cols-3 gap-8">
        <div>
          <p className="text-xs uppercase tracking-widest text-accent font-semibold">ResponsÃ¡vel tÃ©cnica</p>
          <h2 className="font-display text-2xl text-primary mt-3">Muriell Bernardo</h2>
          <p className="text-sm text-graphite/60 mt-1">Engenheira Sanitarista e Ambiental Â· CREA-SC 222578-3</p>
        </div>
        <div className="md:col-span-2">
          <p className="text-graphite/70 leading-relaxed">
            Graduada pela Universidade Federal de Santa Catarina (UFSC), com atuaÃ§Ã£o em saneamento,
            infraestrutura, auditoria tÃ©cnica, due diligence, fiscalizaÃ§Ã£o e conformidade ambiental.
            ExperiÃªncia em auditoria de concessÃ£o, avaliaÃ§Ã£o de ativos, estudos de autodepuraÃ§Ã£o,
            acompanhamento de obras e gestÃ£o ambiental.
          </p>
          <Link href="/empresa" className="mt-6 inline-block text-sm text-primary hover:underline">Conhecer a empresa â†’</Link>
        </div>
      </section>

      <section className="max-w-content mx-auto px-6 pb-24">
        <div className="rounded-3xl bg-white border border-black/5 p-10 md:p-16 text-center">
          <h2 className="font-display text-3xl md:text-4xl text-primary max-w-2xl mx-auto">Precisa de uma avaliaÃ§Ã£o tÃ©cnica para o seu empreendimento?</h2>
          <p className="mt-4 text-graphite/70 max-w-xl mx-auto">
            AnÃ¡lises tÃ©cnicas para loteamentos, condomÃ­nios, sistemas de tratamento, obras
            de saneamento e processos de licenciamento.
          </p>
          <div className="mt-8 flex flex-wrap justify-center gap-3">
            <a href={whatsappLink("OlÃ¡! Gostaria de solicitar uma avaliaÃ§Ã£o tÃ©cnica para um empreendimento.")} target="_blank" rel="noopener noreferrer" className="rounded-full bg-primary text-white px-7 py-3.5 text-sm font-medium hover:bg-primary-light transition">
              Conversar pelo WhatsApp
            </a>
            <Link href="/contato" className="rounded-full border border-primary/20 text-primary px-7 py-3.5 text-sm font-medium hover:bg-primary/5 transition">
              Outros canais de contato
            </Link>
          </div>
        </div>
      </section>
    </>
  );
}
