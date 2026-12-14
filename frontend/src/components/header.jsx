import { NavLink } from "react-router";

const navItems = [
  { to: "/movies", label: "Films" },
  { to: "/persons", label: "Cast & crew" },
];

export default function Header() {
  return (
    <header className="full-bleed px-page py-3 flex items-center gap-6 md:gap-12 text-xs uppercase tracking-wide">
      <NavLink to="/" className="font-heading text-xl md:text-2xl font-semibold tracking-tighter whitespace-nowrap">
        Nordic Film ®
      </NavLink>


{/* OBS DUMMY SEARCH FELT lavet af claude, GAD IKKE LAVE FØR QUERY RESEARCH VAR FÆRDIG */}
      <form className="flex-1 flex items-center gap-3 border-b border-ink">
        <select className="bg-transparent uppercase outline-none">
          <option value="all">All</option>
          <option value="movies">Movies</option>
          <option value="persons">People</option>
        </select>
        <input
          type="search"
          placeholder="SEARCH"
          className="flex-1 min-w-0 bg-transparent py-1 outline-none placeholder:text-ink/40"
        />
      </form>
 

{/* OBS. navigation (se cont i toppen). Overvej om det er "værd at mappe" eller om vi bare skal lave statiske links */}
      <nav className="flex gap-6 md:gap-12 whitespace-nowrap">
        {navItems.map((item) => (
          <NavLink
            key={item.to}
            to={item.to}
            className={({ isActive }) =>
              isActive ? "underline underline-offset-4" : "hover:underline underline-offset-4"
            }
          >
            {item.label}
          </NavLink>
        ))}
      </nav>
    </header>
  );
}
