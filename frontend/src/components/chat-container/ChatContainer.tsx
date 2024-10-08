import React, {useEffect, useState} from 'react';
import './ChatContainer.css';
import Question from "../question/Question";
import Answer from "../answser/Answer";
import {fetchInitialQuestion, fetchKnownProblems, fetchNextQuestion} from "../../services/QuestionsService";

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

  // Fetch known problems when the component mounts
  useEffect(() => {
    const fetchProblems = async () => {
      setLoading(true);
      try {
        const knownProblemsData = await fetchKnownProblems(Api);
        const problemOptions = knownProblemsData.Problems.map((problem: string) => ({
          label: problem,
          value: problem,
        }));

        const conversationStep = {
          question: 'Qual o teu problema?',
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
      if (index === 0) {
        // Fetch the first question based on the selected problem
        const question = await fetchInitialQuestion(Api, selectedOption.value);
        console.log(question);
        const conversationStep = {
          question: question.text,
          options: question.options.map((option) => ({ label: option, value: option })),
          selectedOption: null,
        };

        // Update conversation steps with the new question
        setConversationSteps((prevSteps) => [...prevSteps, conversationStep]);
      } else {
        const resposta = `resposta(${conversationSteps[index].question}, ${selectedOption.value})`;
        const question = await fetchNextQuestion(Api, "1", resposta);

        const conversationStep = {
          question: question.text,
          options: question.options.map((option) => ({ label: option, value: option })),
          selectedOption: null,
        };

        setConversationSteps((prevSteps) => [...prevSteps, conversationStep]);
      }
    }
  };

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
    </div>
  );
};


export default ChatContainer;