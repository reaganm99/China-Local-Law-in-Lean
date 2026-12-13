import Std

/- 《山南市城市建设管理条例》
山南市人民代表大会常务委员会 · 索引公布日 2025-07-25，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
-/

namespace LocalLaw.«西藏自治区».«山南市».«山南市城市建设管理条例»

/- 原文
第八条　本市城市规划工作由市人民政府统一领导，建立市、县（区、市）国土空间规划协调机制，对国土空间总体规划、详细规划和相关专项规划以及涉及的重大事项进行论证、协调。
-/

/- 市县国土空间规划协调事项。国土空间总体规划、详细规划、相关专项规划及涉及的重大事项都纳入论证和协调。 -/
inductive PlanningMatter where
  | generalPlan | detailedPlan | specialPlan | majorIssue

def planningReviewAndCoordination : PlanningMatter → Bool → Bool × Bool
  | .generalPlan, _ | .detailedPlan, _ => (true, true)
  | .specialPlan, true | .majorIssue, true => (true, true)
  | .specialPlan, false | .majorIssue, false => (false, false)

theorem relatedSpecialPlanRequiresReviewAndCoordination :
    planningReviewAndCoordination .specialPlan true = (true, true) := rfl

example : planningReviewAndCoordination .detailedPlan false = (true, true) := rfl
example : planningReviewAndCoordination .majorIssue false ≠ (true, true) := by decide

end LocalLaw.«西藏自治区».«山南市».«山南市城市建设管理条例»
