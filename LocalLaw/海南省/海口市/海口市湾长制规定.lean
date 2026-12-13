import Std

/- 《海口市湾长制规定》
海口市人民代表大会常务委员会 · 索引公布日 2019-10-10，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
-/

namespace LocalLaw.«海南省».«海口市».«海口市湾长制规定»

/- 原文
第七条　市总湾长全面负责海湾管理保护的组织领导工作，组织开展巡查，协调和督促解决湾长制实施中的重大问题。
市级湾长、区级湾长组织对其责任海湾的管理保护工作，组织实施海湾管理保护方案，对其责任海湾开展巡查，协调和督促解决责任海湾管理保护重大问题。
镇（街道）级湾长负责对其责任海湾的管理保护工作，组织实施海湾管理保护方案，对其责任海湾开展巡查，协助有关行政管理部门执法，并按规定履行报告职责。
-/

/- 各级湾长职责。按市总湾长、市级或区级湾长、镇（街道）级湾长划分本条明列的组织领导、责任海湾管理保护、巡查、协调督促、协助执法和报告职责。 -/
inductive BayChief where
  | municipalGeneral | municipal | district | townOrSubdistrict

inductive Duty where
  | overallLeadership | responsibleBayProtection | implementPlan | inspect
  | coordinateSystemIssues | coordinateResponsibleBayIssues | assistEnforcement | report

def assignedDuty : BayChief → Duty → Bool
  | _, .inspect => true
  | .municipalGeneral, .overallLeadership | .municipalGeneral, .coordinateSystemIssues => true
  | .municipal, .responsibleBayProtection | .district, .responsibleBayProtection
  | .townOrSubdistrict, .responsibleBayProtection => true
  | .municipal, .implementPlan | .district, .implementPlan
  | .townOrSubdistrict, .implementPlan => true
  | .municipal, .coordinateResponsibleBayIssues | .district, .coordinateResponsibleBayIssues => true
  | .townOrSubdistrict, .assistEnforcement | .townOrSubdistrict, .report => true
  | _, _ => false

theorem allLevelsHaveInspectionDuty (chief : BayChief) :
    assignedDuty chief .inspect = true := by
  cases chief <;> rfl

example : assignedDuty .townOrSubdistrict .report = true := by decide
example : assignedDuty .municipalGeneral .implementPlan = false := by decide

end LocalLaw.«海南省».«海口市».«海口市湾长制规定»
