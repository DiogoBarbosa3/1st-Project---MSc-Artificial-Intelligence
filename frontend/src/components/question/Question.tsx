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
    value: Option | null; // Can be Option or null if no selection
    onChange: (option: Option | null) => void; // Function that takes Option or null
    disableComboBox?: boolean;
    disableInfoButton?: boolean;
    handleInfoClick: () => void;
    showButton: boolean;
    handleShowButtonClick: () => void;
}

const Question: React.FC<QuestionProps> = ({ question, options, value,
                                             onChange, disableComboBox, disableInfoButton,
                                             handleInfoClick, showButton, handleShowButtonClick }) => {
    return (
        <div>
          <div className={'question-wrapper'}>
            <p className="question">{question}</p>
            {disableInfoButton && <button className="info-button" onClick={handleInfoClick}>
              <img src={information} alt="Info Button" />
            </button>}
          </div>
            {disableComboBox && options && options.length > 0 ? (
                <Select
                    value={value}
                    onChange={onChange}
                    options={options}
                />
            ) : null}
          {showButton ? (
            <button onClick={handleShowButtonClick}>
              ok
            </button>
          ) : null}
        </div>
    );
};



export default Question;