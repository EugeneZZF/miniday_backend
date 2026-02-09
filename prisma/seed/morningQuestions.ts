import { DayBlock, QuestionType } from "generated/prisma/enums";

export const morningQuestions = [
  {
    key: "mood",
    block: DayBlock.MORNING,
    text: "Какое у тебя настроение с утра?",
    type: QuestionType.SCALE,
    meta: { min: 1, max: 10 },
  },
  {
    key: "sleep_quality",
    block: DayBlock.MORNING,
    text: "Качество сна",
    type: QuestionType.SCALE,
    meta: { min: 1, max: 5 },
  },
  {
    key: "first_thought",
    block: DayBlock.MORNING,
    text: "Что первое пришло тебе в голову после пробуждения?",
    type: QuestionType.TEXT,
  },
  {
    key: "main_focus",
    block: DayBlock.MORNING,
    text: "На чем ты хочешь сосредоточиться сегодня?",
    type: QuestionType.TEXT,
  },
  {
    key: "water_intake",
    block: DayBlock.MORNING,
    text: "Сколько воды ты выпил?",
    type: QuestionType.NUMBER,
    meta: { unit: "ml" },
  },
];
