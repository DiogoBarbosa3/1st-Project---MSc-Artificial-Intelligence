import React from 'react';
import './ModalHeader.css';

interface ModalHeaderProps {
  onClose: () => void; // Function to close the modal
}

const ModalHeader: React.FC<ModalHeaderProps> = ({ onClose }) => {
  return (
    <div className="modal-header">
      <h2>Explanation</h2>
      <button className="close-button" onClick={onClose}>X</button>
    </div>
  );
};

export default ModalHeader;
