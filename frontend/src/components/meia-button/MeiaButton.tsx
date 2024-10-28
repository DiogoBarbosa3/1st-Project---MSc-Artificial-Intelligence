import React from "react";
import './MeiaButton.css'

interface MeiaButtonProps {
  text: string,
  onClick: () => void
}

const MeiaButton: React.FC<MeiaButtonProps> = ({text, onClick}) => {
  return (
    <button className={"meia-button"} onClick={onClick}>
      {text}
    </button>
  );
}

export default MeiaButton