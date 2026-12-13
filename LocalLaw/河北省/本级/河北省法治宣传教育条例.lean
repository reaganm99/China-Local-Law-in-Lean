import Std

/- 《河北省法治宣传教育条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
-/

namespace LocalLaw.«河北省».«本级».«河北省法治宣传教育条例»

/- 原文
第四十四条　县级以上人民政府司法行政部门未依法履行法治宣传教育工作职责的，由本级人民政府或者上级司法行政部门责令限期改正；逾期未改正的，予以通报批评；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分。
-/

/- 司法行政部门未依法履职的处理。县级以上人民政府司法行政部门未依法履职的，由本级人民政府或上级司法行政部门责令限期改正；逾期未改正应予通报批评。 -/
inductive RectificationAuthority where
  | sameLevelGovernment | higherJusticeDepartment | other
  deriving DecidableEq

def rectificationOrderAuthorized (coveredJusticeDepartment failedDuty : Bool)
    (authority : RectificationAuthority) : Bool :=
  coveredJusticeDepartment && failedDuty &&
    (decide (authority = .sameLevelGovernment) ||
      decide (authority = .higherJusticeDepartment))

def criticismRequired (coveredJusticeDepartment failedDuty overdueUncorrected : Bool) :
    Bool :=
  coveredJusticeDepartment && failedDuty && overdueUncorrected

theorem CriticismRequiresUncorrectedAfterDeadline (overdueUncorrected : Bool) :
    criticismRequired true true overdueUncorrected = overdueUncorrected := by
  simp [criticismRequired]

example : rectificationOrderAuthorized true true .higherJusticeDepartment = true := by decide
example : rectificationOrderAuthorized true true .other = false := by decide
example : criticismRequired true true false = false := by decide

/- 原文
第四十五条　县级以上人民政府司法行政部门发现同级负有法治宣传教育职责的部门、单位，未依法履行法治宣传教育工作职责的，及时发出普法提示。普法提示应当明确问题事实、法律依据、整改要求和反馈时限等内容。
有关部门、单位收到普法提示后应当及时采取改进措施并反馈相关情况。未及时采取改进措施的，予以通报批评；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分。
-/

/- 普法提示的触发与明确事项。县级以上司法行政部门发现同级有职责的部门或单位未依法履职时，应及时提示，提示应明确问题事实、法律依据、整改要求和反馈时限等事项。 -/
def reminderRequired (coveredJusticeDepartment sameLevel dutyAssigned nonperformanceFound :
    Bool) : Bool :=
  coveredJusticeDepartment && sameLevel && dutyAssigned && nonperformanceFound

def reminderHasListedItems (facts legalBasis correctionRequirements feedbackLimit : Bool) :
    Bool :=
  facts && legalBasis && correctionRequirements && feedbackLimit

theorem MissingFeedbackLimitLeavesReminderIncomplete (facts legalBasis correctionRequirements :
    Bool) :
    reminderHasListedItems facts legalBasis correctionRequirements false = false := by
  simp [reminderHasListedItems]

example : reminderRequired true true true true = true := by decide
example : reminderRequired true false true true = false := by decide
example : reminderHasListedItems true true true true = true := by decide

end LocalLaw.«河北省».«本级».«河北省法治宣传教育条例»
