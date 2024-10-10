import React from "react";
import Select from "react-select";
import './Question.css'

interface Option {
  value: string,
  label: string
}

interface QuestionProps {
    question: string,
    options: Option[],
    value: Option | null; // Can be Option or null if no selection
    onChange: (option: Option | null) => void; // Function that takes Option or null
    disabled?: boolean; // Add this prop to control disabling the Select component
}

const Question: React.FC<QuestionProps> = ({ question, options, value, onChange, disabled }) => {
    console.log(disabled)
    return (
        <div>
            <p className="question">{question}</p>
            {/* Render the Select dropdown only if options are available */}
            {disabled && options && options.length > 0 ? (
                <Select
                    value={value}
                    onChange={onChange}
                    options={options}
                />
            ) : null}
        </div>
    );
};



export default Question;