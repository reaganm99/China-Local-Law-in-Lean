import Std

/- 《丹东市人民代表大会议事规则》
丹东市人民代表大会常务委员会 · 索引公布日 2026-04-15，施行日 2026-04-15
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市人民代表大会议事规则»

/- 原文
第四十四条　候选人的提名应当以书面形式提出，提名人应当如实介绍所提名的候选人的情况，并对代表提出的问题作必要的说明。
-/

/- 候选人提名形式及提名人说明义务。须书面提名、如实介绍，并就需要说明的代表提问作必要说明 -/
def nominationProcedure (written truthful questionsNeedExplanation explained : Bool) : Bool :=
  written && truthful && (!questionsNeedExplanation || explained)

theorem questionsRequireExplanation (written truthful explained : Bool)
    (h : nominationProcedure written truthful true explained = true) : explained = true := by
  simp [nominationProcedure, Bool.and_eq_true] at h
  exact h.2

example : nominationProcedure true true false false = true := by decide
example : nominationProcedure true true true false = false := by decide

/- 原文
第四十八条　市人民代表大会选举的具体办法，由主席团提出，交由各代表团讨论，大会全体会议通过。
-/

/- 大会选举具体办法的办理步骤。主席团提出后交各代表团讨论，再由大会全体会议通过 -/
def electionMethodProcedure (proposalStep discussionStep adoptionStep : Nat) : Bool :=
  decide (proposalStep < discussionStep ∧ discussionStep < adoptionStep)

theorem discussionPrecedesAdoption (proposal discussion adoption : Nat)
    (h : electionMethodProcedure proposal discussion adoption = true) :
    discussion < adoption := by
  simp [electionMethodProcedure] at h
  exact h.2

example : electionMethodProcedure 1 2 3 = true := by decide
example : electionMethodProcedure 1 3 2 = false := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市人民代表大会议事规则»
