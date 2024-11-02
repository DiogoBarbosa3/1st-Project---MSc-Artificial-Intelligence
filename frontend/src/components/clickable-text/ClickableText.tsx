import React from "react";
import './ClickableText.css'

interface ClickableTextProps {
  onClick: () => void;
}

const ClickableText: React.FC<ClickableTextProps> = ({ onClick }) => (
  <span onClick={onClick} className={"clickable-text"}>
    ℹ️
  </span>
);

export default ClickableText;