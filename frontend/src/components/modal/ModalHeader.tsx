import React from 'react';
import './ModalHeader.css';

interface ModalHeaderProps {
    onClose: () => void; // Function to close the modal
    text: string;
}

const ModalHeader: React.FC<ModalHeaderProps> = ({onClose, text}) => {
    const questionOrSuggestion = text.endsWith("?") ? "pergunta" : "sugestão";

    return (
        <div className="modal-header">
            <h2>Porquê esta {questionOrSuggestion}:</h2>
            <button className="close-button" onClick={onClose}>
                <img src="https://fonts.gstatic.com/s/i/materialicons/close/v6/24px.svg" alt="Close"/>
            </button>
        </div>
    );
};

export default ModalHeader;
