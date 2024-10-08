import React, {useState} from 'react';
import { useNavigate } from 'react-router-dom';
import './HomePage.css';
import supportImage from '../../assets/home_page_support_image.png';
import searchIcon from '../../assets/search-problems.png';
import solutionIcon from '../../assets/find-problems.png';
import speedIcon from '../../assets/speed.png';
import FeatureCard from "../../components/feature-card/FeatureCard";
import WordToggle from "../../components/word-toggle/WordToggle";


interface HomePageProps {
  onToggleChange: (value: string) => void; // Define the callback prop
}

const HomePage: React.FC<HomePageProps> = ({onToggleChange}) => {
  const [title, setTitle] = useState("Support App - Prolog")
  const navigate = useNavigate();

  const handleFindProblemClick = () => {
    navigate('/problems'); // Redireciona para a página de problemas
  };

  const handleToggleChange = (newValue: string) => {
    setTitle(`Support App - ${newValue}`)
    onToggleChange(newValue);
  };

  return (
    <div className="home-page">
      {/* Seção superior */}
      <section className="home-intro">
        <div className="intro-content">
          <div className="intro-content-text">
            <WordToggle onToggleChange={handleToggleChange} />
            <h1>{title}</h1>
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
