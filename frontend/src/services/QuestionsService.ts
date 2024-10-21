import {appConfig} from "./ConfigService";
import {TextDTO} from "../dtos/TextDTO";
import {InitialQuestionDTO} from "../dtos/InitialQuestionDTO";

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
export const fetchNextQuestion = async (api: string, question: string, option: string, type: string = 'pergunta') : Promise<TextDTO> => {
  console.log(type);
  const baseURL = getBaseURL(api);
  const parameter = getParamenter(type);
  const action = `action=${parameter}("${question}","${option}")`
  console.log(parameter);
  console.log(action);
  const response = await fetch(`${baseURL}/DiagnoseAndSolve?${action}`);

  if (!response.ok) {
    throw new Error('Network response was not ok');
  }

  // Wait for the JSON to be fully parsed
  return await response.json();
};

const getBaseURL = (api: string) : string => {
  if (api == "Prolog") return <string>appConfig.PrologApi;
  else return <string>appConfig.DroolsApi;
}

const getParamenter = (type: string) : string => {
  switch (type) {
    case 'sugestao':
      return 'sugestao_ack'
    case 'pergunta':
      return 'resposta'
    default:
      return ''
  }
}
