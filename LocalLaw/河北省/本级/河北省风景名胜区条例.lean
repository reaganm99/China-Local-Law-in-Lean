import Std

/- 《河北省风景名胜区条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
-/

namespace LocalLaw.«河北省».«本级».«河北省风景名胜区条例»

/- 原文
第十二条　风景名胜区规划的编制工作应当采用招标等公平竞争的方式，选择同时具有城乡规划编制资质和风景园林工程设计资质的单位承担。其中，承担风景名胜区总体规划编制的单位，其城乡规划编制资质应当达到甲级；承担国家级风景名胜区详细规划编制的单位，其城乡规划编制资质或者风景园林工程设计资质应当达到甲级；承担省级风景名胜区详细规划编制的单位，其城乡规划编制资质或者风景园林工程设计资质应当达到乙级以上。
-/

/- 规划编制单位的选择方式和资质等级。选择方式须公平竞争，单位须具备两类资质；总体规划要求城乡规划甲级，国家级和省级详细规划分别要求至少一类达甲级和乙级以上。 -/
inductive PlanningKind where
  | general | nationalDetailed | provincialDetailed

def planningFirmEligible (kind : PlanningKind) (fairCompetition : Bool)
    (urbanGrade landscapeGrade : Nat) : Bool :=
  fairCompetition && (urbanGrade > 0) && (landscapeGrade > 0) &&
    match kind with
    | .general => urbanGrade >= 3
    | .nationalDetailed => urbanGrade >= 3 || landscapeGrade >= 3
    | .provincialDetailed => urbanGrade >= 2 || landscapeGrade >= 2

theorem generalPlanningRequiresGradeA (fair : Bool) (urban landscape : Nat)
    (eligible : planningFirmEligible .general fair urban landscape = true) :
    3 ≤ urban := by
  simp [planningFirmEligible, Bool.and_eq_true] at eligible
  exact eligible.2

/- 等级序数 0 表示无资质，2 表示乙级，3 表示甲级。 -/
example : planningFirmEligible .nationalDetailed true 2 3 = true := by decide
example : planningFirmEligible .general true 2 3 = false := by decide
example : planningFirmEligible .provincialDetailed true 2 0 = false := by decide
example : planningFirmEligible .provincialDetailed false 2 2 = false := by decide

/- 原文
第四十一条　本条例所称的重大建设项目，是指下列建设项目：
（一）公路、铁路及其配套设施；
（二）索道、缆车、户外电梯；
（三）核心景区内的风景建筑；
（四）风景名胜区详细规划编制范围内用地面积或者建筑面积一千平方米以上的建设项目（宾馆、酒店、招待所、培训中心、疗养院、游客中心、体育场馆、宗教设施等）；
（五）国家和省人民政府规定的或者风景名胜区总体规划确定的其他重大建设项目。
-/

/- 重大建设项目的法定类别。公路铁路及其配套设施、索道缆车户外电梯、核心景区内风景建筑、详细规划范围内任一面积达一千平方米的项目及另有规定或确定的项目均属此类。 -/
def majorScenicProject (roadRailOrAncillary liftFacility scenicBuilding coreArea
    inDetailedPlan otherwiseDesignated : Bool) (landArea floorArea : Nat) : Prop :=
  roadRailOrAncillary = true ∨ liftFacility = true ∨
  (scenicBuilding = true ∧ coreArea = true) ∨
  (inDetailedPlan = true ∧ (1000 ≤ landArea ∨ 1000 ≤ floorArea)) ∨
  otherwiseDesignated = true

theorem eitherAreaQualifiesWithinDetailedPlan (road lift building core designated : Bool)
    (land floor : Nat) (area : 1000 ≤ land ∨ 1000 ≤ floor) :
    majorScenicProject road lift building core true designated land floor := by
  exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, area⟩)))

example : majorScenicProject false false false false true false 0 1000 := by
  unfold majorScenicProject
  decide
example : ¬ majorScenicProject false false false false false false 1800 2200 := by
  unfold majorScenicProject
  decide
example : ¬ majorScenicProject false false false false true false 999 999 := by
  unfold majorScenicProject
  decide

end LocalLaw.«河北省».«本级».«河北省风景名胜区条例»
