// App.tsx
import React from 'react';
import { BrowserRouter as Router, Route, Routes } from 'react-router-dom';
import NavBar from './components/nav-bar/NavBar';
import HomePage from "./pages/home-page/HomePage";
import ProblemsPage from "./pages/problems-page/ProblemsPage";
import {appConfig, initializeConfig} from "./services/ConfigService";

initializeConfig(
  {
    PrologApi: process.env.REACT_APP_PROLOG_API as string,
    DroolsApi: process.env.REACT_APP_DROOLS_API as string,
  }
);

const App: React.FC = () => {
  console.log('PrologApi from appConfig:', appConfig.PrologApi);
  return (
    <Router>
      <NavBar />
      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="/problems" element={<Problems />} />
        <Route path="/help" element={<Help />} />
      </Routes>
    </Router>
  );
}

// Componentes de exemplo para as páginas
const Home: React.FC = () => <HomePage></HomePage>
const Problems: React.FC = () => <ProblemsPage></ProblemsPage>
const Help: React.FC = () => <h1>Help Page</h1>;

export default App;
