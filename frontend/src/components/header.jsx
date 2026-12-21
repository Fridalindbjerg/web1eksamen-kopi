import { NavLink, useNavigate, useSearchParams } from "react-router";
// useSearchParams: læser ?search=... fra URL'en

// Logo til venstre, søg og menu samlet til højre.
export default function Header() {
  // useNavigate: skifter side/URL fra koden
  const navigate = useNavigate();

  // søgeordet gemmel i URL'en i stedet for state så home.jsx kan læse det. (home spørger backend)
  const [searchParams] = useSearchParams();

  // henter søgeordet fra URL'en - står der intet = tomt felt.
  const search = searchParams.get("search") ?? "";

  // kører hver gang brugeren skriver eller sletter i feltet
  function handleSearch(e) {
    // e = eventet, e.target = inputfeltet, e.target.value = teksten lige nu
    const value = e.target.value;

    // tomy felt = gå til forsiden, ellers gå til forsden med søgeprdet i URL'en.
    navigate(value === "" ? "/" : `/?search=${value}`);
  }

  return (
    <header className="full-bleed px-page py-3 flex flex-wrap items-center justify-between gap-6 text-xs uppercase tracking-wide">
      <NavLink to="/" className="font-heading text-xl md:text-2xl font-semibold tracking-tighter hover:tracking-normal transition-all duration-300 whitespace-nowrap">
        Nordic Film ®
      </NavLink>

      <div className="flex items-center gap-6 md:gap-12">
        <form onSubmit={(e) => e.preventDefault()} className="hidden md:block">
          <input type="search" value={search} onChange={handleSearch} placeholder="Search" className="w-40 border-b border-ink/30 bg-transparent pb-1 uppercase outline-none placeholder:text-ink/40 focus:border-ink" />
        </form>

        <nav className="flex gap-6 md:gap-12 whitespace-nowrap font-semibold">
          <NavLink to="/movies" className="underline-offset-4 hover:underline aria-[current=page]:underline">
            Films
          </NavLink>
          <NavLink to="/persons" className="underline-offset-4 hover:underline  aria-[current=page]:underline">
            Cast & crew
          </NavLink>
          <NavLink to="/genresandroles" className="underline-offset-4 hover:underline  aria-[current=page]:underline">
            Genres & Roles
          </NavLink>
        </nav>
      </div>
    </header>
  );
}
