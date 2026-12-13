import Std

/- 《内蒙古自治区安全生产条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-11-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区安全生产条例»

/- 原文
第七条　各级人民政府主要负责人对本行政区域内安全生产工作负全面领导责任；其他负责人对分管范围内的安全生产工作负相关领导责任。
各级人民政府有关部门的主要负责人对本部门安全生产工作负全面领导责任；其他负责人对分管范围内的安全生产工作负相关领导责任。
-/

/- 政府及有关部门负责人的领导责任。主要负责人负本级行政区域或本部门全面领导责任，其他负责人负分管范围内相关领导责任 -/
inductive PublicBody where
  | government | relevantDepartment

inductive LeadershipResponsibility where
  | overallInJurisdiction | overallInDepartment | withinPortfolio
  deriving DecidableEq

def leadershipResponsibility
    (body : PublicBody) (principal : Bool) : LeadershipResponsibility :=
  match body, principal with
  | .government, true => .overallInJurisdiction
  | .relevantDepartment, true => .overallInDepartment
  | _, false => .withinPortfolio

theorem departmentHeadHasOverallResponsibility :
    leadershipResponsibility .relevantDepartment true = .overallInDepartment := rfl

example : leadershipResponsibility .government true = .overallInJurisdiction := rfl
example : leadershipResponsibility .government false ≠ .overallInJurisdiction := by decide

/- 原文
第六十七条　本条例规定的行政处罚，由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定。
-/

/- 行政处罚决定机关。应急管理部门及其他具有相应监督管理职责的部门按照职责分工决定 -/
inductive PenaltyAuthority where
  | emergencyManagement | otherSafetyRegulator | otherDepartment

def mayDecidePenalty (department : PenaltyAuthority) (withinAssignedRemit : Bool) : Bool :=
  match department with
  | .emergencyManagement | .otherSafetyRegulator => withinAssignedRemit
  | .otherDepartment => false

theorem noDecisionOutsideAssignedRemit (department : PenaltyAuthority) :
    mayDecidePenalty department false = false := by
  cases department <;> rfl

example : mayDecidePenalty .otherSafetyRegulator true = true := rfl
example : mayDecidePenalty .otherDepartment true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区安全生产条例»
