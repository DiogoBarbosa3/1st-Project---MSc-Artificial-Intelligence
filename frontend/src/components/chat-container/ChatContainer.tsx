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

const ChatContainer: React.FC<ChatContainerProps> = ({ Api }) => {
  const [disabled, setDisabled] = useState<boolean[]>(Array(100).fill(true));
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
      console.error("Error fetching known problems:", error);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchProblems();
  }, []);

  const handleSelectChange = async (index: number, selectedOption: Option | null) => {
    const updatedOptions = [...answer];
    updatedOptions[index] = selectedOption;
    setAnswer(updatedOptions);

    if (selectedOption) {
      const question = await fetchNextQuestion(Api, conversationSteps[index].question, selectedOption.value);

      console.log(question)

      setIsConclusion(question.type === "conclusao");

      const conversationStep = {
        question: question.text,
        options: question.options
          ? question.options.map((option) => ({ label: option, value: option }))
          : [],
        selectedOption: null,
      };

      setConversationSteps((prevSteps) => [...prevSteps, conversationStep]);

      // Disable previous combo box
      const disables = [...disabled]
      disables[index] = false
      setDisabled(disables)
    }
  };

  const handleConclusion = async () => {
    setIsConclusion(false);
    setConversationSteps([]);
    setAnswer(Array(100).fill(null));
    setDisabled(Array(100).fill(true));
    await fetchProblems();
  };

  return (
      <div className="chat-container">
        <div className="content">
          {conversationSteps.map((conversationStep, index) => (
              <div key={index}>
                <Question
                    question={conversationStep.question}
                    options={conversationStep.options}
                    value={answer[index]}
                    onChange={(selectedOption) => handleSelectChange(index, selectedOption)}
                    disabled={disabled[index]} // Disable if previous option is not selected
                />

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
              <button className="conclusion-button" onClick={handleConclusion}>Próximo caso</button>
            </div>
        )}
      </div>
  );
};



export default ChatContainer;