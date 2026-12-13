import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第九十一条（节选）　本办法所称"以上"包含本数，"以下"不包含本数。
本办法以上含本数而以下不含
-/
-- 本办法以上含本数而以下不含。真为以上，假为以下。
def asymmetricLimit_bed1f4886268_91 (above : Bool) (value bound : Nat) : Bool :=
  if above then decide (bound ≤ value) else decide (value < bound)
theorem rule_bed1f4886268_91 : asymmetricLimit_bed1f4886268_91 true 10 10 = true ∧ asymmetricLimit_bed1f4886268_91 true 9 10 = false := by decide
example : asymmetricLimit_bed1f4886268_91 true 10 10 = true := by decide
example : asymmetricLimit_bed1f4886268_91 false 9 10 = true := by decide
example : asymmetricLimit_bed1f4886268_91 true 9 10 = false := by decide
example : asymmetricLimit_bed1f4886268_91 false 10 10 = false := by decide

end LocalLaw.Supplement
