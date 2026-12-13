import Std

/- 《厦门市砂、石、土资源管理规定》
厦门市人民代表大会常务委员会 · 索引公布日 2020-10-10，施行日 2020-10-10
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市砂、石、土资源管理规定»

/- 原文
第三条　市资源规划管理部门是本市砂、石、土资源的主管部门。
-/

/- 砂石土资源主管部门。市资源规划管理部门主管本市砂石土资源 -/
inductive ResourceAuthority where
  | municipalPlanning
  | municipalFinance
  deriving DecidableEq

def overseesResources (authority : ResourceAuthority) : Prop :=
  authority = .municipalPlanning

theorem resourcePlanningHasJurisdiction : overseesResources .municipalPlanning := rfl

example : overseesResources .municipalPlanning := resourcePlanningHasJurisdiction
example : ¬ overseesResources .municipalFinance := by
  unfold overseesResources
  decide

/- 原文
第十八条　违反本规定，严重破坏砂、石、土资源的，由其所在单位或者其上级主管机关给予行政处分，构成犯罪的，依法追究刑事责任。
-/

/- 严重破坏资源的责任。违规定且严重破坏资源由所在单位或上级主管机关处分，构成犯罪时依法追究刑事责任 -/
inductive ViolationDiscipliner where
  | employingUnit
  | superiorAuthority
  | unrelatedUnit
  deriving DecidableEq

def resourceDiscipline (violates severe : Bool) (actor : ViolationDiscipliner) : Bool :=
  violates && severe && (decide (actor = .employingUnit) || decide (actor = .superiorAuthority))

def resourceCriminalReferral (violates severe crime : Bool) : Bool :=
  violates && severe && crime

theorem unitMayDisciplineSevereViolation : resourceDiscipline true true .employingUnit = true := rfl

example : resourceDiscipline true true .superiorAuthority = true := rfl
example : resourceDiscipline true false .employingUnit = false := rfl
example : resourceCriminalReferral true true true = true := rfl
example : resourceCriminalReferral true true false = false := rfl

/- 原文
第二十二条　砂、石、土资源监督管理人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分，构成犯罪的，依法追究刑事责任。
-/

/- 资源监督管理人员失职责任。滥用职权、玩忽职守或徇私舞弊任一成立即由所在单位或上级主管机关处分，构成犯罪时依法追究刑事责任 -/
inductive SupervisorDiscipliner where
  | employingUnit
  | superiorAuthority
  | unrelatedUnit
  deriving DecidableEq

def supervisorDiscipline (abuse neglect favoritism : Bool) (actor : SupervisorDiscipliner) : Bool :=
  (abuse || neglect || favoritism) &&
    (decide (actor = .employingUnit) || decide (actor = .superiorAuthority))

def supervisorCriminalReferral (abuse neglect favoritism crime : Bool) : Bool :=
  (abuse || neglect || favoritism) && crime

theorem neglectTriggersSupervisorDiscipline :
    supervisorDiscipline false true false .superiorAuthority = true := rfl

example : supervisorDiscipline false false true .employingUnit = true := rfl
example : supervisorDiscipline true false false .unrelatedUnit = false := rfl
example : supervisorCriminalReferral true false false true = true := rfl
example : supervisorCriminalReferral true false false false = false := rfl

end LocalLaw.«福建省».«厦门市».«厦门市砂、石、土资源管理规定»
