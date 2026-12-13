import Std

/- 《保定市禁牧条例》
保定市人民代表大会常务委员会 · 索引公布日 2020-04-08，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
-/

namespace LocalLaw.«河北省».«保定市».«保定市禁牧条例»

/- 原文
第六条　任何单位和个人对违反本条例规定的行为均有权投诉和举报，市、县级人民政府自然资源主管部门或者乡（镇）人民政府应当及时处理，并将调查处理结果告知当事人。
对投诉和举报人的相关信息应当保密，保护其合法权益。
-/

/- 投诉举报权及个人信息保护。单位或个人可就违反条例的行为投诉或举报，条文规定的受理机关须及时处理、告知当事人调查处理结果，并对投诉举报人相关信息保密 -/
inductive GrazingSubmission where
  | complaint
  | report
  | other
  deriving DecidableEq

inductive GrazingReceiver where
  | cityOrCountyNaturalResources
  | townshipGovernment
  | other
  deriving DecidableEq

def hasGrazingSubmissionRight (violation : Bool) (submission : GrazingSubmission) : Bool :=
  violation && (decide (submission = .complaint) || decide (submission = .report))

def mustHandleNotifyAndProtect (violation : Bool) (submission : GrazingSubmission)
    (receiver : GrazingReceiver) : Bool :=
  hasGrazingSubmissionRight violation submission &&
    (decide (receiver = .cityOrCountyNaturalResources) ||
      decide (receiver = .townshipGovernment))

theorem complaintAndReportTriggerSameDuties (receiver : GrazingReceiver)
    (h : receiver = .cityOrCountyNaturalResources ∨ receiver = .townshipGovernment) :
    mustHandleNotifyAndProtect true .complaint receiver = true ∧
    mustHandleNotifyAndProtect true .report receiver = true := by
  rcases h with rfl | rfl <;> decide

example : mustHandleNotifyAndProtect true .report .townshipGovernment = true := by decide
example : mustHandleNotifyAndProtect true .report .other = false := by decide

/- 原文
第十六条　被列入禁牧范围的土地的所有权人、使用权人及经营权人，均应当服从人民政府的禁牧决定、配合人民政府的禁牧措施。
-/

/- 禁牧土地权利人的义务。纳入禁牧范围土地的所有权人、使用权人和经营权人均须服从禁牧决定并配合禁牧措施 -/
inductive LandRight where
  | ownership
  | use
  | operation
  | other
  deriving DecidableEq

def mustComplyAndCooperate (withinGrazingBan : Bool) (right : LandRight) : Bool :=
  withinGrazingBan &&
    (decide (right = .ownership) || decide (right = .use) || decide (right = .operation))

theorem allLandRightHoldersMustComply :
    mustComplyAndCooperate true .ownership = true ∧
    mustComplyAndCooperate true .use = true ∧
    mustComplyAndCooperate true .operation = true := by decide

example : mustComplyAndCooperate true .operation = true := by decide
example : mustComplyAndCooperate false .ownership = false := by decide

end LocalLaw.«河北省».«保定市».«保定市禁牧条例»
