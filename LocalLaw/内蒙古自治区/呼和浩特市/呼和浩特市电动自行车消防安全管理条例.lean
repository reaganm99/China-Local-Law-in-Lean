import Std

/- 《呼和浩特市电动自行车消防安全管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2022-12-28，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市电动自行车消防安全管理条例»

/- 原文
第十条　任何组织和个人有权对违反电动自行车消防安全管理行为进行投诉举报，有关部门应当及时受理并依法调查处理。对实名投诉举报实行限时回复，为实名投诉举报人保密。
-/

/- 投诉举报处理。有关部门及时受理并依法调查处理属于本条的投诉举报；实名投诉举报另有期限内回复和保密义务 -/
structure ComplaintDuties where
  timelyAcceptance : Bool
  lawfulInvestigationAndDisposition : Bool
  replyWithinTimeLimit : Bool
  protectIdentity : Bool
  deriving DecidableEq

def complaintDuties (coveredViolation realName : Bool) : ComplaintDuties where
  timelyAcceptance := coveredViolation
  lawfulInvestigationAndDisposition := coveredViolation
  replyWithinTimeLimit := coveredViolation && realName
  protectIdentity := coveredViolation && realName

theorem namedComplaintRequiresFourDuties :
    complaintDuties true true = ⟨true, true, true, true⟩ := rfl

example : (complaintDuties true true).protectIdentity = true := rfl
example : complaintDuties true false = ⟨true, true, false, false⟩ := rfl
example : complaintDuties false true = ⟨false, false, false, false⟩ := rfl

/- 原文
第二十五条　违反本条例规定的行为，《中华人民共和国消防法》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 其他法律法规具体处罚规定的适用。违反本条例且其他有关法律法规已有具体处罚规定时，适用该具体规定 -/
inductive ExternalPenaltyRule where
  | absent
  | general
  | specific
  deriving DecidableEq

def applyExternalPenaltyRule (violatesOrdinance : Bool) (rule : ExternalPenaltyRule) : Bool :=
  violatesOrdinance && decide (rule = .specific)

theorem concretePenaltyRuleApplies (violatesOrdinance : Bool) (rule : ExternalPenaltyRule) :
    applyExternalPenaltyRule violatesOrdinance rule = true ↔
      violatesOrdinance = true ∧ rule = .specific := by
  cases violatesOrdinance <;> cases rule <;> decide

example : applyExternalPenaltyRule true .specific = true := by decide
example : applyExternalPenaltyRule true .general = false := by decide
example : applyExternalPenaltyRule false .specific = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市电动自行车消防安全管理条例»
