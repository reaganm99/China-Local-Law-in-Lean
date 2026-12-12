import Std

/-
《北京市集体合同条例》 · 2005年7月22日通过，2005年11月1日起施行
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
-/

namespace LocalLaw.«北京市».«集体合同»

/- 原文
第十条　用人单位和职工一方可以委托本单位以外的有关专业人员作为本方协商代表参加协商，委托人数不得超过本方协商代表的三分之一。

首席代表不得由非本单位人员担任。
-/

-- 外聘人员的专业资格由调用方先核实。
@[reducible]
def delegationComposition (total external : Nat) (chiefInternal : Bool) : Prop :=
  0 < total ∧ 3 * external ≤ total ∧ chiefInternal = true

theorem externalDelegatesRequireInternalChief {total external : Nat} {chiefInternal : Bool}
    (h : delegationComposition total external chiefInternal) :
    chiefInternal = true ∧ external ≤ total / 3 := by
  obtain ⟨_, cap, chief⟩ := h
  exact ⟨chief, by omega⟩

example : delegationComposition 6 2 true := by decide
example : ¬ delegationComposition 5 2 true := by decide
example : ¬ delegationComposition 6 2 false := by decide

/- 原文
第十七条　职工一方的协商代表履行协商代表职责期间，用人单位不得随意变更职工协商代表的工作岗位。因工作需要确需变更协商代表的工作岗位，应当事先征求本单位工会的意见，并征得职工本人同意。
-/

-- 限于本单位职工一方的协商代表履职期间变更岗位。
@[reducible]
def reassignmentMeetsArticle (workNecessity priorUnionConsultation employeeConsent : Bool) : Prop :=
  workNecessity = true ∧ priorUnionConsultation = true ∧ employeeConsent = true

theorem reassignmentNeedsConsultationAndConsent (consulted consent : Bool) :
    reassignmentMeetsArticle true consulted consent ↔
      consulted = true ∧ consent = true := by
  simp [reassignmentMeetsArticle]

example : reassignmentMeetsArticle true true true := by decide
example : ¬ reassignmentMeetsArticle true true false := by decide
example : ¬ reassignmentMeetsArticle true false true := by decide

/- 原文
第十八条　职工一方的协商代表在履行协商代表职责期间，劳动合同期限届满，协商代表本人要求顺延劳动合同期限的，用人单位应当将其劳动合同期限顺延至完成履行协商代表职责之时。
-/

-- 限于职工一方的协商代表，届满事实以其履职状态为准。
@[reducible]
def mustExtendUntilDutiesComplete (expiryDuringDuties requestedByRepresentative : Bool) : Prop :=
  expiryDuringDuties = true ∧ requestedByRepresentative = true

theorem requestTriggersExtensionDuringDuties (expiryDuringDuties : Bool) :
    mustExtendUntilDutiesComplete expiryDuringDuties true ↔ expiryDuringDuties = true := by
  simp [mustExtendUntilDutiesComplete]

example : mustExtendUntilDutiesComplete true true := by decide
example : ¬ mustExtendUntilDutiesComplete true false := by decide
example : ¬ mustExtendUntilDutiesComplete false true := by decide

/- 原文
第十九条　职工一方协商代表在履行协商代表职责期间，用人单位不得解除其劳动合同，但有下列情形的除外：

（一）严重违反劳动纪律或者用人单位依法制定的规章制度的；

（二）严重失职、营私舞弊，对用人单位利益造成重大损害的；

（三）被依法追究刑事责任的。
-/

-- 适用于履职中的职工方代表。这里只判断第十九条的禁止及例外。
@[reducible]
def terminationBarred
    (seriousRulesBreach seriousDerelictionOrMalpractice majorHarm criminalLiability : Bool) :
    Prop :=
  ¬ (seriousRulesBreach = true ∨
    (seriousDerelictionOrMalpractice = true ∧ majorHarm = true) ∨ criminalLiability = true)

theorem misconductWithoutMajorHarmKeepsProtection :
    terminationBarred false true false false := by decide

example : terminationBarred false false false false := by decide
example : ¬ terminationBarred false true true false := by decide
example : ¬ terminationBarred false false false true := by decide

end LocalLaw.«北京市».«集体合同»
