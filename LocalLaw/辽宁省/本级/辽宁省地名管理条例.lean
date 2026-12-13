import Std

/- 《辽宁省地名管理条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286ed8e12d0b
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省地名管理条例»

/- 原文
第十七条　由于行政区划变更、城市改造、修建水库等原因消失的地名应予废止。废止的地名，有关部门应到县以上民政部门办理注销手续。
-/

/- 地名废止和注销。因条文所列原因或同类原因消失的地名应废止，废止后由有关部门向县以上民政部门办注销 -/
def mustAbolishName (disappeared qualifyingCause : Bool) : Bool :=
  disappeared && qualifyingCause

def isRequiredCancellationOffice (abolished civilAffairs countyOrAbove : Bool) : Bool :=
  abolished && civilAffairs && countyOrAbove

theorem cancellation_office_for_abolished_names (civilAffairs countyOrAbove : Bool) :
    isRequiredCancellationOffice true civilAffairs countyOrAbove = true ↔
      civilAffairs = true ∧ countyOrAbove = true := by
  cases civilAffairs <;> cases countyOrAbove <;> decide

example : isRequiredCancellationOffice (mustAbolishName true true) true true = true := by decide
example : isRequiredCancellationOffice (mustAbolishName true true) true false = false := by decide

/- 原文
第二十四条　专业主管部门批准的地名由各专业部门设置和管理其地名标志，并接受同级民政部门监督和指导。
前款以外的地名标志，由县以上民政部门设置和管理。
-/

/- 地名标志的设置和管理。专业主管部门批准的地名由专业部门设置和管理标志，接受同级民政部门监督指导。其余由县以上民政部门设置和管理 -/
inductive SignAdministrator where
  | professionalDepartment | civilAffairsCountyOrAbove
  deriving DecidableEq

def signAdministrator (professionalApproval : Bool) : SignAdministrator :=
  if professionalApproval then .professionalDepartment else .civilAffairsCountyOrAbove

def signManagementMatches (professionalApproval : Bool) (actual : SignAdministrator)
    (sameLevelOversight guidance : Bool) : Bool :=
  decide (actual = signAdministrator professionalApproval) &&
    (!professionalApproval || (sameLevelOversight && guidance))

theorem professional_sign_management_has_oversight (actual : SignAdministrator) (x y : Bool) :
    signManagementMatches true actual x y = true ↔ actual = .professionalDepartment ∧ x = true ∧ y = true := by
  simp [signManagementMatches, signAdministrator]

example : signManagementMatches true .professionalDepartment true true = true := by decide
example : signManagementMatches true .professionalDepartment true false = false := by decide
example : signManagementMatches false .civilAffairsCountyOrAbove false false = true := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省地名管理条例»
