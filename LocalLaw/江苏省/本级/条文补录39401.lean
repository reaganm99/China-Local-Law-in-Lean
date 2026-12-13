import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第二十九条（节选）　农民个人自繁自用的常规种子有剩余的，可以在当地集贸市场上出售、串换，不需要办理种子生产经营许可证，可以不附标签和使用说明，但其出售、串换的种子数量不应超过其家庭承包土地的年度用种量。
农民个人自用剩余常规种子的当地交易
-/
-- 农民个人自用剩余常规种子的当地交易。限当地集贸市场出售或串换，按相同单位比较交易量与家庭承包土地年度用种量。
def marketSurplus_29db3561825c_29 (individualFarmer surplusForOwnUse localMarket : Bool) (annualNeed traded : Nat) : Bool :=
  individualFarmer && surplusForOwnUse && localMarket && decide (traded ≤ annualNeed)
theorem rule_29db3561825c_29 : marketSurplus_29db3561825c_29 true true true 100 100 = true ∧ marketSurplus_29db3561825c_29 true true true 100 101 = false := by decide
example : marketSurplus_29db3561825c_29 true true true 100 100 = true := by decide
example : marketSurplus_29db3561825c_29 true true true 100 10 = true := by decide
example : marketSurplus_29db3561825c_29 true true true 100 101 = false := by decide
example : marketSurplus_29db3561825c_29 true true false 100 10 = false := by decide
example : marketSurplus_29db3561825c_29 false true true 100 99 = false := by decide

end LocalLaw.Supplement
