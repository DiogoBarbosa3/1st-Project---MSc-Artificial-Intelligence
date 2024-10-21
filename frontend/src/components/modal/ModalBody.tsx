import React from 'react';
import './ModalBody.css';

interface ModalBodyProps {
  content: string | undefined;
}

const ModalBody: React.FC<ModalBodyProps> = ({ content }) => {
  return (
    <div className="modal-body">
      <p>{content}</p>
    </div>
  );
};

export default ModalBody;
