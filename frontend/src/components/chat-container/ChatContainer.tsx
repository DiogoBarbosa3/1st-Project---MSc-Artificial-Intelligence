import React, {useEffect, useState} from 'react';
import './ChatContainer.css';
import Question from "../question/Question";
import Answer from "../answser/Answer";
import {fetchNextQuestion, fetchInitialQuestion} from "../../services/QuestionsService";

interface Option {
  label: string;
  value: string;
}

interface ConversationStep {
  question: string;
  options: Option[];
  selectedOption: Option | null;
}

interface ChatContainerProps {
  Api: string
}


const ChatContainer: React.FC<ChatContainerProps> = ({Api}) => {
  // Estado para armazenar as opções selecionadas
  const [answer, setAnswer] = useState<(Option | null)[]>(Array(100).fill(null));
  const [conversationSteps, setConversationSteps] = useState<ConversationStep[]>([]);
  const [loading, setLoading] = useState<boolean>(false);
  const [isConclusion, setIsConclusion] = useState<boolean>(false);

  const fetchProblems = async () => {
    setLoading(true);
    try {
      const problemsData = await fetchInitialQuestion(Api);
      const problemOptions = problemsData.options.map((problem: string) => ({
        label: problem,
        value: problem,
      }));

      const conversationStep = {
        question: problemsData.text,
        options: problemOptions,
        selectedOption: null,
      };
      setConversationSteps([conversationStep]);

    } catch (error) {
      console.error('Error fetching known problems:', error);
    } finally {
      setLoading(false);
    }
  };

  // Fetch known problems when the component mounts
  useEffect(() => {
    fetchProblems();
  }, []);


  // Handle option selection and question updates
  const handleSelectChange = async (index: number, selectedOption: Option | null) => {
    console.log(conversationSteps);
    // Set answer
    const updatedOptions = [...answer];
    updatedOptions[index] = selectedOption; // Update the selected option
    setAnswer(updatedOptions);

    // Fetch the next question only if an option is selected
    if (selectedOption) {
      const question = await fetchNextQuestion(Api, conversationSteps[index].question, selectedOption.value);

      // Check the question type
      setIsConclusion(question.type === "solucao");

      const conversationStep = {
        question: question.text,
        options: question.options.map((option) => ({ label: option, value: option })),
        selectedOption: null,
      };

      setConversationSteps((prevSteps) => [...prevSteps, conversationStep]);
    }
  };

  const handleConclusion = async () => {
    setIsConclusion(false);
    setConversationSteps([]);
    setAnswer(Array(100).fill(null));
    await fetchProblems();
  }

  return (
    <div className="chat-container">
      <div className="content">
        {conversationSteps.map((conversationStep, index) => (
          // It only renders the question if the previous option is selected
            <div key={index}>
              <Question
                question={conversationStep.question}
                options={conversationStep.options}
                value={answer[index]} // Current question
                onChange={(selectedOption) => handleSelectChange(index, selectedOption)} // Updates
              />

              {/* Handler Answer */}
              {answer[index] && (
                <div className="user-answer">
                  <Answer answer={answer[index]!.label} />
                </div>
              )}
            </div>
        ))}
      </div>

      {isConclusion && (
          <div className="container-conclusion-button">
            <button className="conclusion-button" onClick={handleConclusion}>Finish</button>
          </div>
      )}
    </div>
  );
};


export default ChatContainer;