import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第十九条（节选）　农机事故分为轻微事故、一般事故、重大事故和特大事故四类:（一）轻微事故:轻伤1至2人或者直接经济损失500元以下;（二）一般事故:重伤1至2人，或者轻伤3至10人，或者直接经济损失500元以上5000元以下;（三）重大事故:死亡1至2人，或者重伤3至10人，或轻伤10人以上，或者直接经济损失5000元以上20000元以下;（四）特大事故:死亡3人以上;或者重伤10人以上，或者直接经济损失20000元以上。
农机轻微事故的两个分支
-/
-- 农机轻微事故的两个分支。仅判断第一项的文字条件，存在多个等级同时命中时不作最终分级。
def minorAccident_20cb3e65ad13_19 (lightInjuries directLossYuan : Nat) : Bool :=
  decide (1 ≤ lightInjuries ∧ lightInjuries ≤ 2) || decide (directLossYuan ≤ 500)
theorem rule_20cb3e65ad13_19 : minorAccident_20cb3e65ad13_19 1 501 = true ∧ minorAccident_20cb3e65ad13_19 0 501 = false := by decide
example : minorAccident_20cb3e65ad13_19 1 501 = true := by decide
example : minorAccident_20cb3e65ad13_19 2 800 = true := by decide
example : minorAccident_20cb3e65ad13_19 0 500 = true := by decide
example : minorAccident_20cb3e65ad13_19 0 501 = false := by decide
example : minorAccident_20cb3e65ad13_19 3 501 = false := by decide

end LocalLaw.Supplement
