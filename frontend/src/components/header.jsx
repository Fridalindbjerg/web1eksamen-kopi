import { NavLink } from "react-router";

// Logo til venstre, søg og menu samlet til højre.
export default function Header() {
  return (
    <header className="full-bleed px-page py-3 flex flex-wrap items-center justify-between gap-6 text-xs uppercase tracking-wide">
      <NavLink
        to="/"
        className="font-heading text-xl md:text-2xl font-semibold tracking-tighter hover:tracking-normal transition-all duration-300 whitespace-nowrap"
      >
        Nordic Film ®
      </NavLink>

      <div className="flex items-center gap-6 md:gap-12">
        <form className="hidden md:block">
          <input
            type="search"
            placeholder="Search"
            className="w-40 border-b border-ink/30 bg-transparent pb-1 uppercase outline-none placeholder:text-ink/40 focus:border-ink"
          />
        </form>

        <nav className="flex gap-6 md:gap-12 whitespace-nowrap font-semibold">
          <NavLink
            to="/movies"
            className="underline-offset-4 hover:underline aria-[current=page]:underline"
          >
            Films
          </NavLink>
          <NavLink
            to="/persons"
            className="underline-offset-4 hover:underline  aria-[current=page]:underline"
          >
            Cast & crew
          </NavLink>
          <NavLink
            to="/genresandroles"
            className="underline-offset-4 hover:underline  aria-[current=page]:underline"
          >
            Genres & Roles
          </NavLink>
        </nav>
      </div>
    </header>
  );
}
