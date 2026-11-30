# setup.ps1 — Cria a estrutura do site Muriell Bernardo
Write-Host "Criando pastas..." -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path "components" | Out-Null
New-Item -ItemType Directory -Force -Path "lib" | Out-Null

Write-Host "Criando lib/site.ts..." -ForegroundColor Cyan
$siteTs = @'
export const site = {
  name: "Muriell Bernardo Engenharia e Sustentabilidade",
  shortName: "Muriell Bernardo",
  url: "https://muriellbernardo.com.br",
  title: "Engenharia Sanitária e Ambiental em Garopaba, Florianópolis e todo o Brasil",
  description:
    "Consultoria técnica especializada em saneamento, recursos hídricos, auditoria, due diligence, viabilidade sanitária e conformidade ambiental. Base em Garopaba e Florianópolis, atuação nacional.",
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
    "Garopaba e região",
    "Florianópolis e Grande Florianópolis",
    "Litoral de Santa Catarina",
    "Demais regiões de SC",
    "Todo o Brasil (viagens técnicas)",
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
'@
Set-Content -Path "lib\site.ts" -Value $siteTs -Encoding UTF8

Write-Host "Criando components/Header.tsx..." -ForegroundColor Cyan
$headerTsx = @'
import Link from "next/link";
import { whatsappLink } from "@/lib/site";

const nav = [
  { href: "/empresa", label: "Empresa" },
  { href: "/servicos", label: "Serviços" },
  { href: "/portfolio", label: "Portfólio" },
  { href: "/saneamento360", label: "Saneamento360" },
  { href: "/conteudo", label: "Conteúdo" },
  { href: "/contato", label: "Contato" },
];

export function Header() {
  return (
    <header className="border-b border-black/5 bg-cream/80 backdrop-blur sticky top-0 z-40">
      <div className="max-w-content mx-auto px-6 h-20 flex items-center justify-between">
        <Link href="/" className="flex items-center gap-3">
          <span className="flex flex-col leading-tight">
            <span className="text-sm font-semibold text-primary">Muriell Bernardo</span>
            <span className="text-[11px] uppercase tracking-widest text-graphite/60">
              Engenharia e Sustentabilidade
            </span>
          </span>
        </Link>

        <nav className="hidden lg:flex items-center gap-8">
          {nav.map((item) => (
            <Link
              key={item.href}
              href={item.href}
              className="text-sm text-graphite/80 hover:text-primary transition"
            >
              {item.label}
            </Link>
          ))}
        </nav>

        <a
          href={whatsappLink(
            "Olá! Acessei o site da Muriell Bernardo Engenharia e Sustentabilidade e gostaria de conversar sobre um projeto."
          )}
          target="_blank"
          rel="noopener noreferrer"
          className="rounded-full bg-primary text-white text-sm font-medium px-5 py-2.5 hover:bg-primary-light transition"
        >
          Solicitar proposta
        </a>
      </div>
    </header>
  );
}
'@
Set-Content -Path "components\Header.tsx" -Value $headerTsx -Encoding UTF8

Write-Host "Criando components/Footer.tsx..." -ForegroundColor Cyan
$footerTsx = @'
import Link from "next/link";
import { site } from "@/lib/site";

export function Footer() {
  return (
    <footer className="border-t border-black/5 mt-24 bg-white">
      <div className="max-w-content mx-auto px-6 py-16 grid gap-10 md:grid-cols-4">
        <div className="md:col-span-2">
          <p className="font-display text-2xl text-primary">{site.name}</p>
          <p className="mt-4 text-sm text-graphite/70 max-w-sm">
            Consultoria especializada em engenharia sanitária e ambiental.
            Decisões técnicas sustentadas por evidências.
          </p>
          <p className="mt-6 text-xs text-graphite/50">
            {site.rt.nome} — {site.rt.cargo}
            <br />
            {site.rt.crea}
          </p>
        </div>

        <div>
          <p className="text-sm font-semibold text-primary mb-4">Navegação</p>
          <ul className="space-y-2 text-sm text-graphite/70">
            <li><Link href="/empresa" className="hover:text-primary">Empresa</Link></li>
            <li><Link href="/servicos" className="hover:text-primary">Serviços</Link></li>
            <li><Link href="/portfolio" className="hover:text-primary">Portfólio</Link></li>
            <li><Link href="/saneamento360" className="hover:text-primary">Saneamento360</Link></li>
          </ul>
        </div>

        <div>
          <p className="text-sm font-semibold text-primary mb-4">Contato</p>
          <ul className="space-y-2 text-sm text-graphite/70">
            <li>
              <a href={`https://wa.me/${site.contato.whatsapp}`} className="hover:text-primary">
                WhatsApp {site.contato.whatsappLabel}
              </a>
            </li>
            <li>
              <a href={site.contato.linkedin} target="_blank" rel="noopener noreferrer" className="hover:text-primary">
                LinkedIn
              </a>
            </li>
            <li>
              <a href={site.contato.googleBusiness} target="_blank" rel="noopener noreferrer" className="hover:text-primary">
                Google
              </a>
            </li>
          </ul>
        </div>
      </div>

      <div className="border-t border-black/5 py-6">
        <div className="max-w-content mx-auto px-6 flex flex-col sm:flex-row justify-between text-xs text-graphite/50">
          <span>© {new Date().getFullYear()} {site.name}.</span>
          <span>{site.contato.endereco}</span>
        </div>
      </div>
    </footer>
  );
}
'@
Set-Content -Path "components\Footer.tsx" -Value $footerTsx -Encoding UTF8

Write-Host "Criando app/globals.css..." -ForegroundColor Cyan
$globalsCss = @'
@import "tailwindcss";

@theme {
  --color-primary: #1E3A2F;
  --color-primary-light: #2D5241;
  --color-primary-dark: #142A21;
  --color-accent: #6B8F71;
  --color-accent-light: #A8C0A8;
  --color-sand: #D4C5A9;
  --color-graphite: #2B2B2B;
  --color-cream: #FAF9F6;
  --font-sans: var(--font-inter), system-ui, sans-serif;
  --font-display: var(--font-fraunces), Georgia, serif;
  --max-width-content: 1200px;
}

html {
  scroll-behavior: smooth;
}

body {
  background: #FAF9F6;
  color: #2B2B2B;
}

h1, h2, h3, h4 {
  font-family: var(--font-fraunces), Georgia, serif;
  font-weight: 500;
  letter-spacing: -0.02em;
}
'@
Set-Content -Path "app\globals.css" -Value $globalsCss -Encoding UTF8

Write-Host "Criando app/layout.tsx..." -ForegroundColor Cyan
$layoutTsx = @'
import type { Metadata } from "next";
import { Inter, Fraunces } from "next/font/google";
import "./globals.css";
import { Header } from "@/components/Header";
import { Footer } from "@/components/Footer";
import { site } from "@/lib/site";

const inter = Inter({ subsets: ["latin"], variable: "--font-inter", display: "swap" });
const fraunces = Fraunces({ subsets: ["latin"], variable: "--font-fraunces", display: "swap" });

export const metadata: Metadata = {
  metadataBase: new URL(site.url),
  title: { default: site.title, template: `%s | ${site.shortName}` },
  description: site.description,
  openGraph: {
    type: "website",
    locale: "pt_BR",
    url: site.url,
    siteName: site.name,
    title: site.title,
    description: site.description,
  },
  robots: { index: true, follow: true },
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="pt-BR" className={`${inter.variable} ${fraunces.variable}`}>
      <body className="font-sans antialiased">
        <Header />
        <main>{children}</main>
        <Footer />
      </body>
    </html>
  );
}
'@
Set-Content -Path "app\layout.tsx" -Value $layoutTsx -Encoding UTF8

Write-Host "Criando app/page.tsx..." -ForegroundColor Cyan
$pageTsx = @'
import Link from "next/link";
import { whatsappLink, site } from "@/lib/site";

const areas = [
  { titulo: "Saneamento e Infraestrutura", descricao: "Diagnóstico, avaliação técnica e projetos de sistemas de água, esgoto, drenagem e resíduos.", href: "/servicos/saneamento-infraestrutura" },
  { titulo: "Auditoria e Due Diligence", descricao: "Auditoria de concessões, due diligence de ativos, verificação de indicadores e metas.", href: "/servicos/auditoria-due-diligence" },
  { titulo: "Autodepuração e Recursos Hídricos", descricao: "Estudos de capacidade de assimilação, modelagem de qualidade da água e avaliação de lançamento.", href: "/servicos/autodepuracao" },
  { titulo: "Viabilidade Sanitária", descricao: "Avaliação prévia de soluções de água e esgoto para loteamentos, condomínios e empreendimentos.", href: "/servicos/viabilidade-sanitaria" },
  { titulo: "Obras e Gestão Ambiental", descricao: "Acompanhamento técnico e ambiental de obras, fiscalização e supervisão ambiental.", href: "/servicos/obras-fiscalizacao" },
  { titulo: "Licenciamento e Conformidade", descricao: "Licenciamento, regularização, atendimento a condicionantes e gestão de resíduos.", href: "/servicos/conformidade-ambiental" },
  { titulo: "Planejamento Municipal", descricao: "PMSB, PMGIRS, EVTE para concessões e assessoria técnica a municípios.", href: "/servicos/planejamento-municipal" },
  { titulo: "Regularização Rural e ESG", descricao: "CAR, APP, Reserva Legal, PSA, PRAD e consultoria em sustentabilidade.", href: "/servicos/rural-esg" },
];

export default function Home() {
  return (
    <>
      <section className="max-w-content mx-auto px-6 pt-20 pb-24">
        <p className="text-xs uppercase tracking-[0.2em] text-accent font-semibold mb-6">
          Engenharia Sanitária e Ambiental · Garopaba · Florianópolis · Brasil
        </p>
        <h1 className="font-display text-4xl md:text-6xl leading-[1.05] text-primary max-w-4xl">
          Decisões técnicas sustentadas por evidências.
        </h1>
        <p className="mt-8 text-lg text-graphite/70 max-w-2xl">
          Consultoria técnica em saneamento, infraestrutura, recursos hídricos, auditoria,
          due diligence e conformidade ambiental. Equipe multidisciplinar com base em Garopaba
          e Florianópolis, atuação em todo o Brasil.
        </p>
        <div className="mt-10 flex flex-wrap gap-3">
          <a href={whatsappLink("Olá! Gostaria de conversar sobre os serviços de engenharia sanitária e ambiental.")} target="_blank" rel="noopener noreferrer" className="rounded-full bg-primary text-white px-7 py-3.5 text-sm font-medium hover:bg-primary-light transition">
            Solicitar proposta
          </a>
          <Link href="/servicos" className="rounded-full border border-primary/20 text-primary px-7 py-3.5 text-sm font-medium hover:bg-primary/5 transition">
            Conhecer os serviços
          </Link>
        </div>
        <p className="mt-8 text-xs text-graphite/50">★ {site.credenciais.reviews} no Google · CREA-SC 222578-3 · Atendimento nacional</p>
      </section>

      <section className="max-w-content mx-auto px-6 pb-24">
        <div className="flex items-end justify-between mb-10">
          <h2 className="font-display text-3xl md:text-4xl text-primary">Áreas de atuação</h2>
          <Link href="/servicos" className="hidden md:inline text-sm text-primary hover:underline">Ver todos os serviços →</Link>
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
            <h2 className="font-display text-3xl md:text-4xl leading-tight">Plataforma digital para análise técnica em saneamento.</h2>
            <p className="mt-6 text-white/70 max-w-md">
              29 modelos exploratórios organizados em 7 áreas: rios, hidrologia, qualidade,
              esgoto, lagos, redes e campo. Equações, unidades e referências à vista.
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
          <p className="text-xs uppercase tracking-widest text-accent font-semibold">Responsável técnica</p>
          <h2 className="font-display text-2xl text-primary mt-3">Muriell Bernardo</h2>
          <p className="text-sm text-graphite/60 mt-1">Engenheira Sanitarista e Ambiental · CREA-SC 222578-3</p>
        </div>
        <div className="md:col-span-2">
          <p className="text-graphite/70 leading-relaxed">
            Graduada pela Universidade Federal de Santa Catarina (UFSC), com atuação em saneamento,
            infraestrutura, auditoria técnica, due diligence, fiscalização e conformidade ambiental.
            Experiência em auditoria de concessão, avaliação de ativos, estudos de autodepuração,
            acompanhamento de obras e gestão ambiental.
          </p>
          <Link href="/empresa" className="mt-6 inline-block text-sm text-primary hover:underline">Conhecer a empresa →</Link>
        </div>
      </section>

      <section className="max-w-content mx-auto px-6 pb-24">
        <div className="rounded-3xl bg-white border border-black/5 p-10 md:p-16 text-center">
          <h2 className="font-display text-3xl md:text-4xl text-primary max-w-2xl mx-auto">Precisa de uma avaliação técnica para o seu empreendimento?</h2>
          <p className="mt-4 text-graphite/70 max-w-xl mx-auto">
            Análises técnicas para loteamentos, condomínios, sistemas de tratamento, obras
            de saneamento e processos de licenciamento.
          </p>
          <div className="mt-8 flex flex-wrap justify-center gap-3">
            <a href={whatsappLink("Olá! Gostaria de solicitar uma avaliação técnica para um empreendimento.")} target="_blank" rel="noopener noreferrer" className="rounded-full bg-primary text-white px-7 py-3.5 text-sm font-medium hover:bg-primary-light transition">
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
'@
Set-Content -Path "app\page.tsx" -Value $pageTsx -Encoding UTF8

Write-Host ""
Write-Host "=====================================" -ForegroundColor Green
Write-Host "✅ Arquivos criados com sucesso!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host ""
Write-Host "Agora rode: npm run dev" -ForegroundColor Yellow

powershell -ExecutionPolicy Bypass -File setup.ps1

