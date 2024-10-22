import {appConfig} from "./ConfigService";
import {TextDTO} from "../dtos/TextDTO";
import {InitialQuestionDTO} from "../dtos/InitialQuestionDTO";
import {QuestionType} from "../components/question/types/QuestionType";
import {PerguntaType} from "../components/question/types/PerguntaType";
import {SugestaoType} from "../components/question/types/SugestaoType";
import {ConclusaoType} from "../components/question/types/ConclusaoType";

// Requests known problems
export const fetchInitialQuestion = async (api: string) :Promise<InitialQuestionDTO> => {
  const baseURL = getBaseURL(api);
  const response = await fetch(`${baseURL}/Start`);

  if (!response.ok) {
    throw new Error('Network response was not ok');
  }

  // Wait for the JSON to be fully parsed
  return await response.json();
};

// Requests the first question
export const fetchNextQuestion = async (api: string, question: string | undefined, option: string | undefined, type: string = 'pergunta') : Promise<TextDTO> => {
  const baseURL = getBaseURL(api);
  const paramenter = getParamenter(type, question, option);
  const action = `action=${paramenter}`;
  const response = await fetch(`${baseURL}/DiagnoseAndSolve?${action}`);

  if (!response.ok) {
    throw new Error('Network response was not ok');
  }

  // Wait for the JSON to be fully parsed
  return await response.json();
};

export const getQuestionType = (type: string | undefined): QuestionType => {
  switch (type) {
    case 'pergunta':
      return new PerguntaType();
    case 'sugestao':
      return new SugestaoType();
    case 'conclusao':
      return new ConclusaoType();
    default:
      throw new Error('Unknown question type');
  }
};

const getBaseURL = (api: string) : string => {
  if (api == "Prolog") return <string>appConfig.PrologApi;
  else return <string>appConfig.DroolsApi;
}

const getParamenter = (type: string, question: string | undefined, option: string | undefined) : string => {
  switch (type) {
    case 'sugestao':
      return `sugestao_ack("${question}")`;
    case 'pergunta':
      return `resposta("${question}","${option}")`;
    default:
      return ''
  }
}
