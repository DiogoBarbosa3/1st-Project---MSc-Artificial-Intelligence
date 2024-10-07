import React from "react";
import './Answer.css'

interface AnswerProps {
  answer: string | undefined
}

const Answer: React.FC<AnswerProps> = ({answer}) => {
  return (
    <div className="answer">
      <p>{answer}</p>
    </div>
  )
}

export default Answer;