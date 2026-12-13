import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第三十五条（节选）　代表候选人按选区提名产生。
按选区提名代表候选人
-/
-- 核对代表候选人提名方式与所涉选区是否对应。选区编号由外部提供。
def nominationDistrict_dbd3652ddcc7_35 (byDistrict : Bool) (candidateDistrict nominatingDistrict : Nat) : Bool :=
  byDistrict && candidateDistrict == nominatingDistrict
theorem rule_dbd3652ddcc7_35 : nominationDistrict_dbd3652ddcc7_35 true 3 3 = true ∧ nominationDistrict_dbd3652ddcc7_35 false 3 3 = false := by decide
example : nominationDistrict_dbd3652ddcc7_35 true 3 3 = true := by decide
example : nominationDistrict_dbd3652ddcc7_35 false 3 3 = false := by decide
example : nominationDistrict_dbd3652ddcc7_35 true 3 4 = false := by decide

end LocalLaw.Supplement
