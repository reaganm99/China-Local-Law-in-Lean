import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第五十六条（节选）　禁止从事下列危及高速公路隧道安全的行为：（一）在隧道上方和洞口外一百米范围内挖砂、采石、取土、倾倒废弃物、爆破作业等；
高速公路隧道周围倾倒废弃物禁令
-/
-- 高速公路隧道周围倾倒废弃物禁令。限第一项危及隧道安全的倾倒，按所列位置与整米距离判断。
def expresswayTunnelDumping_da3c012ad40b_56 (aboveTunnel outsideEntrance threatensSafety wasteDumping : Bool) (distanceM : Nat) : Bool :=
  (aboveTunnel || outsideEntrance) && threatensSafety && wasteDumping && decide (distanceM ≤ 100)
theorem rule_da3c012ad40b_56 : expresswayTunnelDumping_da3c012ad40b_56 true false true true 100 = true ∧ expresswayTunnelDumping_da3c012ad40b_56 false true true true 101 = false := by decide
example : expresswayTunnelDumping_da3c012ad40b_56 true false true true 100 = true := by decide
example : expresswayTunnelDumping_da3c012ad40b_56 false true true true 99 = true := by decide
example : expresswayTunnelDumping_da3c012ad40b_56 false true true true 101 = false := by decide
example : expresswayTunnelDumping_da3c012ad40b_56 false false true true 50 = false := by decide
example : expresswayTunnelDumping_da3c012ad40b_56 true false false true 2 = false := by decide
example : expresswayTunnelDumping_da3c012ad40b_56 true false true false 3 = false := by decide

end LocalLaw.Supplement
