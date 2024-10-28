// components/NavBar.tsx
import React from 'react';
import { NavLink } from 'react-router-dom';
import './NavBar.css';
import logo from '../../assets/logo.png';

const NavBar: React.FC = () => {
  const problemsPath = localStorage.getItem('selectedOption') || 'Prolog';

  return (
    <nav className="navbar">
      <div className="navbar-logo">
        <img src={logo} alt="Logo" className="logo" />
        <span className="company-name">RETAILIGENCE</span>
      </div>
      <div className="navbar-links">
        <NavLink
          to="/"
          className={({ isActive }) => isActive ? "nav-link active-link" : "nav-link"}
        >
          INÍCIO
        </NavLink>
        <NavLink
          to={`/problems-${problemsPath}`}
          className={({ isActive }) => isActive ? "nav-link active-link" : "nav-link"}
        >
          PROBLEMAS
        </NavLink>
      </div>
    </nav>
  );
}

export default NavBar;
