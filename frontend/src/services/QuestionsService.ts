import {appConfig} from "./ConfigService";
import {TextDTO} from "../dtos/TextDTO";
import {InitialQuestionDTO} from "../dtos/InitialQuestionDTO";

// Requests known problems
export const fetchInitialQuestion = async (api: string) :Promise<InitialQuestionDTO> => {
  const baseURL = getBaseURL(api);
  const response = await fetch(`${baseURL}/api/v1/RAIP/Start`);

  if (!response.ok) {
    throw new Error('Network response was not ok');
  }

  // Wait for the JSON to be fully parsed
  return await response.json();
};

// Requests the first question
export const fetchNextQuestion = async (api: string, question: string, option: string) : Promise<TextDTO> => {
  const baseURL = getBaseURL(api);
  const answer = `resposta("${question}","${option}")`
  const response = await fetch(`${baseURL}/api/v1/RAIP/DiagnoseAndSolve?answer=${answer}`);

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

