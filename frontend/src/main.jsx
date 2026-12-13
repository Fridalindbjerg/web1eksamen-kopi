import "./index.css";
import ReactDOM from "react-dom/client";
import { BrowserRouter, Routes, Route } from "react-router";
import App from "./App.jsx";
import GetAllMovies from "./pages/getAllMovies/movieslist.jsx";
import GetSingleMovie from "./pages/getSingleMovie/movieDetail.jsx";
import GetAllPersons from "./pages/getAllPersons/personsList.jsx";
import GetSinglePerson from "./pages/getSinglePerson/personDetail.jsx";

const root = document.getElementById("root");

ReactDOM.createRoot(root).render(
  <BrowserRouter>
    <Routes>
      <Route path="/" element={<App />}>

        <Route path="movies">
          <Route index element={<GetAllMovies />} />
          <Route path=":id" element={<GetSingleMovie />} />
        </Route>

        <Route path="persons">
          <Route index element={<GetAllPersons />} />
          <Route path=":id" element={<GetSinglePerson />} />
        </Route>

      </Route>
    </Routes>
  </BrowserRouter>,
);
