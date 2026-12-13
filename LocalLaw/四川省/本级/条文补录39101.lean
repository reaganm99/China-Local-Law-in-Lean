import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第三十四条（节选）　房地产经营者与房屋买受人订立商品房买卖合同前，以"诚信金"、"排号费"、"预购订金"等形式向买受人收取的费用，收取后买受人改变购买意愿的，经营者应当全额退还。
订立商品房买卖合同前收费的全额退还
-/
-- 订立商品房买卖合同前收费的全额退还。限收款后买受人改变购买意愿的情形。
def refund_4ba3cd5029e6_34 (preContract changeOfMind coveredFee : Bool) (received returned : Nat) : Bool :=
  preContract && changeOfMind && coveredFee && received == returned
theorem rule_4ba3cd5029e6_34 : refund_4ba3cd5029e6_34 true true true 120 120 = true ∧ refund_4ba3cd5029e6_34 true true true 120 119 = false := by decide
example : refund_4ba3cd5029e6_34 true true true 120 120 = true := by decide
example : refund_4ba3cd5029e6_34 true true true 120 119 = false := by decide
example : refund_4ba3cd5029e6_34 false true true 120 120 = false := by decide
example : refund_4ba3cd5029e6_34 true false true 120 120 = false := by decide

end LocalLaw.Supplement
