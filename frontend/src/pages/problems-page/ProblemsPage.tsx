import React from 'react';
import ChatContainer from '../../components/chat-container/ChatContainer';  // Ensure to adjust the path to where you placed ChatContainer

interface ProblemsPageProps {
  Api: string
}

const ProblemsPage : React.FC<ProblemsPageProps> = ({Api}) => {
  return (
    <div>
      <section className="problems-content">
        <ChatContainer Api={Api}/>
      </section>
    </div>
  );
};

export default ProblemsPage;
