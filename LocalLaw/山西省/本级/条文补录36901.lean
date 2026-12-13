import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第三十五条（节选）　进行跨区作业的牧草收割机、运输牧草收割机的车辆，在本省范围内免交车辆通行费。
农机通行费免缴范围
-/
-- 按省域限制核对收割机本机与运载车辆。跨区作业条件针对第一项。
def provincialExemption_a060a236c9e1_35 (inProvince harvester crossRegion carriesHarvester : Bool) : Bool :=
  inProvince && ((harvester && crossRegion) || carriesHarvester)
theorem rule_a060a236c9e1_35 : provincialExemption_a060a236c9e1_35 true true true false = true ∧ provincialExemption_a060a236c9e1_35 false true true false = false := by decide
example : provincialExemption_a060a236c9e1_35 true true true false = true := by decide
example : provincialExemption_a060a236c9e1_35 false true true false = false := by decide
example : provincialExemption_a060a236c9e1_35 false false false true = false := by decide
example : provincialExemption_a060a236c9e1_35 true true false false = false := by decide

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第二十一条（节选）　农民专业合作社运输鲜活农产品的车辆及跨区作业的农业机械，免缴车辆通行费。
农机通行费免缴范围
-/
-- 只判定本条列明的两项免缴事由。运输主体与货物须匹配同一车辆。
def freePassage_ea300d78147b_21 (coopVehicle freshFarmTransport farmMachine crossRegion : Bool) : Bool :=
  (coopVehicle && freshFarmTransport) || (farmMachine && crossRegion)
theorem rule_ea300d78147b_21 : freePassage_ea300d78147b_21 true true false false = true ∧ freePassage_ea300d78147b_21 true false false false = false := by decide
example : freePassage_ea300d78147b_21 true true false false = true := by decide
example : freePassage_ea300d78147b_21 true false false false = false := by decide
example : freePassage_ea300d78147b_21 false false true false = false := by decide
example : freePassage_ea300d78147b_21 false true false true = false := by decide

end LocalLaw.Supplement
