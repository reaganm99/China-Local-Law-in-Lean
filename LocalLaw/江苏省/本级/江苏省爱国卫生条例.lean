import Std

/- 《江苏省爱国卫生条例》
江苏省人民代表大会常务委员会 · 索引公布日 2013-09-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
-/

namespace LocalLaw.«江苏省».«本级».«江苏省爱国卫生条例»

/- 原文
第五条　地方各级人民政府应当动员本行政区域内的单位和个人开展和参加爱国卫生工作，可以对爱国卫生工作中作出显著成绩的单位和个人给予表彰*、*奖励。
-/

/- 显著成绩表彰奖励。地方各级人民政府可以对爱国卫生工作中取得显著成绩的单位和个人给予表彰、奖励。 -/
inductive Participant where
  | unit
  | individual

def recognitionPermitted (participant : Participant) (significantAchievement : Bool) : Bool :=
  match participant with
  | .unit | .individual => significantAchievement

theorem recognition_for_units_and_individuals (significant : Bool) :
    recognitionPermitted .unit significant = significant ∧
    recognitionPermitted .individual significant = significant := ⟨rfl, rfl⟩

example : recognitionPermitted .individual true = true := rfl
example : recognitionPermitted .unit false = false := rfl

/- 原文
第十七条　农村生活污水处理、公厕、生活垃圾收集和中转等卫生基础设施的用地布局和建设要求，应当纳入镇规划、乡规划、村庄规划。
县（市、区）人民政府以及乡镇人民政府、街道办事处应当统筹规划建设卫生基础设施，逐步实现城乡环境卫生服务一体化。
-/

/- 农村卫生基础设施规划。镇规划、乡规划和村庄规划均应纳入用地布局和建设要求。 -/
def planIncludesRequirements (landLayout constructionRequirements : Bool) : Bool :=
  landLayout && constructionRequirements

def planningRequirementMet (townLand townConstruction townshipLand townshipConstruction
    villageLand villageConstruction : Bool) : Bool :=
  planIncludesRequirements townLand townConstruction &&
    planIncludesRequirements townshipLand townshipConstruction &&
    planIncludesRequirements villageLand villageConstruction

theorem all_plans_cover_land_and_construction (a b c d e f : Bool) :
    planningRequirementMet a b c d e f = true ↔
      a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true ∧ f = true := by
  simp [planningRequirementMet, planIncludesRequirements, Bool.and_eq_true, and_assoc]

example : planningRequirementMet true true true true true true = true := rfl
example : planningRequirementMet true true true true true false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省爱国卫生条例»
