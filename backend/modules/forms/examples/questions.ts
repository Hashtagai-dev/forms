// Reference: a form is a list of typed questions. The same definition renders the form, validates answers
// on the server, and labels the results - so they always agree.
import { z } from 'zod';

interface Base { id: string; title: string; required: boolean }

export type Question =
  | (Base & { type: 'short_text'; maxLength?: number })
  | (Base & { type: 'long_text'; maxLength?: number })
  | (Base & { type: 'email' })
  | (Base & { type: 'number'; min?: number; max?: number })
  | (Base & { type: 'single_choice'; options: { id: string; label: string }[]; allowOther?: boolean })
  | (Base & { type: 'multiple_choice'; options: { id: string; label: string }[]; minSelected?: number; maxSelected?: number })
  | (Base & { type: 'rating'; scale: 5 | 10 })
  | (Base & { type: 'nps' })
  | (Base & { type: 'date' })
  | (Base & { type: 'file'; maxFiles: number; accept: string[] })
  | (Base & { type: 'statement' });                 // text only, no answer

export type AnswerValue = string | number | string[] | { optionId?: string; other?: string };

function answerSchema(question: Question): z.ZodTypeAny {
  switch (question.type) {
    case 'short_text':
      return z.string().trim().min(1).max(question.maxLength ?? 500);
    case 'long_text':
      return z.string().trim().min(1).max(question.maxLength ?? 10_000);
    case 'email':
      return z.string().trim().toLowerCase().email();
    case 'number': {
      let schema = z.number().finite();
      if (question.min !== undefined) schema = schema.min(question.min);
      if (question.max !== undefined) schema = schema.max(question.max);
      return schema;
    }
    case 'single_choice': {
      const ids = question.options.map((option) => option.id) as [string, ...string[]];
      const choice = z.object({ optionId: z.enum(ids) }).strict();
      return question.allowOther ? z.union([choice, z.object({ other: z.string().trim().min(1).max(500) }).strict()]) : choice;
    }
    case 'multiple_choice': {
      const ids = question.options.map((option) => option.id) as [string, ...string[]];
      return z
        .array(z.enum(ids))
        .min(question.minSelected ?? 1)
        .max(question.maxSelected ?? ids.length)
        .refine((selected) => new Set(selected).size === selected.length, 'Each option once');
    }
    case 'rating':
      return z.number().int().min(1).max(question.scale);
    case 'nps':
      return z.number().int().min(0).max(10);
    case 'date':
      return z.string().regex(/^\d{4}-\d{2}-\d{2}$/);
    case 'file':
      return z.array(z.string().uuid()).min(1).max(question.maxFiles); // ids of uploads already checked by the server
    case 'statement':
      return z.never();
  }
}

export interface AnswerError { questionId: string; message: string }

/**
 * Validates the answers of the questions the respondent actually saw (`visible` comes from the logic),
 * so a hidden required question never blocks submission, and answers to hidden questions are dropped.
 */
export function validateAnswers(
  questions: Question[],
  visible: Set<string>,
  answers: Record<string, unknown>,
): { values: Record<string, AnswerValue>; errors: AnswerError[] } {
  const values: Record<string, AnswerValue> = {};
  const errors: AnswerError[] = [];

  for (const question of questions) {
    if (question.type === 'statement' || !visible.has(question.id)) continue;
    const raw = answers[question.id];
    const isEmpty = raw === undefined || raw === null || raw === '' || (Array.isArray(raw) && raw.length === 0);

    if (isEmpty) {
      if (question.required) errors.push({ questionId: question.id, message: 'This question is required' });
      continue;
    }
    const result = answerSchema(question).safeParse(raw);
    if (result.success) values[question.id] = result.data as AnswerValue;
    else errors.push({ questionId: question.id, message: result.error.issues[0]?.message ?? 'Invalid answer' });
  }
  return { values, errors };
}
