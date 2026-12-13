import Std

/- 《内蒙古自治区城镇绿化条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区城镇绿化条例»

/- 原文
第二十七条　新建、改建、扩建道路时，应当合理设置绿化分车带，种植行道树，保护原有树木和绿化景观。推广林荫路和林荫停车场的建设。
行道树应当选用遮荫效果良好，抗风性、抗病性、抗旱性强且适宜本地区的树种。
行道树应当按照技术规范种植，并符合行车视线、行车净空、道路照明和行人通行的要求。
-/

/- 第三款行道树种植要求。种植须按技术规范，并同时满足行车视线、行车净空、道路照明、行人通行要求。 -/
def streetTreePlantingCompliant (technicalStandard visibility clearance lighting
    pedestrianPassage : Bool) : Bool :=
  technicalStandard && visibility && clearance && lighting && pedestrianPassage

theorem blockedPedestrianPassageFails (technicalStandard visibility clearance lighting : Bool) :
    streetTreePlantingCompliant technicalStandard visibility clearance lighting false = false := by
  simp [streetTreePlantingCompliant]

example : streetTreePlantingCompliant true true true true true = true := by decide
example : streetTreePlantingCompliant true true false true true = false := by decide

/- 原文
第二十九条　鼓励城镇道路两侧的单位庭院实施开放式绿化，特殊安全需要的除外。
老旧小区改造过程中应当保护原有树木，提升绿化景观，改善居住环境。
城镇更新改造腾出的小于一公顷的土地，倡导建成街头游园或者小微绿地。
-/

/- 第三款街头游园或小微绿地倡导。土地须由城镇更新改造腾出，且面积小于一公顷。用自然数表示整平方米。 -/
def parkConversionEncouraged (releasedByUrbanRenewal : Bool) (squareMeters : Nat) : Prop :=
  releasedByUrbanRenewal = true ∧ squareMeters < 10000

theorem oneHectareOutsideEncouragement {squareMeters : Nat} (h : 10000 ≤ squareMeters) :
    ¬ parkConversionEncouraged true squareMeters := by
  intro eligible
  exact (Nat.not_lt_of_ge h) eligible.2

example : parkConversionEncouraged true 9999 := by unfold parkConversionEncouraged; decide
example : ¬ parkConversionEncouraged true 10000 := by unfold parkConversionEncouraged; decide
example : ¬ parkConversionEncouraged false 9999 := by unfold parkConversionEncouraged; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区城镇绿化条例»
