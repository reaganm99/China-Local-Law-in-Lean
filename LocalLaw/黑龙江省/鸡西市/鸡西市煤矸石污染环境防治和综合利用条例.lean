import Std

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
鸡西市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
-/

namespace LocalLaw.«黑龙江省».«鸡西市».«鸡西市煤矸石污染环境防治和综合利用条例»

/- 原文
第七条　关停矿井煤矸石或者废弃煤矸石的防治管理，由产生煤矸石的单位负责；产生煤矸石的单位发生变更的，由变更后的单位负责；所有权转移的，由转移后的单位或者个人负责；无法确认所有权人的，由煤矸石所在地县（市、区）人民政府负责，但是不得免除所有权人的污染防治义务。
-/

/- 关停矿井煤矸石及废弃煤矸石的防治管理。所有权人无法确认时由所在地县级人民政府负责管理，所有权人的污染防治义务继续存在 -/
inductive GangueKind where
  | closedMine
  | abandoned
  | other
  deriving DecidableEq

def municipalFallback (kind : GangueKind) (ownerIdentifiable : Bool) : Bool :=
  (kind == .closedMine || kind == .abandoned) && !ownerIdentifiable

def ownerDutyRetained (kind : GangueKind) : Bool :=
  kind == .closedMine || kind == .abandoned

theorem localGovernmentFallbackPreservesOwnerDuty (kind : GangueKind)
    (ownerIdentifiable : Bool)
    (hkind : kind = .closedMine ∨ kind = .abandoned)
    (howner : ownerIdentifiable = false) :
    municipalFallback kind ownerIdentifiable = true ∧ ownerDutyRetained kind = true := by
  subst ownerIdentifiable
  rcases hkind with rfl | rfl <;> decide

example : municipalFallback .abandoned false = true ∧
    ownerDutyRetained .abandoned = true := by decide

example : municipalFallback .closedMine true = false := by decide

example : municipalFallback .other false = false := by decide

/- 原文
第二十七条　有关行政主管部门工作人员违反本条例规定，未依法履行监管职责，由有关机关对直接负责的主管人员和其他直接责任人员依法处分。
-/

/- 行政主管部门未依法履行监管职责的处分。有关机关对直接负责的主管人员和其他直接责任人员依法处分 -/
inductive StaffRole where
  | directlyResponsibleSupervisor
  | otherDirectlyResponsiblePerson
  | other
  deriving DecidableEq

def disciplineTriggered (violatedRegulation failedRegulatoryDuty : Bool)
    (role : StaffRole) : Bool :=
  violatedRegulation && failedRegulatoryDuty &&
    (role == .directlyResponsibleSupervisor || role == .otherDirectlyResponsiblePerson)

theorem disciplineCoversBothDirectlyResponsibleRoles
    (violatedRegulation failedRegulatoryDuty : Bool)
    (violation : violatedRegulation = true) (failure : failedRegulatoryDuty = true) :
    disciplineTriggered violatedRegulation failedRegulatoryDuty .directlyResponsibleSupervisor = true ∧
    disciplineTriggered violatedRegulation failedRegulatoryDuty .otherDirectlyResponsiblePerson = true := by
  subst violatedRegulation
  subst failedRegulatoryDuty
  decide

example : disciplineTriggered true true .otherDirectlyResponsiblePerson = true := by decide

example : disciplineTriggered true true .other = false := by decide

example : disciplineTriggered false true .directlyResponsibleSupervisor = false := by decide

end LocalLaw.«黑龙江省».«鸡西市».«鸡西市煤矸石污染环境防治和综合利用条例»
