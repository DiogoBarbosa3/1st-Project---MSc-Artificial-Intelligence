import {appConfig} from "./ConfigService";
import {TextDTO} from "../dtos/TextDTO";
import {KnownProblemsDTO} from "../dtos/KnownProblemsDTO";

// Requests known problems
export const fetchKnownProblems = async (api: string) :Promise<KnownProblemsDTO> => {
  const baseURL = getBaseURL(api);
  const response = await fetch(`${baseURL}/api/v1/RAIP/KnownProblems`);

  if (!response.ok) {
    throw new Error('Network response was not ok');
  }

  // Wait for the JSON to be fully parsed
  return await response.json();
};

// Requests the first question
export const fetchInitialQuestion = async (api: string, problem: string) : Promise<TextDTO> => {
  const baseURL = getBaseURL(api);
  const response = await fetch(`${baseURL}/api/v1/RAIP/Start?problem=${problem}`);

  if (!response.ok) {
    throw new Error('Network response was not ok');
  }

  // Wait for the JSON to be fully parsed
  return await response.json();
};

// Requests the next question
export const fetchNextQuestion = async (api: string, topic: string, answer: string) : Promise<TextDTO> => {
  const baseURL = getBaseURL(api);
  const response = await fetch(`${baseURL}/api/v1/RAIP/Next?topic=${topic}&answer=${answer}`);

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

