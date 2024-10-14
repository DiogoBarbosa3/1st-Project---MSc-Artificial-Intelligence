import React, {useState} from 'react';
import {useNavigate} from 'react-router-dom';
import './HomePage.css';
import supportImage from '../../assets/home_page_support_image.png';
import prologBaddie from '../../assets/moca_inicio_prolog.png';
import droolsBaddie from '../../assets/moca_inicio_drools.png';
import searchIcon from '../../assets/search-problems.png';
import solutionIcon from '../../assets/find-problems.png';
import speedIcon from '../../assets/speed.png';
import FeatureCard from "../../components/feature-card/FeatureCard";
import WordToggle from "../../components/word-toggle/WordToggle";


interface HomePageProps {
    value: string;
    onToggleChange: (value: string) => void;
}

const HomePage: React.FC<HomePageProps> = ({value, onToggleChange}) => {
    const [selected, setSelected] = useState<boolean>(true)
    const [title, setTitle] = useState("Support App - Prolog")
    const navigate = useNavigate();

    const handleFindProblemClick = () => {
        navigate('/problems'); // Redireciona para a página de problemas
    };

    const handleToggleChange = (newValue: string) => {
        setSelected(!selected);
        setTitle(`Support App - ${newValue}`)
        onToggleChange(newValue);
    };

    return (
        <div className="home-page">
            {/* Seção superior */}
            <section className="home-intro">
                <div className="intro-content">
                    <div className="intro-content-text">
                        <WordToggle value={value} onToggleChange={handleToggleChange}/>
                        <h1>{title}</h1>
                        <p>Mais ação, menos pressão, soluções na tua mão!</p>
                    </div>
                    <button className="find-problem-button" onClick={handleFindProblemClick}>
                        Solucionar problema
                    </button>
                </div>
                <div className="intro-image">
                    <img src={selected ? prologBaddie : droolsBaddie} alt="Support illustration"/>
                </div>
            </section>

            {/* Seção Features */}
            <h2 className="subtitle">Vantagens</h2>
            <section className="home-features">
                <div className="features-grid">
                    <FeatureCard
                        icon={searchIcon}
                        title="Encontra o problema"
                        description="Localiza facilmente o que procuras numa lista de opções"
                    />
                    <FeatureCard
                        icon={solutionIcon}
                        title="Soluciona o problema"
                        description="Encontra a solução certa com um simples passo a passo"
                    />
                    <FeatureCard
                        icon={speedIcon}
                        title="Reduz tempo de resposta"
                        description="Acelera a resolução e reduz o tempo de espera"
                    />
                </div>
            </section>
        </div>
    );
}

export default HomePage;
