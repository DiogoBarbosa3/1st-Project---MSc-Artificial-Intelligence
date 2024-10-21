import React from 'react';
import './ModalWrapper.css';

interface ModalWrapperProps {
  onClose: () => void; // Function to close the modal
  children: React.ReactNode;
}

const ModalWrapper: React.FC<ModalWrapperProps> = ({ onClose, children }) => {
  return (
    <div className="modal-overlay">
      <div className="modal-container">
        {children}
      </div>
    </div>
  );
};

export default ModalWrapper;
