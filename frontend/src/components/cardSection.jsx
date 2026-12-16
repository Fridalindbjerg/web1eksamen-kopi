// import { Link } from "react-router";
// import ArrowCta from "./arrowCta.jsx";

// //sektion med kort, til forsiden osv.
// export default function CardSection({ title, totalItems, seeAll, children }) {
//   return (
//     <section className="flex flex-col gap-6">
//       <div className="flex items-end justify-between border-b border-ink pb-2">
//         <h2 className="mb-0">
//           <Link
//             to={seeAll}
//             className="tracking-normal hover:tracking-wide transition-all duration-200"
//           >
//             {title}
//           </Link>
//         </h2>
//         <span className="font-mono text-sm uppercase">({totalItems})</span>
//       </div>

//       {/* Grid der viser 2 cards i mobilformat, 3 i tablet og 6 i desktop */}
//       <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-x-4 gap-y-10">{children}</div>

//       <ArrowCta to={seeAll} className="self-end">
//         See all
//       </ArrowCta>
//     </section>
//   );
// }

import { Link } from "react-router";
import ArrowCta from "./arrowCta.jsx";

//sektion med kort, til forsiden osv.
export default function CardSection({ title, totalItems, seeAll, children, grid = "grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-x-4 gap-y-10" }) {
  return (
    <section className="flex flex-col gap-6">
      <div className="flex items-end justify-between border-b border-ink pb-2">
        <h2 className="mb-0">
          <Link
            to={seeAll}
            className="tracking-normal hover:tracking-wide transition-all duration-200"
          >
            {title}
          </Link>
        </h2>
        <span className="font-mono text-sm uppercase">({totalItems})</span>
      </div>

      {/* Grid der viser 2 cards i mobilformat, 3 i tablet og 6 i desktop */}
      <div className={grid}>{children}</div>

      <ArrowCta to={seeAll} className="self-end">
        See all
      </ArrowCta>
    </section>
  );
}
