import "./index.css";
import ReactDOM from "react-dom/client";
import { BrowserRouter, Routes, Route } from "react-router";
import App from "./App.jsx";
import GetAllMovies from "./pages/getAllMovies/movieslist.jsx";
import GetSingleMovie from "./pages/getSingleMovie/movieDetail.jsx";
import GetAllPersons from "./pages/getAllPersons/personsList.jsx";
import GetSinglePerson from "./pages/getSinglePerson/personDetail.jsx";
import GetAllGenresAndRoles from "./pages/getAllGenresAndRoles/genresAndRolesList.jsx";
import Home from "./pages/home/home.jsx";

const root = document.getElementById("root");

ReactDOM.createRoot(root).render(
  <BrowserRouter>
    <Routes>
      {/* path app er "rammen" - lidt som Layout i next.js - her kan i se jeg har lavet vores standard styling også. App.jsx er altså IKKE home/index*/}
      <Route path="/" element={<App />}>
        <Route index element={<Home />} />
        <Route path="movies">
          <Route index element={<GetAllMovies />} />
          <Route path=":id" element={<GetSingleMovie />} />
        </Route>

        <Route path="persons">
          <Route index element={<GetAllPersons />} />
          <Route path=":id" element={<GetSinglePerson />} />
        </Route>
        <Route path="genresandroles">
          <Route index element={<GetAllGenresAndRoles />}></Route>
        </Route>
      </Route>
    </Routes>
  </BrowserRouter>,
);
