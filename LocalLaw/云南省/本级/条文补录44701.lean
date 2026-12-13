import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第十七条（节选）　其他电力设施保护区：（一）发电厂、变电站、换流站、开关站等厂（站）保护区：厂、站围墙外延伸3米所形成的区域；
其他电力设施第一项厂站保护范围
-/
-- 其他电力设施第一项厂站保护范围。仅核对所列厂站围墙向外的横向距离，单位厘米。
def plantFence_b5cedd6ce132_17 (listedStation : Bool) (outsideCm : Nat) : Bool :=
  listedStation && decide (outsideCm ≤ 300)
theorem rule_b5cedd6ce132_17 : plantFence_b5cedd6ce132_17 true 0 = true ∧ plantFence_b5cedd6ce132_17 true 301 = false := by decide
example : plantFence_b5cedd6ce132_17 true 0 = true := by decide
example : plantFence_b5cedd6ce132_17 true 300 = true := by decide
example : plantFence_b5cedd6ce132_17 true 301 = false := by decide
example : plantFence_b5cedd6ce132_17 false 5 = false := by decide

end LocalLaw.Supplement
