import React from 'react';
import './ModalWrapper.css';

interface ModalWrapperProps {
    children: React.ReactNode;
}

const ModalWrapper: React.FC<ModalWrapperProps> = ({children}) => {
    return (
        <div className="modal-overlay">
            <div className="modal-container">
                {children}
            </div>
        </div>
    );
};

export default ModalWrapper;
