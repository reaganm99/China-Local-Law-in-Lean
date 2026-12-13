import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第四十三条（节选）　在实验区创业就业的台湾地区居民及其在实验区居住的配偶、子女与实验区居民享有同等待遇，并享有国家和本省规定的其他优惠待遇。
实验区就业与家属居住待遇
-/
-- 台湾地区居民须在区内创业就业，家属须在区内居住。与本人共同居住不作为额外要求。
def appliesTo_f566009be44a_43 (taiwanResident entrepreneurHere employedHere self spouse child livesInZone : Bool) : Bool :=
  taiwanResident && (entrepreneurHere || employedHere) && (self || ((spouse || child) && livesInZone))
theorem rule_f566009be44a_43 : appliesTo_f566009be44a_43 true false true false false true true = true ∧ appliesTo_f566009be44a_43 false false true true false false false = false := by decide
example : appliesTo_f566009be44a_43 true false true false false true true = true := by decide
example : appliesTo_f566009be44a_43 true false true false true false true = true := by decide
example : appliesTo_f566009be44a_43 true false true true false false false = true := by decide
example : appliesTo_f566009be44a_43 true true false false false true true = true := by decide
example : appliesTo_f566009be44a_43 true true false false true false true = true := by decide
example : appliesTo_f566009be44a_43 true true false true false false false = true := by decide
example : appliesTo_f566009be44a_43 false false true true false false false = false := by decide
example : appliesTo_f566009be44a_43 true false false true false false false = false := by decide
example : appliesTo_f566009be44a_43 true false true false false false false = false := by decide
example : appliesTo_f566009be44a_43 true false true false false false true = false := by decide
example : appliesTo_f566009be44a_43 true false true false false true false = false := by decide

end LocalLaw.Supplement
