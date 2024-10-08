import React, { useState } from 'react';
import './WordToggle.css';

interface WordToggleProps {
  onToggleChange: (value: string) => void; // Define the callback prop
}

const WordToggle: React.FC<WordToggleProps> = ({ onToggleChange }) => {
  const [isProlog, setIsProlog] = useState(true);

  const handleToggle = () => {
    const newValue = isProlog ? 'Drools' : 'Prolog';
    setIsProlog(!isProlog);
    onToggleChange(newValue); // Call the parent callback with the new value
  };

  return (
    <div className="toggle-wrapper">
      <div className={`toggle-container ${isProlog ? 'prolog' : 'drools'}`} onClick={handleToggle}>
        <div className={`toggle-button ${isProlog ? 'left' : 'right'}`} />
        <span className={`toggle-option ${isProlog ? 'active' : ''}`}>Prolog</span>
        <span className={`toggle-option ${!isProlog ? 'active' : ''}`}>Drools</span>
      </div>
    </div>
  );
};

export default WordToggle;
