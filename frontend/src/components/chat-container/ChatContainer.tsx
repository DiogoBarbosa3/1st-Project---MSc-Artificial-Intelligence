import React, {useEffect, useRef, useState} from 'react';
import {fetchInitialQuestion, fetchNextQuestion, getQuestionType} from "../../services/QuestionsService";
import Question from "../question/Question";
import Answer from "../answser/Answer";
import {TextDTO} from "../../dtos/TextDTO";
import ModalWrapper from "../modal/ModalWrapper";
import ModalHeader from "../modal/ModalHeader";
import ModalBody from "../modal/ModalBody";
import ModalFooter from "../modal/ModalFooter";
import {ConversationStep} from "../question/models/ConversationStep";
import {Option} from "../question/models/Option";
import './ChatContainer.css';
import MeiaButton from "../meia-button/MeiaButton";


interface ChatContainerProps {
    Api: string
}

const ChatContainer: React.FC<ChatContainerProps> = ({Api}) => {
    const [currentQuestion, setCurrentQuestion] = useState<TextDTO>();
    const [answers, setAnswers] = useState<(Option | null)[]>([]);
    const [conversationSteps, setConversationSteps] = useState<ConversationStep[]>([]);
    const [questionProps, setQuestionProps] = useState({
        isSelectVisible: [true],
        isConfirmationButtonVisible: [false],
        isInfoButtonVisible: [false]
    });
    const [isConclusion, setIsConclusion] = useState<boolean>(false);
    const [isModalOpen, setIsModalOpen] = useState(false);
    const [startTime, setStartTime] = useState<number>(0);
    const [duration, setDuration] = useState<string>('');
    const lastMessageRef = useRef<HTMLDivElement>(null);

    useEffect(() => {
        if (lastMessageRef.current) {
            lastMessageRef.current.scrollIntoView({behavior: 'smooth'});
        }
    }, [conversationSteps]);

    useEffect(() => {
        fetchInitalQuestion();
        setStartTime(Date.now());
    }, []);

    // When program starts, fetch the initial question
    useEffect(() => {
        fetchInitalQuestion();
    }, []);


    // Every time an option is selected, retrieve the next question
    useEffect(() => {
        if (answers.length === 0) return;
        retrieveNextQuestion()
    }, [answers]);


    // Every time an option is selected, retrieve the next question
    useEffect(() => {
        if (answers.length === 0) return;
        UpdateQuestionPropsInVisible(conversationSteps.length - 2)
    }, [currentQuestion]);


    // Fetches the InitalQuestion
    const fetchInitalQuestion = async () => {
        try {
            const initialQuestion = await fetchInitialQuestion(Api);
            const initialQuestionOptions = initialQuestion.options.map((problem: string) => ({
                label: problem,
                value: problem,
            }));

            const conversationStep = {
                question: initialQuestion.text,
                options: initialQuestionOptions,
                type: initialQuestion.type,
            };
            setConversationSteps([conversationStep]);

            // Set current question
            const question: TextDTO = {
                text: initialQuestion.text,
                options: initialQuestion.options,
                type: initialQuestion.type,
                explanation: ''
            };
            setCurrentQuestion(question);

        } catch (error) {
            console.error("Error fetching initial question:", error);
        }
    };

    const addSuggestionAnswer = () => {
        const answer: Option = {
            label: "OK",
            value: "OK"
        };
        setAnswers([...answers, answer])
    }


    // Fetches the Next Question
    const retrieveNextQuestion = async () => {
        if (answers.length === 0) return;
        const currentQuestion = conversationSteps[conversationSteps.length - 1]
        const currentAnswer = answers[answers.length - 1]
        console.log(answers)
        const question = await fetchNextQuestion(Api, currentQuestion?.question, currentAnswer?.label, currentQuestion?.type);
        AddQuestion(question);
    }


    // Adds a question to the list
    const AddQuestion = (question: TextDTO | undefined) => {
        if (question == undefined) return;

        const conversationStep = {
            question: question.text,
            options: question.options
                ? question.options.map((option) => ({label: option, value: option}))
                : [],
            type: question.type,
        };

        setConversationSteps((prevSteps) => [...prevSteps, conversationStep]);
        setCurrentQuestion(question);
        if (question.type === "conclusao") {
            setIsConclusion(true);
            const endTime = Date.now();
            const timeTaken = endTime - startTime;
            const minutes = Math.floor(timeTaken / 60000);
            const seconds = ((timeTaken % 60000) / 1000).toFixed(0);
            setDuration(`${minutes}m ${seconds}s`);
            setStartTime(Date.now());
        }
    }

    // Function responsible to handle the selection of an option
    const handleSelectChange = async (index: number, selectedOption: Option | null) => {
        if (selectedOption) {
            // Add Answer
            const updatedOptions = [...answers];
            updatedOptions[index] = selectedOption;
            setAnswers(updatedOptions);
        }
    };

    const UpdateQuestionPropsInVisible = (index: number) => {
        // Update previous question
        setQuestionProps((prev) => ({
            isSelectVisible: prev.isSelectVisible.map((value, index) =>
                index === prev.isSelectVisible.length - 1 ? false : value
            ),
            isConfirmationButtonVisible: prev.isConfirmationButtonVisible.map((value, index) =>
                index === prev.isConfirmationButtonVisible.length - 1 ? false : value
            ),
            isInfoButtonVisible: prev.isInfoButtonVisible.map((value, index) =>
                index === prev.isInfoButtonVisible.length - 1 ? false : value
            ),
        }));

        // Prepare next question
        const questionType = getQuestionType(currentQuestion?.type);
        setQuestionProps((prev) => ({
            isSelectVisible: addEntryAtIndex(prev.isSelectVisible, index + 1, questionType.isSelectVisible),
            isConfirmationButtonVisible: addEntryAtIndex(prev.isConfirmationButtonVisible, index + 1, questionType.isConfirmationButtonVisible),
            isInfoButtonVisible: addEntryAtIndex(prev.isInfoButtonVisible, index + 1, questionType.isInfoButtonVisisble),
        }));

        printArrayValues();
    };

    // Helper function to add an entry at a specific index
    const addEntryAtIndex = (array: boolean[], index: number, value: boolean) => {
        // Create a new array based on the old one
        const newArray = [...array];
        // Ensure the index is within the bounds of the array
        if (index >= 0 && index <= newArray.length) {
            newArray.splice(index, 0, value); // Add the value at the specified index
        }
        return newArray;
    };

    // Function to print the values of the arrays
    const printArrayValues = () => {
        console.log("Select Visible Values:", questionProps.isSelectVisible);
        console.log("Confirmation Button Visible Values:", questionProps.isConfirmationButtonVisible);
        console.log("Info Button Visible Values:", questionProps.isInfoButtonVisible);
    };


    const handleConclusion = async () => {
        setIsConclusion(false);
        setConversationSteps([]);
        setAnswers([]);
        setQuestionProps({
            isSelectVisible: [true],
            isConfirmationButtonVisible: [false],
            isInfoButtonVisible: [false],
        });
        await fetchInitalQuestion();
    };

    const handleOpenModal = () => setIsModalOpen(true);
    const handleCloseModal = () => setIsModalOpen(false);

    const handleGenerateReport = () => {
        let reportContent = conversationSteps.map((step, index) => {
            if (step.type === 'conclusao') {
                return `Conclusão: ${step.question}\n\n`;
            }
            const type = step.question.trim().endsWith('?') ? 'Pergunta' : 'Sugestão';
            return `${type} ${index + 1}: ${step.question}\nResposta: ${answers[index]?.label || 'Não respondida'}\n\n`;
        }).join("");
        // Add the duration to the report
        reportContent += `Duração total: ${duration}\n`;

        // Criar o blob do conteúdo e configurar o link para download
        const blob = new Blob([reportContent], {type: "text/plain"});
        const link = document.createElement("a");
        link.href = URL.createObjectURL(blob);
        // Dia, mês, ano, hora, minuto e segundo
        const date = new Date().toISOString().replace(/[-:.]/g, '').replace('T', '_').split('_')[0];
        link.download = `relatorio_conversa${date}.txt`;
        link.click();
    };

    return (
        <div className="chat-container">
            <div className="content">
                {conversationSteps.map((conversationStep, index) => (
                    <div key={index}
                         ref={index === conversationSteps.length - 1 ? lastMessageRef : null}>
                        <Question
                            question={conversationStep.question}
                            options={conversationStep.options}
                            value={answers[index]}
                            onChange={(selectedOption) => handleSelectChange(index, selectedOption)}
                            isSelectVisible={questionProps.isSelectVisible[index]}
                            isIconButtonVisible={questionProps.isInfoButtonVisible[index]}
                            handleInfoClick={handleOpenModal}
                            isConfirmationButtonVisible={questionProps.isConfirmationButtonVisible[index]}
                            handleShowButtonClick={addSuggestionAnswer}
                        />

                        {answers[index] && (
                            <div className="user-answer">
                                <Answer answer={answers[index]!.label}/>
                            </div>
                        )}
                    </div>
                ))}
            </div>

            {/* Modal rendering outside the map loop */}
            {isModalOpen && (
                <ModalWrapper>
                    <ModalHeader onClose={handleCloseModal} text={currentQuestion?.text!}/>
                    <ModalBody content={currentQuestion?.explanation}/>
                    <ModalFooter onConfirm={handleCloseModal}/>
                </ModalWrapper>
            )}

            {isConclusion && (
                <div className="container-conclusion-button">
                    <MeiaButton text={"Gerar Relatório"} onClick={handleGenerateReport}/>
                    <MeiaButton text={"Próximo caso"} onClick={handleConclusion}/>
                </div>
            )}
        </div>
    );
};


export default ChatContainer;