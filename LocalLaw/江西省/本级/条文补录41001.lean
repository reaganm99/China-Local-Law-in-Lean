import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第七十八条（节选）　乘车人携带易燃易爆等危险物品的，处五十元罚款。
乘车人携带危险物品的罚款
-/
-- 乘车人携带危险物品的罚款。仅判断本条适用人员、行为及规定金额。
def passengerFine_618dfc6ecd17_78 (passenger carryingDangerousGoods : Bool) (yuan : Nat) : Bool :=
  passenger && carryingDangerousGoods && yuan == 50
theorem rule_618dfc6ecd17_78 : passengerFine_618dfc6ecd17_78 true true 50 = true ∧ passengerFine_618dfc6ecd17_78 true false 50 = false := by decide
example : passengerFine_618dfc6ecd17_78 true true 50 = true := by decide
example : passengerFine_618dfc6ecd17_78 true false 50 = false := by decide
example : passengerFine_618dfc6ecd17_78 true true 49 = false := by decide
example : passengerFine_618dfc6ecd17_78 true true 51 = false := by decide

end LocalLaw.Supplement
