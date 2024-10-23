import React from "react";
import Select from "react-select";
import './Question.css'
import information from "../../assets/info.png";

interface Option {
  value: string,
  label: string
}

interface QuestionProps {
    question: string,
    options: Option[],
    value: Option | null;
    onChange: (option: Option | null) => void;
    isSelectVisible?: boolean;
    isIconButtonVisible?: boolean;
    handleInfoClick: () => void;
    isConfirmationButtonVisible: boolean;
    handleShowButtonClick: () => void;
}

const Question: React.FC<QuestionProps> = ({ question, options, value,
                                             onChange, isSelectVisible, isIconButtonVisible,
                                             handleInfoClick, isConfirmationButtonVisible, handleShowButtonClick }) => {
    return (
        <div>
          <div className={'question-wrapper'}>
            <p className="question">{question}</p>
            {isIconButtonVisible && <button className="info-button" onClick={handleInfoClick}>
              <img src={information} alt="Info Button" />
            </button>}
          </div>
            {isSelectVisible && options && options.length > 0 ? (
                <Select
                    value={value}
                    onChange={onChange}
                    options={options}
                />
            ) : null}
          {isConfirmationButtonVisible ? (
            <button onClick={handleShowButtonClick}>
              ok
            </button>
          ) : null}
        </div>
    );
};



export default Question;