import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第八条（节选）　在下列范围内，不得进行挖砂、采石、取土、倾倒废弃物、实施爆破作业等活动：（一）大中型公路桥梁和渡口周围二百米；（二）小型公路桥梁周围一百米；
不同规模公路桥梁及渡口周边采石限制
-/
-- 不同规模公路桥梁及渡口周边采石限制。仅对第一、二项核对，按与相应设施的整米距离分组。
def bridgeQuarry_aafcd7199ffd_8 (largeOrMediumOrFerry smallBridge quarrying : Bool) (metres : Nat) : Bool :=
  quarrying && ((largeOrMediumOrFerry && decide (metres ≤ 200)) || (smallBridge && decide (metres ≤ 100)))
theorem rule_aafcd7199ffd_8 : bridgeQuarry_aafcd7199ffd_8 true false true 200 = true ∧ bridgeQuarry_aafcd7199ffd_8 true false true 201 = false := by decide
example : bridgeQuarry_aafcd7199ffd_8 true false true 200 = true := by decide
example : bridgeQuarry_aafcd7199ffd_8 false true true 100 = true := by decide
example : bridgeQuarry_aafcd7199ffd_8 true false true 201 = false := by decide
example : bridgeQuarry_aafcd7199ffd_8 false true true 101 = false := by decide
example : bridgeQuarry_aafcd7199ffd_8 false false true 1 = false := by decide
example : bridgeQuarry_aafcd7199ffd_8 true false false 1 = false := by decide

end LocalLaw.Supplement
