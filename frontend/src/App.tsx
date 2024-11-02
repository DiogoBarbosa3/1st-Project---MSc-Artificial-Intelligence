import React, {useEffect, useState} from 'react';
import {BrowserRouter as Router, Route, Routes} from 'react-router-dom';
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
    // Keep the selectedOption across page refreshes using localStorage
    const [selectedOption, setSelectedOption] = useState(() => {
        return localStorage.getItem('selectedOption') || 'Prolog';
    });

    // Update localStorage whenever selectedOption changes
    useEffect(() => {
        localStorage.setItem('selectedOption', selectedOption);
    }, [selectedOption]);

    return (
        <Router>
            <NavBar value={selectedOption}/>
            <Routes>
                <Route
                    path="/"
                    element={<HomePage value={selectedOption} onToggleChange={setSelectedOption}/>}
                />
                <Route
                    path="/problems-Drools"
                    element={<ProblemsPage Api={selectedOption}/>}
                />
                <Route
                    path="/problems-Prolog"
                    element={<ProblemsPage Api={selectedOption}/>}/>
            </Routes>
        </Router>
    );
};

export default App;
