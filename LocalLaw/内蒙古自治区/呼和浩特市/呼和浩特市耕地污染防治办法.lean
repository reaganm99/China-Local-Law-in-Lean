import Std

/- 《呼和浩特市耕地污染防治办法》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市耕地污染防治办法»

/- 原文
第九条　按照要求，市人民政府农业农村主管部门至少每五年开展一次耕地质量等级评价。
-/

/- 耕地质量等级评价频次。以完整年度间隔表示评价频次上限。 -/
def timelyAssessment (elapsedYears : Nat) : Prop := elapsedYears ≤ 5

theorem assessmentLateAfterFiveYears (elapsedYears : Nat) (late : 5 < elapsedYears) :
    ¬ timelyAssessment elapsedYears :=
  Nat.not_le_of_gt late

example : timelyAssessment 5 := by unfold timelyAssessment; decide
example : ¬ timelyAssessment 6 := by unfold timelyAssessment; decide

/- 原文
第二十二条　按照“谁污染，谁治理”原则，造成耕地污染的单位或者个人应当承担治理与修复的主体责任；污染责任人无法认定的，耕地使用权人应当实施修复。
任何组织和个人对污染耕地的行为，均有向负有耕地污染防治监督管理职责的部门报告或者举报的权利。
-/

/- 治理与修复责任主体。在污染责任主体可认定时由其承担治理与修复主体责任，否则由耕地使用权人实施修复。 -/
inductive RemediationDuty where
  | cleanupAndRestoration (polluter : Nat)
  | restoration (useRightHolder : Nat)
  deriving DecidableEq

def remediationDuty (polluter : Option Nat) (useRightHolder : Nat) : RemediationDuty :=
  match polluter with
  | some identified => .cleanupAndRestoration identified
  | none => .restoration useRightHolder

theorem identifiedPolluterHasPrimaryDuty (polluter useRightHolder : Nat) :
    remediationDuty (some polluter) useRightHolder = .cleanupAndRestoration polluter ∧
    remediationDuty (some polluter) useRightHolder ≠ .restoration useRightHolder := by
  constructor
  · rfl
  · intro differentDuties
    cases differentDuties

example : remediationDuty none 2 = .restoration 2 := by decide
example : remediationDuty (some 1) 2 ≠ .restoration 2 := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市耕地污染防治办法»
