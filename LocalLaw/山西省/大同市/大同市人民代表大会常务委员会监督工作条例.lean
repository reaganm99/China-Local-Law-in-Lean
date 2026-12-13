import Std

/- 《大同市人民代表大会常务委员会监督工作条例》
大同市人民代表大会常务委员会 · 索引公布日 2014-11-28，施行日 2014-11-28
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
-/

namespace LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会监督工作条例»

/- 原文
第六十二条　提质询案的市人民代表大会常务委员会组成人员半数以上对答复不满意的，可以提出要求，经主任会议决定，由受质询机关再作答复。
质询案在受质询机关答复以前，提案人要求撤回的，该质询案即行终止。
-/

/- 质询案再次答复及撤回。提案委员中至少半数不满意时可以提出要求，经主任会议决定由受质询机关再答复。答复前提案人要求撤回的，质询案终止。 -/
def requiresRepeatReply (proposers dissatisfied : Nat) (request decision : Bool) : Prop :=
  0 < proposers ∧ dissatisfied ≤ proposers ∧ proposers ≤ 2 * dissatisfied ∧
    request = true ∧ decision = true

def endsInquiry (answered withdrawalRequested : Bool) : Prop :=
  answered = false ∧ withdrawalRequested = true

theorem repeatReply_requires_threshold (proposers dissatisfied : Nat) (request decision : Bool)
    (h : requiresRepeatReply proposers dissatisfied request decision) :
    proposers ≤ 2 * dissatisfied ∧ decision = true :=
  ⟨h.2.2.1, h.2.2.2.2⟩

example : requiresRepeatReply 4 2 true true := by
  unfold requiresRepeatReply
  decide

example : ¬ requiresRepeatReply 5 2 true true := by
  unfold requiresRepeatReply
  decide

example : ¬ requiresRepeatReply 4 2 true false := by
  unfold requiresRepeatReply
  decide

example : endsInquiry false true := by
  unfold endsInquiry
  decide

example : ¬ endsInquiry true true := by
  unfold endsInquiry
  decide

/- 原文
第六十四条　市人民代表大会常务委员会主任会议，可以向市人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
五分之一以上的常务委员会组成人员书面联名可以向市人民代表大会常务委员会提议组织关于特定问题的调查委员会，由主任会议提请常务委员会审议，或者先交有关的专门委员会审议、提出报告，再决定提请常务委员会审议。
-/

/- 组织特定问题调查委员会的提议主体。主任会议可以提议。常务委员会组成人员达到五分之一时可以书面联名提议。 -/
def mayProposeInvestigation (members signatories : Nat) (directors written : Bool) : Prop :=
  directors = true ∨
    (written = true ∧ 0 < members ∧ signatories ≤ members ∧ members ≤ 5 * signatories)

theorem memberProposal_conditions (members signatories : Nat) (written : Bool) :
    mayProposeInvestigation members signatories false written ↔
      written = true ∧ 0 < members ∧ signatories ≤ members ∧
        members ≤ 5 * signatories := by
  simp [mayProposeInvestigation]

example : mayProposeInvestigation 10 2 false true := by
  unfold mayProposeInvestigation
  decide

example : ¬ mayProposeInvestigation 11 2 false true := by
  unfold mayProposeInvestigation
  decide

example : ¬ mayProposeInvestigation 10 2 false false := by
  unfold mayProposeInvestigation
  decide

example : mayProposeInvestigation 10 0 true false := by
  unfold mayProposeInvestigation
  decide

end LocalLaw.«山西省».«大同市».«大同市人民代表大会常务委员会监督工作条例»
