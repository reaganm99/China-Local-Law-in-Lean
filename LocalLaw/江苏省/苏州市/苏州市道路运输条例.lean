import Std

/- 《苏州市道路运输条例》
苏州市人民代表大会常务委员会 · 索引公布日 2018-02-02，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市道路运输条例»

/- 原文
第十六条　新增或者更新客运车辆，从事高速公路客运、省际和市际包车的，其技术等级应当达到一级，类型等级应当达到高级；从事县际和县内包车的，其技术等级应当达到三级以上，类型等级应当达到中级以上。
-/

/- 新增或者更新客运车辆的技术与类型等级。高速公路客运、省际及市际包车须达到技术一级和类型高级，县际及县内包车须达到技术三级及以上、类型中级及以上。技术等级数字越小越高，类型等级用是否达到中级和高级表示。 -/
def passengerVehicleGrades (higherRequirement : Bool)
    (technicalGrade : Nat) (atLeastIntermediate atLeastAdvanced : Bool) : Prop :=
  if higherRequirement then
    technicalGrade = 1 ∧ atLeastAdvanced = true
  else
    1 ≤ technicalGrade ∧ technicalGrade ≤ 3 ∧
      (atLeastIntermediate = true ∨ atLeastAdvanced = true)

theorem technical_grade_two_fails_higher_requirement (atLeastIntermediate : Bool) :
    ¬ passengerVehicleGrades true 2 atLeastIntermediate true := by
  intro eligible
  have grade : (2 : Nat) = 1 := eligible.1
  cases grade

example : passengerVehicleGrades false 3 true false := by unfold passengerVehicleGrades; decide
example : ¬ passengerVehicleGrades false 3 false false := by unfold passengerVehicleGrades; decide
example : passengerVehicleGrades true 1 true true := by unfold passengerVehicleGrades; decide
example : ¬ passengerVehicleGrades true 2 true true := by unfold passengerVehicleGrades; decide

/- 原文
第二十一条　从事货运交易市场经营的货运站（场）经营者，应当具有合法的不少于一万平方米的封闭、硬化停车场和五千平方米以上的库房。
从事仓储理货经营的货运站（场）经营者，应当具有合法的不少于二千平方米的库房或者五千平方米的场地。但进入货运交易市场经营的，其经营场所面积可以按照市场设施条件核定。
-/

/- 货运站场交易市场与仓储理货的经营场所。交易市场须同时满足合法封闭硬化停车场一万平方米和合法库房五千平方米的下限。仓储理货适用库房二千平方米或场地五千平方米的下限，进入交易市场经营时可适用按设施条件核定的面积。 -/
def freightMarketPremises (lawfulEnclosedPavedParking lawfulWarehouse : Bool)
    (parkingArea warehouseArea : Nat) : Prop :=
  lawfulEnclosedPavedParking = true ∧ 10000 ≤ parkingArea ∧
    lawfulWarehouse = true ∧ 5000 ≤ warehouseArea

def warehousingPremises (lawfulWarehouse lawfulYard inFreightMarket approvedArea : Bool)
    (warehouseArea yardArea : Nat) : Prop :=
  (lawfulWarehouse = true ∧ 2000 ≤ warehouseArea) ∨
    (lawfulYard = true ∧ 5000 ≤ yardArea) ∨
    (inFreightMarket = true ∧ approvedArea = true)

theorem freight_market_requires_minimum_parking
    {parking warehouse : Bool} {parkingArea warehouseArea : Nat}
    (h : freightMarketPremises parking warehouse parkingArea warehouseArea) :
    10000 ≤ parkingArea :=
  h.2.1

example : freightMarketPremises true true 10000 5000 := by unfold freightMarketPremises; decide
example : ¬ freightMarketPremises true true 9999 10000 := by unfold freightMarketPremises; decide
example : warehousingPremises true false false false 2000 0 := by unfold warehousingPremises; decide
example : ¬ warehousingPremises true true false true 1999 4999 := by unfold warehousingPremises; decide
example : warehousingPremises true true true true 1999 4999 := by unfold warehousingPremises; decide

end LocalLaw.«江苏省».«苏州市».«苏州市道路运输条例»
