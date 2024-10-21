import React, {useEffect, useState} from 'react';
import './ChatContainer.css';
import Question from "../question/Question";
import Answer from "../answser/Answer";
import {fetchInitialQuestion, fetchNextQuestion} from "../../services/QuestionsService";
import {TextDTO} from "../../dtos/TextDTO";
import ModalWrapper from "../modal/ModalWrapper";
import ModalHeader from "../modal/ModalHeader";
import ModalBody from "../modal/ModalBody";
import ModalFooter from "../modal/ModalFooter";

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
  const [currentQuestion, setCurrentQuestion] = useState<TextDTO>();
  const [disablePreviousComboBox, setDisablePreviousComboBox]
    = useState<boolean[]>(Array(100).fill(true));
  const [disableIconButton, setDisableIconButton]
    = useState<boolean[]>(Array(100).fill(true));
  const [showButton, setShowButton]
    = useState<boolean[]>(Array(100).fill(false));
  const [answer, setAnswer] = useState<(Option | null)[]>(Array(100).fill(null));
  const [conversationSteps, setConversationSteps] = useState<ConversationStep[]>([]);
  const [loading, setLoading] = useState<boolean>(false);
  const [isConclusion, setIsConclusion] = useState<boolean>(false);
  const [isModalOpen, setIsModalOpen] = useState(false);

  const fetchProblems = async () => {
    // Disable first Icon Button
    disableIconButton[0] = false
    setDisableIconButton(disableIconButton)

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

  useEffect(() => {
    if (isModalOpen) {
      document.body.classList.add('modal-open');
    } else {
      document.body.classList.remove('modal-open');
    }
  }, [isModalOpen]);

  const handleSelectChange = async (index: number, selectedOption: Option | null) => {
    const updatedOptions = [...answer];
    updatedOptions[index] = selectedOption;
    setAnswer(updatedOptions);

    if (selectedOption) {
      const question = await fetchNextQuestion(Api, conversationSteps[index].question, selectedOption.value, currentQuestion?.type);
      setCurrentQuestion(question);

      setIsConclusion(question.type === "conclusao");
      showButton[index+1] = question.type === "sugestao"
      setShowButton(showButton);

      const conversationStep = {
        question: question.text,
        options: question.options
          ? question.options.map((option) => ({ label: option, value: option }))
          : [],
        selectedOption: null,
      };

      setConversationSteps((prevSteps) => [...prevSteps, conversationStep]);

      // Disable previous combo box
      const comboBoxDisables = [...disablePreviousComboBox];
      comboBoxDisables[index] = false;
      setDisablePreviousComboBox(comboBoxDisables);

      // Disable previous
      const iconButtonDisables = [...disableIconButton];
      iconButtonDisables[index] = false;
      setDisableIconButton(iconButtonDisables);
      console.log(index)
    }
  };

  const fetchSuggestion = () => {

  }

  const handleConclusion = async () => {
    setIsConclusion(false);
    setConversationSteps([]);
    setAnswer(Array(100).fill(null));
    setDisablePreviousComboBox(Array(100).fill(true));
    await fetchProblems();
  };

  const handleInfoButton = () => {
    setIsModalOpen(true);
  }

  const handleClose = () => {
    setIsModalOpen(false);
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
                    disableComboBox={disablePreviousComboBox[index]}
                    disableInfoButton={disableIconButton[index]}
                    handleInfoClick={handleInfoButton}
                    showButton={showButton[index]}
                    handleShowButtonClick={fetchSuggestion}
                />

                {answer[index] && (
                    <div className="user-answer">
                      <Answer answer={answer[index]!.label} />
                    </div>
                )}

                {isModalOpen && (
                  <ModalWrapper onClose={handleClose}>
                    <ModalHeader onClose={handleClose} />
                    <ModalBody content={/*currentQuestion?.explanation*/"AQUI APARECERÁ A EXPLANATION, ESTOU A ESCREVER TEXTO PARA OCUPAR ESPAÇO E VOU CONTINUAR ATÉ SER SUFICIENTE E OCUPAR MTUIOOOOOO ESPAÇO"} />
                    <ModalFooter onConfirm={handleClose} />
                  </ModalWrapper>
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