import Std

/- 《南宁市违法建设查处条例》
南宁市人民代表大会常务委员会 · 索引公布日 2014-07-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市违法建设查处条例»

/- 原文
第六条　违法建（构）筑物不受法律保护，在征地拆迁、房屋征收、征用以及依法查处时不予补偿。
-/

/- 违法建（构）筑物的四类处置。在法定列举情形中对违法建（构）筑物不予补偿 -/
inductive BuildingAction where
  | landDemolition | housingAcquisition | requisition | lawfulEnforcement | other
  deriving DecidableEq

def compensationDenied (unlawful : Bool) (action : BuildingAction) : Bool :=
  unlawful && decide (action ≠ .other)

theorem lawfulEnforcementDeniesCompensation :
    compensationDenied true .lawfulEnforcement = true := rfl

example : compensationDenied true .requisition = true := rfl
example : compensationDenied false .landDemolition = false := rfl
example : compensationDenied true .other = false := rfl

/- 原文
第十三条　查处机关、城市建成区内的镇人民政府、街道办事处等单位，应当分解日常巡查责任，实行网格化监控管理，及时发现和制止违法建设。
-/

/- 条文明确列举单位的日常巡查职责。查处机关以及城市建成区内的镇人民政府、街道办事处应当分解日常巡查责任 -/
inductive PatrolBody where
  | enforcementAgency | townGovernment | subdistrictOffice

def mustAssignPatrolResponsibility (body : PatrolBody) (inBuiltUpArea : Bool) : Bool :=
  match body with
  | .enforcementAgency => true
  | .townGovernment | .subdistrictOffice => inBuiltUpArea

theorem enforcementAgencyAssignsPatrolResponsibility (inBuiltUpArea : Bool) :
    mustAssignPatrolResponsibility .enforcementAgency inBuiltUpArea = true := rfl

example : mustAssignPatrolResponsibility .subdistrictOffice true = true := rfl
example : mustAssignPatrolResponsibility .townGovernment false = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市违法建设查处条例»
