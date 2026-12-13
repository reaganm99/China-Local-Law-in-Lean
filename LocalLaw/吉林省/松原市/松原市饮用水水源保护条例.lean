import Std

/- 《松原市饮用水水源保护条例》
松原市人民代表大会常务委员会 · 索引公布日 2018-09-21，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
-/

namespace LocalLaw.«吉林省».«松原市».«松原市饮用水水源保护条例»

/- 原文
第十一条　饮用水水源环境保护规划应当包括：饮用水水源基础情况调查和环境状况评价，饮用水水源污染负荷控制，饮用水水源环境保护工程规划和饮用水水源保护区的核定与补充划分等。
饮用水水源安全保障规划应当包括：饮用水水源安全状况调查评价、水源建设、水源保护、水源涵养以及监控设施和应急措施等。
-/

/- 第十一条饮用水水源环境保护规划。核验条文明列的基础调查和环境评价、污染负荷控制、保护工程规划、保护区核定与补充划分四类内容。 -/
def listedEnvironmentalPlanContents (baselineAssessment loadControl worksPlan zoneDelineation : Bool) : Prop :=
  baselineAssessment = true ∧ loadControl = true ∧ worksPlan = true ∧ zoneDelineation = true

theorem zoneDelineationRequired {baselineAssessment loadControl worksPlan : Bool} :
    ¬ listedEnvironmentalPlanContents baselineAssessment loadControl worksPlan false := by
  intro complete
  exact Bool.noConfusion complete.2.2.2

example : listedEnvironmentalPlanContents true true true true := by
  unfold listedEnvironmentalPlanContents
  decide

example : ¬ listedEnvironmentalPlanContents true true true false :=
  zoneDelineationRequired

/- 原文
第二十二条　禁止任何单位和个人擅自改变、破坏饮用水水源保护区地理界标、警示标志和隔离防护网等设施。
-/

/- 第二十二条保护区设施。适用于属于饮用水水源保护区的地理界标、警示标志、隔离防护网等设施，禁止擅自改变或者破坏。 -/
def prohibitedFacilityInterference (coveredFacility withoutAuthorization changed damaged : Bool) : Prop :=
  coveredFacility = true ∧ withoutAuthorization = true ∧ (changed = true ∨ damaged = true)

theorem unauthorizedDamageProhibited (changed : Bool) :
    prohibitedFacilityInterference true true changed true :=
  ⟨rfl, rfl, Or.inr rfl⟩

example : prohibitedFacilityInterference true true false true :=
  unauthorizedDamageProhibited false

example : ¬ prohibitedFacilityInterference true false true false := by
  unfold prohibitedFacilityInterference
  decide

end LocalLaw.«吉林省».«松原市».«松原市饮用水水源保护条例»
