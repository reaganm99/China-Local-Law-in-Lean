import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第四十三条（节选）　在自治区管辖海域内持续使用特定海域不足三个月，可能对国防安全、海上交通安全和其他用海活动造成重大影响的排他性用海活动，参照本条例有关规定办理临时海域使用证。
自治区临时海域使用证
-/
-- 自治区临时海域使用证。限自治区管辖海域的特定海域，连续使用按已满月数计，重大影响可能性依原文所列事项外部判断。
def regionalSeaUse_ed6d36e39005_43 (withinRegion exclusiveUse seriousImpactPossible : Bool) (continuousMonths : Nat) : Bool :=
  withinRegion && exclusiveUse && seriousImpactPossible && decide (continuousMonths < 3)
theorem rule_ed6d36e39005_43 : regionalSeaUse_ed6d36e39005_43 true true true 2 = true ∧ regionalSeaUse_ed6d36e39005_43 true true true 3 = false := by decide
example : regionalSeaUse_ed6d36e39005_43 true true true 2 = true := by decide
example : regionalSeaUse_ed6d36e39005_43 true true true 3 = false := by decide
example : regionalSeaUse_ed6d36e39005_43 false true true 2 = false := by decide
example : regionalSeaUse_ed6d36e39005_43 true true false 2 = false := by decide

end LocalLaw.Supplement
