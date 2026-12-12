import Std

/- 《宁夏回族自治区防震减灾条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2013-05-29，施行日 2013-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区防震减灾条例»

/- 原文
第三条　  县级以上人民政府应当加强对防震减灾工作的领导，将防震减灾工作纳入本级国民经济和社会发展总体规划，所需经费列入本级财政年度预算，并引导社会力量加大对各类工程设施和城乡建筑抗震设防的投入，建立与经济社会发展水平相适应的防震减灾投入机制。
县级以上人民政府应当建立健全防震减灾工作机构，加强防震减灾工作队伍建设和人才培养，完善防震减灾工作体系。
-/

/- 县级以上人民政府防震减灾总体规划、年度预算及工作机构（第一款、第二款）。防震减灾工作纳入本级总体规划，经费列入本级财政年度预算，并建立健全防震减灾工作机构。 -/
def planningBudgetOrganization (inPlan inAnnualBudget institutionsEstablished : Bool) : Bool :=
  inPlan && inAnnualBudget && institutionsEstablished

theorem planAndOrganizationDoNotReplaceBudget :
    planningBudgetOrganization true false true = false := by
  rfl

example : planningBudgetOrganization true true true = true := by decide
example : planningBudgetOrganization true true false = false := by decide

/- 原文
第四条　自治区人民政府抗震救灾指挥机构负责统一领导、指挥和协调全区抗震救灾工作。设区的市、县(市、区)人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作。
地震工作主管部门或者机构(以下统称地震工作主管部门)，承担本级人民政府抗震救灾指挥机构的日常工作。
-/

/- 抗震救灾指挥机构工作范围及日常工作分工。自治区指挥机构负责全区，设区市和县级指挥机构分别负责本行政区域；地震工作主管部门承担本级指挥机构日常工作。 -/
inductive CommandLevel where
  | autonomousRegion | prefectureCity | county

inductive CommandScope where
  | wholeRegion | ownJurisdiction
  deriving DecidableEq

def requiredScope : CommandLevel → CommandScope
  | .autonomousRegion => .wholeRegion
  | .prefectureCity | .county => .ownJurisdiction

def commandResponsibilities (level : CommandLevel) (scope : CommandScope)
    (dailyWorkBySameLevelEarthquakeDepartment : Bool) : Bool :=
  decide (scope = requiredScope level) && dailyWorkBySameLevelEarthquakeDepartment

theorem cityRequiresLocalScopeAndSameLevelDepartment (scope : CommandScope) (daily : Bool) :
    commandResponsibilities .prefectureCity scope daily = true ↔
      scope = .ownJurisdiction ∧ daily = true := by
  simp [commandResponsibilities, requiredScope]

example : commandResponsibilities .autonomousRegion .wholeRegion true = true := by decide
example : commandResponsibilities .county .wholeRegion true = false := by decide
example : commandResponsibilities .prefectureCity .ownJurisdiction false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区防震减灾条例»
