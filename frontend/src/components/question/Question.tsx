import React from "react";
import Select from "react-select";
import MeiaButton from "../meia-button/MeiaButton";
import './Question.css'
import ClickableText from "../clickable-text/ClickableText";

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
            <p className="question">
              {question} {isIconButtonVisible && <ClickableText onClick={handleInfoClick} />}
            </p>
          </div>
            {isSelectVisible && options && options.length > 0 ? (
                <Select
                    value={value}
                    onChange={onChange}
                    options={options}
                />
            ) : null}
          {isConfirmationButtonVisible ? (
              <div className={"ok-button"}>
                <MeiaButton text={"OK"} onClick={handleShowButtonClick}/>
              </div>
          ) : null}
        </div>
    );
};



export default Question;