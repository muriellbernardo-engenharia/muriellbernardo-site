import Link from "next/link";
import { site } from "@/lib/site";

export function Footer() {
  return (
    <footer className="border-t border-black/5 mt-24 bg-white">
      <div className="max-w-content mx-auto px-6 py-16 grid gap-10 md:grid-cols-4">
        <div className="md:col-span-2">
          <p className="font-display text-2xl text-primary">{site.name}</p>
          <p className="mt-4 text-sm text-graphite/70 max-w-sm">
            Consultoria especializada em engenharia sanitÃ¡ria e ambiental.
            DecisÃµes tÃ©cnicas sustentadas por evidÃªncias.
          </p>
          <p className="mt-6 text-xs text-graphite/50">
            {site.rt.nome} â€” {site.rt.cargo}
            <br />
            {site.rt.crea}
          </p>
        </div>

        <div>
          <p className="text-sm font-semibold text-primary mb-4">NavegaÃ§Ã£o</p>
          <ul className="space-y-2 text-sm text-graphite/70">
            <li><Link href="/empresa" className="hover:text-primary">Empresa</Link></li>
            <li><Link href="/servicos" className="hover:text-primary">ServiÃ§os</Link></li>
            <li><Link href="/portfolio" className="hover:text-primary">PortfÃ³lio</Link></li>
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
          <span>Â© {new Date().getFullYear()} {site.name}.</span>
          <span>{site.contato.endereco}</span>
        </div>
      </div>
    </footer>
  );
}
