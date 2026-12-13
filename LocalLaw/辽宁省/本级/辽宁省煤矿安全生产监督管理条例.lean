import Std

/- 《辽宁省煤矿安全生产监督管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2022-04-21，施行日 2022-04-21
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省煤矿安全生产监督管理条例»

/- 原文
第二十五条　省、市、县人民政府应当根据本行政区域内的煤矿安全生产状况和部门职责，依法依规制定煤矿安全生产监督管理部门安全生产权力和责任清单。
-/

/- 第二十五条。规定省、市、县人民政府依法依规制定监管部门权力和责任清单，并以辖区煤矿安全生产状况和部门职责为依据。 -/
inductive GovernmentLevel where
  | province | city | county | township
  deriving DecidableEq

def compliantPowerAndResponsibilityList (level : GovernmentLevel)
    (prepared accordingToLaw basedOnLocalConditions basedOnDepartmentDuties : Bool) : Bool :=
  (decide (level = .province) || decide (level = .city) || decide (level = .county)) &&
  prepared && accordingToLaw && basedOnLocalConditions && basedOnDepartmentDuties

theorem department_duties_required_for_list
    (level : GovernmentLevel) (prepared accordingToLaw basedOnLocalConditions : Bool) :
    compliantPowerAndResponsibilityList level prepared accordingToLaw basedOnLocalConditions false = false := by
  simp [compliantPowerAndResponsibilityList]

example : compliantPowerAndResponsibilityList .county true true true true = true := by decide
example : compliantPowerAndResponsibilityList .city true true false true = false := by decide

/- 原文
第二十六条　煤矿安全生产监督管理部门的安全生产监督检查人员在监督检查工作中，应当按照安全生产权力和责任清单尽到下列职责：
（一）按照法定条件和程序作出行政许可决定；
（二）按照年度安全生产监督检查计划进行监督检查；
（三）对受理的举报及时组织核查，依法处理，并为举报者保密；
（四）对监督检查中发现的问题责令整改，并在整改期满后进行验收；
（五）发现不属于本部门管辖权限的安全生产违法行为，按照规定及时移送有管辖权的部门。
-/

/- 第二十六条第五项。监管检查人员发现不属于本部门管辖的违法行为时，按照规定及时移送有管辖权的部门。 -/
def referralRequired (violationFound withinOwnJurisdiction : Bool) : Bool :=
  violationFound && !withinOwnJurisdiction

def compliantReferral (violationFound withinOwnJurisdiction timely
    followsRules recipientHasJurisdiction : Bool) : Bool :=
  !referralRequired violationFound withinOwnJurisdiction ||
    (timely && followsRules && recipientHasJurisdiction)

theorem referral_requires_competent_recipient (timely followsRules : Bool) :
    compliantReferral true false timely followsRules false = false := by
  simp [compliantReferral, referralRequired]

example : compliantReferral true false true true true = true := by decide
example : compliantReferral true false false true true = false := by decide
example : compliantReferral true true false false false = true := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省煤矿安全生产监督管理条例»
