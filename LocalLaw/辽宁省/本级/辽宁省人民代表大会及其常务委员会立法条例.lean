import Std

/- 《辽宁省人民代表大会及其常务委员会立法条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-11-17，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会及其常务委员会立法条例»

/- 原文
第五十一条　报请省人民代表大会常务委员会批准的地方性法规、自治条例、单行条例，应当在常务委员会会议举行十五日前，向常务委员会提交报请批准的书面报告，并附地方性法规、自治条例和单行条例文本及其说明以及法律依据等有关材料。
-/

/- 批准报请的材料和提交期限。向省人大常委会书面报请批准时，检查距会议的天数及法定材料。 -/
def approvalFiling (daysBefore : Nat) (writtenReport text explanation basisMaterials : Bool) : Prop :=
  15 ≤ daysBefore ∧ writtenReport = true ∧ text = true ∧ explanation = true ∧ basisMaterials = true

theorem completeApprovalFiling {daysBefore : Nat} {report text explanation basis : Bool}
    (h : approvalFiling daysBefore report text explanation basis) :
    15 ≤ daysBefore ∧ explanation = true ∧ basis = true :=
  ⟨h.1, h.2.2.2.1, h.2.2.2.2⟩

example : approvalFiling 15 true true true true := by
  unfold approvalFiling
  decide
example : ¬ approvalFiling 14 true true true true := by
  unfold approvalFiling
  decide
example : ¬ approvalFiling 15 true true false true := by
  unfold approvalFiling
  decide

/- 原文
第八十四条　交付省人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得省人民代表大会通过的法规案，应当提请省人民代表大会审议决定。
-/

/- 表决未通过后的重新提出与审议机关。对全体会议表决未获通过的法规案，模型提案人认为有必要且依照法定程序重新提出的情形，并区分未通过的机关。 -/
inductive PriorVoteBody where
  | assembly
  | standingCommittee
  deriving DecidableEq

def canResubmit (failed necessary lawfulProcedure : Bool) : Prop :=
  failed = true ∧ necessary = true ∧ lawfulProcedure = true

def mustReturnToAssembly (body : PriorVoteBody) (failed necessary lawfulProcedure : Bool) : Prop :=
  canResubmit failed necessary lawfulProcedure ∧ body = .assembly

theorem assemblyReconsiderationRequired {failed necessary lawfulProcedure : Bool}
    (h : canResubmit failed necessary lawfulProcedure) :
    mustReturnToAssembly .assembly failed necessary lawfulProcedure :=
  ⟨h, rfl⟩

example : mustReturnToAssembly .assembly true true true := by
  unfold mustReturnToAssembly canResubmit
  decide
example : ¬ mustReturnToAssembly .standingCommittee true true true := by
  unfold mustReturnToAssembly canResubmit
  decide
example : ¬ canResubmit true true false := by
  unfold canResubmit
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会及其常务委员会立法条例»
