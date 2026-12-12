import Std

/- 《福建省人民代表大会常务委员会关于福建省人民代表大会常务委员会平潭综合实验区工作委员会的若干规定》
福建省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fe8e7f3fba
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe8e7f3fba
-/

namespace LocalLaw.«福建省».«本级».«福建省人民代表大会常务委员会关于福建省人民代表大会常务委员会平潭综合实验区工作委员会的若干规定»

/- 原文
第四条　实验区人大工委由主任、副主任、委员组成。
实验区人大工委主任、副主任由省人大常委会主任会议提请省人大常委会任免。委员由实验区人大工委任免，并报省人大常委会备案。
实验区人大工委主任、副主任、委员不得担任国家行政机关、审判机关或者检察机关的职务。
-/

/- 工委成员任职及任免。主任、副主任、委员均不得兼任国家行政机关、审判机关或者检察机关职务。任免程序按职务区分。 -/
inductive MemberRole where
  | director
  | deputy
  | member

def memberOfficeCompatible (administrative judicial procuratorial : Bool) : Bool :=
  !(administrative || judicial || procuratorial)

theorem member_office_compatibility (a j p : Bool) :
    memberOfficeCompatible a j p = true ↔ a = false ∧ j = false ∧ p = false := by
  cases a <;> cases j <;> cases p <;> decide

def appointmentProcedureMet (role : MemberRole)
    (submitted standingDecision committeeDecision filed : Bool) : Bool :=
  match role with
  | .director | .deputy => submitted && standingDecision
  | .member => committeeDecision && filed

theorem missing_filing_fails_for_member (submitted standingDecision committeeDecision : Bool) :
    appointmentProcedureMet .member submitted standingDecision committeeDecision false = false := by
  simp [appointmentProcedureMet]

example : memberOfficeCompatible false false false = true := by decide
example : memberOfficeCompatible false true false = false := by decide
example : appointmentProcedureMet .deputy true true false false = true := by decide
example : appointmentProcedureMet .director false true true true = false := by decide
example : appointmentProcedureMet .member false false true true = true := by decide
example : appointmentProcedureMet .member true true true false = false := by decide

/- 原文
第五条　实验区人大工委讨论决定有关事项，实行民主集中制原则。
实验区人大工委会议由主任召集，也可以由主任委托副主任召集。
-/

/- 实验区人大工委会议召集。主任可召集会议，副主任须受主任委托才可召集会议。 -/
inductive Convener where
  | director
  | deputy
  | other

def mayConvene (convener : Convener) (entrustedByDirector : Bool) : Bool :=
  match convener with
  | .director => true
  | .deputy => entrustedByDirector
  | .other => false

theorem deputy_convenes_if_entrusted (entrusted : Bool) :
    mayConvene .deputy entrusted = true ↔ entrusted = true := by
  rfl

example : mayConvene .director false = true := by decide
example : mayConvene .deputy true = true := by decide
example : mayConvene .deputy false = false := by decide
example : mayConvene .other true = false := by decide

end LocalLaw.«福建省».«本级».«福建省人民代表大会常务委员会关于福建省人民代表大会常务委员会平潭综合实验区工作委员会的若干规定»
