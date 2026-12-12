import Std

/- 《新疆维吾尔自治区农业机械化促进条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农业机械化促进条例»

/- 原文
第十三条　推广农业机械新技术和新机具，应当适应当地农业生产发展需要，尊重农牧民和农业生产经营组织的意愿，按照试验、示范、培训、推广等程序进行。
-/

/- 农机新技术与新机具推广。核验当地需求、主体意愿及程序先后 -/
def extensionCompliant (suitsLocalNeeds respectsWishes : Bool)
    (trial demonstration training extension : Nat) : Prop :=
  suitsLocalNeeds = true ∧ respectsWishes = true ∧
    trial < demonstration ∧ demonstration < training ∧ training < extension

theorem training_before_extension {needs wishes : Bool} {trial demo training extension : Nat}
    (h : extensionCompliant needs wishes trial demo training extension) :
    training < extension := h.2.2.2.2

example : extensionCompliant true true 0 1 2 3 := by
  unfold extensionCompliant
  decide

example : ¬ extensionCompliant true true 0 1 3 2 := by
  unfold extensionCompliant
  decide

/- 原文
第三十九条　农业机械存放场、库、棚等基础设施用地，应当符合国土空间规划，依法办理设施农用地审批手续，按照农用地管理。
农业机械化基础设施建设用地严禁占用永久基本农田，不得挪作他用。
-/

/- 农业机械存放场、库、棚等基础设施用地。合并用地规划、审批、管理、永久基本农田保护与用途限制 -/
def storageLandCompliant (plan approved agricultural permanentFarmland diverted : Bool) : Prop :=
  plan = true ∧ approved = true ∧ agricultural = true ∧
    permanentFarmland = false ∧ diverted = false

theorem compliant_land_avoids_permanent_farmland
    {plan approved agricultural permanentFarmland diverted : Bool}
    (h : storageLandCompliant plan approved agricultural permanentFarmland diverted) :
    permanentFarmland = false := h.2.2.2.1

example : storageLandCompliant true true true false false := by
  unfold storageLandCompliant
  decide

example : ¬ storageLandCompliant true true true true false := by
  unfold storageLandCompliant
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农业机械化促进条例»
