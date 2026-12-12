import Std

/- 《无锡市城市绿化管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2022-10-10
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市城市绿化管理条例»

/- 原文
第十条　城市绿化规划应当安排与城市性质、规模和发展需要相适应的绿化用地面积。在城市新建区域，城市绿地应当不低于总用地面积的百分之三十；在旧城改造区域，城市绿地应当不低于总用地面积的百分之二十五。
高速公路、铁路、国道、省道、主要河道两侧的绿化要求，执行国家和省有关建设标准。
-/

/- 新建和旧城改造区域绿地规划比例。新建区域绿地至少占总用地的百分之三十，旧城改造区域至少占百分之二十五 -/
inductive PlanningArea where
  | newDevelopment
  | oldCityRenewal

def minimumGreenPercent : PlanningArea → Nat
  | .newDevelopment => 30
  | .oldCityRenewal => 25

def meetsGreenMinimum (area : PlanningArea) (green total : Nat) : Prop :=
  minimumGreenPercent area * total ≤ 100 * green

theorem greenSpaceMeetsRegionalMinimum (area : PlanningArea) (green total : Nat) :
    meetsGreenMinimum area green total ↔
      (match area with
       | .newDevelopment => 30 * total ≤ 100 * green
       | .oldCityRenewal => 25 * total ≤ 100 * green) := by
  cases area <;> rfl

example : meetsGreenMinimum .newDevelopment 30 100 := by
  unfold meetsGreenMinimum minimumGreenPercent
  decide
example : ¬ meetsGreenMinimum .newDevelopment 29 100 := by
  unfold meetsGreenMinimum minimumGreenPercent
  decide
example : meetsGreenMinimum .oldCityRenewal 25 100 := by
  unfold meetsGreenMinimum minimumGreenPercent
  decide
example : ¬ meetsGreenMinimum .oldCityRenewal 24 100 := by
  unfold meetsGreenMinimum minimumGreenPercent
  decide

/- 原文
第十五条　对公园绿地、防护绿地、广场绿地和城市道路绿地，建设单位应当将绿化工程设计方案报送市、县级市城市绿化行政主管部门。对十公顷以上公园绿地、一公顷以上广场绿地、主要景观道路的绿化工程设计方案，市、县级市城市绿化行政主管部门应当会同相关部门，组织专家论证，并广泛听取社会公众意见。
-/

/- 绿化工程设计方案专家论证和公众意见。十公顷以上公园绿地、一公顷以上广场绿地以及主要景观道路的绿化工程设计方案触发论证与征求意见义务 -/
inductive DesignProject where
  | park (squareMetres : Nat)
  | square (squareMetres : Nat)
  | road (majorLandscapeRoad : Bool)
  | protectiveGreenSpace

def requiresReviewAndConsultation : DesignProject → Bool
  | .park area => decide (100000 ≤ area)
  | .square area => decide (10000 ≤ area)
  | .road major => major
  | .protectiveGreenSpace => false

theorem reviewAndConsultationTriggers (project : DesignProject) :
    requiresReviewAndConsultation project = true ↔
      (match project with
       | .park area => 100000 ≤ area
       | .square area => 10000 ≤ area
       | .road major => major = true
       | .protectiveGreenSpace => False) := by
  cases project <;> simp [requiresReviewAndConsultation]

example : requiresReviewAndConsultation (.park 100000) = true := rfl
example : requiresReviewAndConsultation (.park 99999) = false := rfl
example : requiresReviewAndConsultation (.square 10000) = true := rfl
example : requiresReviewAndConsultation (.square 9999) = false := rfl
example : requiresReviewAndConsultation (.road true) = true := rfl
example : requiresReviewAndConsultation (.road false) = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市城市绿化管理条例»
