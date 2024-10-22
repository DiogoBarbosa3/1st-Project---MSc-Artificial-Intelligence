import {Option} from "./Option";

export interface ConversationStep {
    question: string;
    options: Option[];
    type: string;
}