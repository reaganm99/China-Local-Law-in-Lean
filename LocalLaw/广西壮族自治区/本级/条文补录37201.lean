import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第十七条（节选）　经营者的合法权益不受侵犯。经营者对侵犯其合法权益的行为有检举、申诉和控告的权利。
经营者受侵害后的救济方式
-/
-- 核对受侵害的经营者可采用的列明方式，不处理受理结果。
def operatorRemedy_97341722720b_17 (operator rightsInfringed : Bool) (remedy : String) : Bool :=
  operator && rightsInfringed && (["检举", "申诉", "控告"] : List String).contains remedy
theorem rule_97341722720b_17 : operatorRemedy_97341722720b_17 true true "申诉" = true ∧ operatorRemedy_97341722720b_17 true false "控告" = false := by decide
example : operatorRemedy_97341722720b_17 true true "申诉" = true := by decide
example : operatorRemedy_97341722720b_17 true true "检举" = true := by decide
example : operatorRemedy_97341722720b_17 true false "控告" = false := by decide
example : operatorRemedy_97341722720b_17 false true "申诉" = false := by decide
example : operatorRemedy_97341722720b_17 true true "其他" = false := by decide

end LocalLaw.Supplement
