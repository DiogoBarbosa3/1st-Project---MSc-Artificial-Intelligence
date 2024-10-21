import React from 'react';
import './ModalFooter.css';

interface ModalFooterProps {
  onConfirm: () => void; // Function to handle "OK" button click
}

const ModalFooter: React.FC<ModalFooterProps> = ({ onConfirm }) => {
  return (
    <div className="modal-footer">
      <button onClick={onConfirm}>OK</button>
    </div>
  );
};

export default ModalFooter;
