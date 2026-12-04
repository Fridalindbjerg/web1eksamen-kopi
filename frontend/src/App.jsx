import "./App.css";

function App() {
  async function fetchData() {
    const response = await fetch("http://localhost:3000/movies");
    const data = await response.json();
    console.log(data);
  }

  fetchData();
}

export default App;
