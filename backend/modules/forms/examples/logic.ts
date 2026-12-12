// Reference: branching ("if the answer to Q2 is 'No', skip to Q5"). Rules are data, evaluated the same way
// in the browser (to choose the next question) and on the server (to know which questions were shown).
import type { AnswerValue } from './questions';

export type Condition =
  | { questionId: string; operator: 'equals' | 'not_equals'; value: string | number }
  | { questionId: string; operator: 'includes'; value: string }                   // multiple choice contains option
  | { questionId: string; operator: 'greater_than' | 'less_than'; value: number }
  | { questionId: string; operator: 'is_answered' | 'is_skipped' };

export interface LogicRule {
  fromQuestionId: string;         // evaluated after this question
  when: { match: 'all' | 'any'; conditions: Condition[] };
  jumpTo: string | 'end';
}

export function evaluate(condition: Condition, answers: Record<string, AnswerValue | undefined>): boolean {
  const answer = answers[condition.questionId];
  const scalar = typeof answer === 'object' && answer !== null && !Array.isArray(answer) ? answer.optionId ?? answer.other : answer;
  switch (condition.operator) {
    case 'is_answered':
      return answer !== undefined;
    case 'is_skipped':
      return answer === undefined;
    case 'equals':
      return scalar === condition.value;
    case 'not_equals':
      return scalar !== condition.value;
    case 'includes':
      return Array.isArray(answer) && answer.includes(condition.value);
    case 'greater_than':
      return typeof scalar === 'number' && scalar > condition.value;
    case 'less_than':
      return typeof scalar === 'number' && scalar < condition.value;
  }
}

/** The next question after `currentId`: the first matching rule wins; otherwise the next in order. */
export function nextQuestion(order: string[], rules: LogicRule[], currentId: string, answers: Record<string, AnswerValue | undefined>): string | 'end' {
  for (const rule of rules.filter((candidate) => candidate.fromQuestionId === currentId)) {
    const results = rule.when.conditions.map((condition) => evaluate(condition, answers));
    if (rule.when.match === 'all' ? results.every(Boolean) : results.some(Boolean)) return rule.jumpTo;
  }
  const index = order.indexOf(currentId);
  return index >= 0 && index < order.length - 1 ? order[index + 1] : 'end';
}

/** Replays the path from the first question with the given answers: the questions the respondent saw. */
export function visiblePath(order: string[], rules: LogicRule[], answers: Record<string, AnswerValue | undefined>): string[] {
  const path: string[] = [];
  let current: string | 'end' = order[0] ?? 'end';
  while (current !== 'end' && !path.includes(current)) {
    path.push(current);
    current = nextQuestion(order, rules, current, answers);
  }
  return path;
}

/** Editor check: jumps may only go forward, so every form ends and no question is unreachable by mistake. */
export function checkRules(order: string[], rules: LogicRule[]): string[] {
  const problems: string[] = [];
  for (const rule of rules) {
    const from = order.indexOf(rule.fromQuestionId);
    const to = rule.jumpTo === 'end' ? order.length : order.indexOf(rule.jumpTo);
    if (from < 0 || to < 0) problems.push(`A rule refers to a question that no longer exists.`);
    else if (to <= from) problems.push(`"${rule.fromQuestionId}" jumps backwards to "${rule.jumpTo}". Jumps can only go forward.`);
    for (const condition of rule.when.conditions) {
      if (order.indexOf(condition.questionId) > from) problems.push(`A rule after "${rule.fromQuestionId}" uses a later question.`);
    }
  }
  return problems;
}
