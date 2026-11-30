import Link from "next/link";
import { whatsappLink } from "@/lib/site";

const nav = [
  { href: "/empresa", label: "Empresa" },
  { href: "/servicos", label: "ServiÃ§os" },
  { href: "/portfolio", label: "PortfÃ³lio" },
  { href: "/saneamento360", label: "Saneamento360" },
  { href: "/conteudo", label: "ConteÃºdo" },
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
            "OlÃ¡! Acessei o site da Muriell Bernardo Engenharia e Sustentabilidade e gostaria de conversar sobre um projeto."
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
