import {appConfig} from "./ConfigService";
import {TextDTO} from "../dtos/TextDTO";
import {KnownProblemsDTO} from "../dtos/KnownProblemsDTO";

// Requests known problems
export const fetchKnownProblems = async () :Promise<KnownProblemsDTO> => {
  const response = await fetch(`${appConfig.PrologApi}/api/v1/RAIP/KnownProblems`);

  if (!response.ok) {
    throw new Error('Network response was not ok');
  }

  // Wait for the JSON to be fully parsed
  return await response.json();
};

// Requests the first question
export const fetchInitialQuestion = async (problem: string) : Promise<TextDTO> => {
  const response = await fetch(`${appConfig.PrologApi}/api/v1/RAIP/Start?problem=${problem}`);

  if (!response.ok) {
    throw new Error('Network response was not ok');
  }

  // Wait for the JSON to be fully parsed
  return await response.json();
};

// Requests the next question
export const fetchNextQuestion = async (topic: string, answer: string) : Promise<TextDTO> => {
  const response = await fetch(`${appConfig.PrologApi}/api/v1/RAIP/Next?topic=${topic}&answer=${answer}`);

  if (!response.ok) {
    throw new Error('Network response was not ok');
  }

  // Wait for the JSON to be fully parsed
  return await response.json();
};

