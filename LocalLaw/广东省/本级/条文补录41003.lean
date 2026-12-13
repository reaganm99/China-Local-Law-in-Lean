import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第二十八条（节选）　航道行政执法人员执行公务时必须有二人以上，统一佩带"航道行政管理"或"中国航道征费"胸章，穿着工作服，并出示"中华人民共和国航道行政检查证"或"中华人民共和国航道征费稽查证"。
航道行政执法人员公务要求
-/
-- 航道行政执法人员公务要求。佩章和出示证件分别以原文允许的两种合法类型之一为前提。
def waterwayStaff_07285a1726b2_28 (onDuty properBadge uniform validDocumentShown : Bool) (staff : Nat) : Bool :=
  onDuty && properBadge && uniform && validDocumentShown && decide (2 ≤ staff)
theorem rule_07285a1726b2_28 : waterwayStaff_07285a1726b2_28 true true true true 2 = true ∧ waterwayStaff_07285a1726b2_28 true true true true 1 = false := by decide
example : waterwayStaff_07285a1726b2_28 true true true true 2 = true := by decide
example : waterwayStaff_07285a1726b2_28 true true true true 1 = false := by decide
example : waterwayStaff_07285a1726b2_28 true false true true 2 = false := by decide
example : waterwayStaff_07285a1726b2_28 true true true false 2 = false := by decide

end LocalLaw.Supplement
