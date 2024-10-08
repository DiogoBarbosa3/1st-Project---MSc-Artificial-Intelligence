import React, {useState} from 'react';
import { BrowserRouter as Router, Route, Routes } from 'react-router-dom';
import NavBar from './components/nav-bar/NavBar';
import HomePage from "./pages/home-page/HomePage";
import ProblemsPage from "./pages/problems-page/ProblemsPage";
import {initializeConfig} from "./services/ConfigService";

initializeConfig(
  {
    PrologApi: process.env.REACT_APP_PROLOG_API as string,
    DroolsApi: process.env.REACT_APP_DROOLS_API as string,
  }
);

const App: React.FC = () => {
  const [selectedOption, setSelectedOption] = useState('Prolog');

  return (
    <Router>
      <NavBar />
      <Routes>
        <Route path="/" element={<HomePage onToggleChange={setSelectedOption}/> } />
        <Route path="/problems" element={<ProblemsPage Api={selectedOption}/>} />
      </Routes>
    </Router>
  );
}

export default App;
