import React from 'react';
import ChatContainer from '../../components/chat-container/ChatContainer';  // Ensure to adjust the path to where you placed ChatContainer

const ProblemsPage = () => {
  return (
    <div>
      <section className="problems-content">
        <ChatContainer />
      </section>
    </div>
  );
};

export default ProblemsPage;
