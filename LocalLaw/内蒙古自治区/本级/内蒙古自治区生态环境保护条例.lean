import Std

/- 《内蒙古自治区生态环境保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区生态环境保护条例»

/- 原文
第三十六条　在河道、湖泊新设、改设或者扩大排污口，应当报经有管辖权的主管部门或者管理机构同意或者批准。
水环境质量不达标的水功能区，除城乡污水集中处理设施等重要民生工程的排污口外，应当严格控制新设、改设或者扩大排污口。
-/

/- 不达标水功能区的排污口变更。不达标水功能区严格控制新设、改设或扩大排污口，重要民生工程排污口适用该款的例外。 -/
inductive OutletChange where
  | establish | redesign | expand | none

def outletStrictControl (change : OutletChange) (substandard essentialProject : Bool) : Bool :=
  match change with
  | .establish | .redesign | .expand => substandard && !essentialProject
  | .none => false

theorem essential_project_exception (change : OutletChange) :
    outletStrictControl change true true = false := by
  cases change <;> decide

example : outletStrictControl .expand true false = true := by decide
example : outletStrictControl .redesign false false = false := by decide

/- 原文
第四十五条　建筑物、构筑物外表面采用玻璃幕墙等建筑材料，应当符合国家规定，合理设计和选材，防止、减轻光污染。
-/

/- 建筑物、构筑物外表面的玻璃幕墙等建筑材料。采用条款所述材料时，须符合国家规定，并合理设计和选材以防止、减轻光污染。 -/
def exteriorMaterialCompliance
    (coveredMaterial nationalCompliance reasonableDesign reasonableSelection pollutionPrevention : Bool) : Bool :=
  !coveredMaterial || (nationalCompliance && reasonableDesign && reasonableSelection && pollutionPrevention)

theorem reasonable_material_selection_required (reasonableDesign pollutionPrevention : Bool) :
    exteriorMaterialCompliance true true reasonableDesign false pollutionPrevention = false := by
  cases reasonableDesign <;> cases pollutionPrevention <;> decide

example : exteriorMaterialCompliance true true true true true = true := by decide
example : exteriorMaterialCompliance true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区生态环境保护条例»
