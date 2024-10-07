import React from 'react';
import { useNavigate } from 'react-router-dom';
import './HomePage.css';
import supportImage from '../../assets/home_page_support_image.png';
import searchIcon from '../../assets/logo.png';
import solutionIcon from '../../assets/logo.png';
import speedIcon from '../../assets/logo.png';
import FeatureCard from "../../components/feature-card/FeatureCard";


const HomePage: React.FC = () => {
  const navigate = useNavigate();

  const handleFindProblemClick = () => {
    navigate('/problems'); // Redireciona para a página de problemas
  };

  return (
    <div className="home-page">
      {/* Seção superior */}
      <section className="home-intro">
        <div className="intro-content">
          <div className="intro-content-text">
            <h1>Support App</h1>
            <p>Helping you helping them</p>
          </div>
          <button className="find-problem-button" onClick={handleFindProblemClick}>
            Find Problem
          </button>
        </div>
        <div className="intro-image">
          <img src={supportImage} alt="Support illustration" />
        </div>
      </section>

      {/* Seção Features */}
      <h2 className="subtitle">Features</h2>
      <section className="home-features">
        <div className="features-grid">
          <FeatureCard
            icon={searchIcon}
            title="Search Problems"
            description="Search Problems"
          />
          <FeatureCard
            icon={solutionIcon}
            title="Find Solutions"
            description="Find Solutions"
          />
          <FeatureCard
            icon={speedIcon}
            title="Increase Speed"
            description="Increase Speed"
          />
        </div>
      </section>
    </div>
  );
}

export default HomePage;
