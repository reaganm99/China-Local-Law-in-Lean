import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第十一条（节选）　列席常务委员会会议的人员有发言权，但无表决权。
列席人员发言与表决权
-/
-- 核对列席者的权利组合，是否实际发言不作条件。
def nonvotingRights_47248d851c8c_11 (attendingWithoutSeat speechRight voteRight : Bool) : Bool :=
  attendingWithoutSeat && speechRight && !voteRight
theorem rule_47248d851c8c_11 : nonvotingRights_47248d851c8c_11 true true false = true ∧ nonvotingRights_47248d851c8c_11 true true true = false := by decide
example : nonvotingRights_47248d851c8c_11 true true false = true := by decide
example : nonvotingRights_47248d851c8c_11 true true true = false := by decide
example : nonvotingRights_47248d851c8c_11 true false false = false := by decide
example : nonvotingRights_47248d851c8c_11 false true false = false := by decide

end LocalLaw.Supplement
