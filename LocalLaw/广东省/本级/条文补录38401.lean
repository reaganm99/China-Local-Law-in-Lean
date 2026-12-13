import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第三十九条（节选）　本条例所称海域面积的"以上"、"以下"，不包括本数。
海域面积比较排除本数
-/
-- 海域面积比较排除本数。真为以上，假为以下，面积取相同单位。
def seaBoundary_fc170a2f30e4_39 (above : Bool) (area boundary : Nat) : Bool :=
  if above then decide (boundary < area) else decide (area < boundary)
theorem rule_fc170a2f30e4_39 : seaBoundary_fc170a2f30e4_39 true 11 10 = true ∧ seaBoundary_fc170a2f30e4_39 true 10 10 = false := by decide
example : seaBoundary_fc170a2f30e4_39 true 11 10 = true := by decide
example : seaBoundary_fc170a2f30e4_39 false 9 10 = true := by decide
example : seaBoundary_fc170a2f30e4_39 true 10 10 = false := by decide
example : seaBoundary_fc170a2f30e4_39 false 10 10 = false := by decide

end LocalLaw.Supplement
