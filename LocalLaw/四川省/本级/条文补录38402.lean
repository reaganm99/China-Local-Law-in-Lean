import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第三十七条（节选）　伤残等级有变化的，自劳动能力复查鉴定结论作出的次月起，根据重新确定的伤残等级，以工伤职工受伤时的本人工资为基数，重新核定工伤保险定期待遇，但一次性伤残补助金不再重新核发。
伤残等级变化后定期待遇重核起点
-/
-- 伤残等级变化后定期待遇重核起点。月份按跨年连续序号，一次性伤残补助金排除。
def injuryBenefits_0b3ea3538ae3_37 (gradeChanged oneOff : Bool) (decisionMonth firstMonth : Nat) : Bool :=
  gradeChanged && !oneOff && firstMonth == decisionMonth + 1
theorem rule_0b3ea3538ae3_37 : injuryBenefits_0b3ea3538ae3_37 true false 13 14 = true ∧ injuryBenefits_0b3ea3538ae3_37 true false 13 13 = false := by decide
example : injuryBenefits_0b3ea3538ae3_37 true false 13 14 = true := by decide
example : injuryBenefits_0b3ea3538ae3_37 true false 13 13 = false := by decide
example : injuryBenefits_0b3ea3538ae3_37 true true 13 14 = false := by decide
example : injuryBenefits_0b3ea3538ae3_37 false false 13 14 = false := by decide

end LocalLaw.Supplement
