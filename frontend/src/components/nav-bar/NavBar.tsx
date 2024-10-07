// components/NavBar.tsx
import React from 'react';
import { NavLink } from 'react-router-dom';
import './NavBar.css';
import logo from '../../assets/logo.png';

const NavBar: React.FC = () => {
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
          HOME
        </NavLink>
        <NavLink
          to="/problems"
          className={({ isActive }) => isActive ? "nav-link active-link" : "nav-link"}
        >
          PROBLEMS
        </NavLink>
        <NavLink
          to="/help"
          className={({ isActive }) => isActive ? "nav-link active-link" : "nav-link"}
        >
          HELP
        </NavLink>
      </div>
    </nav>
  );
}

export default NavBar;
