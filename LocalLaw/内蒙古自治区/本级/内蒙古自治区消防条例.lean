import Std

/- 《内蒙古自治区消防条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区消防条例»

/- 原文
第六条　盟行政公署、设区的市以上人民政府及其有关部门应当落实对国家综合性消防救援队伍人员在教育、医疗、住房、就业安置、抚恤以及子女就学、配偶就业安置等方面的优待保障政策。
-/

/- 消防救援队伍优待保障政策的落实。盟行政公署、设区的市以上人民政府及其有关部门对国家综合性消防救援队伍人员落实条文所列优待保障政策。 -/
inductive PreferentialPolicyAuthority where
  | leagueAdministrativeOffice
  | cityWithDistrictsOrHigherGovernment
  | relevantDepartment
  | other

def implementsPreferentialPolicy (authority : PreferentialPolicyAuthority)
    (nationalIntegratedRescuePersonnel : Bool) : Bool :=
  match authority with
  | .leagueAdministrativeOffice | .cityWithDistrictsOrHigherGovernment | .relevantDepartment =>
    nationalIntegratedRescuePersonnel
  | .other => false

theorem league_and_city_authorities_share_responsibility :
    implementsPreferentialPolicy .leagueAdministrativeOffice true = true ∧
    implementsPreferentialPolicy .cityWithDistrictsOrHigherGovernment true = true := by decide

example : implementsPreferentialPolicy .relevantDepartment true = true := by decide
example : implementsPreferentialPolicy .relevantDepartment false = false := by decide
example : implementsPreferentialPolicy .other true = false := by decide

/- 原文
第十八条　消防救援机构依照《中华人民共和国行政处罚法》的规定，可以在其法定权限内书面委托符合法定条件的组织，对违反消防安全管理的行为实施行政处罚。
-/

/- 书面委托实施行政处罚。消防救援机构依行政处罚法，在法定权限内书面委托符合法定条件的组织，本条所涉处罚对象为违反消防安全管理的行为。 -/
def fireAdministrativePenaltyDelegation (fireRescueAgency withinStatutoryPower inWriting
    qualifiedOrganization compliesWithPenaltyLaw fireSafetyManagementViolation : Bool) : Bool :=
  fireRescueAgency && withinStatutoryPower && inWriting &&
    qualifiedOrganization && compliesWithPenaltyLaw && fireSafetyManagementViolation

theorem delegation_requires_written_form (agency power org law violation : Bool) :
    fireAdministrativePenaltyDelegation agency power false org law violation = false := by
  cases agency <;> cases power <;> rfl

example : fireAdministrativePenaltyDelegation true true true true true true = true := by decide
example : fireAdministrativePenaltyDelegation true true true false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区消防条例»
