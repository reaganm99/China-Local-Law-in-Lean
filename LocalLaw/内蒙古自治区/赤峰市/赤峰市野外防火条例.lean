import Std

/- 《赤峰市野外防火条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市野外防火条例»

/- 原文
第四条　市、旗县区、苏木乡镇人民政府和街道办事处是野外防火的责任主体，应当建立健全野外防火责任制，划分责任区，落实责任人，并将野外防火工作纳入目标管理考核范围。
-/

/- 责任主体及其行政管理职责。市、旗县区、苏木乡镇人民政府和街道办事处均须健全责任制、划分责任区、落实责任人并纳入目标管理考核。 -/
inductive ResponsibilityAuthority where
  | cityGovernment | bannerCountyDistrictGovernment | sumuTownshipGovernment
  | subdistrictOffice | other

def administrativeDutiesFulfilled :
    ResponsibilityAuthority → Bool → Bool → Bool → Bool → Bool
  | .other, _, _, _, _ => false
  | _, system, areas, officers, assessment => system && areas && officers && assessment

theorem responsibilityDutiesConditions (authority : ResponsibilityAuthority)
    (system areas officers assessment : Bool) :
    administrativeDutiesFulfilled authority system areas officers assessment = true ↔
      authority ≠ .other ∧
        (system = true ∧ areas = true ∧ officers = true ∧ assessment = true) := by
  cases authority <;> simp [administrativeDutiesFulfilled, and_assoc]

example : administrativeDutiesFulfilled .cityGovernment true true true true = true := rfl
example : administrativeDutiesFulfilled .subdistrictOffice true true true false = false := rfl
example : administrativeDutiesFulfilled .other true true true true = false := rfl

/- 原文
第六条　苏木乡镇人民政府、街道办事处应当加强对本辖区野外防火的监督管理，组织开展野外防火知识培训和火灾扑救演练，指导嘎查村民委员会、居民委员会开展群众性防火工作。
-/

/- 辖区监督管理和基层委员会指导职责。核对苏木乡镇人民政府和街道办事处是否对本辖区履行监督管理职责并指导嘎查村民委员会和居民委员会。 -/
inductive LocalOffice where
  | sumuTownshipGovernment | subdistrictOffice | other

inductive AdministrativeTask where
  | supervise | guideVillageCommittee | guideResidentsCommittee | assessTargets

def hasLocalDuty (withinJurisdiction : Bool) : LocalOffice → AdministrativeTask → Bool
  | .other, _ | _, .assessTargets => false
  | _, _ => withinJurisdiction

theorem localOversightAndGuidance (office : LocalOffice) (withinJurisdiction : Bool) :
    (hasLocalDuty withinJurisdiction office .supervise = true ∧
      hasLocalDuty withinJurisdiction office .guideVillageCommittee = true ∧
      hasLocalDuty withinJurisdiction office .guideResidentsCommittee = true) ↔
      office ≠ .other ∧ withinJurisdiction = true := by
  cases office <;> simp [hasLocalDuty]

example : hasLocalDuty true .subdistrictOffice .guideResidentsCommittee = true := rfl
example : hasLocalDuty false .sumuTownshipGovernment .supervise = false := rfl
example : hasLocalDuty true .other .guideVillageCommittee = false := rfl

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市野外防火条例»
