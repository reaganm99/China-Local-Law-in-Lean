import Std

/- 《河北省反不正当竞争条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-03-28
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
-/

namespace LocalLaw.«河北省».«本级».«河北省反不正当竞争条例»

/- 原文
第二十条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。
有以下情形之一的，不属于不正当竞争行为：
（一）销售鲜活商品；
（二）处理有效期限即将到期的商品或者其他积压的商品；
（三）季节性降价；
（四）因清偿债务、转产、歇业降价销售商品。
-/

/- 以排挤对手为目的低于成本销售商品。同时检查销售价格、成本、排挤目的以及列举的例外 -/
inductive SaleCircumstance where
  | ordinary
  | freshGoods
  | nearExpiryOrOverstock
  | seasonalDiscount
  | debtRepaymentOrConversionOrClosure

def prohibitedBelowCost (price cost : Nat) (exclusionaryIntent : Bool)
    (circumstance : SaleCircumstance) : Bool :=
  match circumstance with
  | .ordinary => decide (price < cost) && exclusionaryIntent
  | _ => false

theorem seasonalDiscountException (price cost : Nat) (exclusionaryIntent : Bool) :
    prohibitedBelowCost price cost exclusionaryIntent .seasonalDiscount = false := rfl

example : prohibitedBelowCost 4 5 true .ordinary = true := by decide
example : prohibitedBelowCost 5 5 true .ordinary = false := by decide
example : prohibitedBelowCost 4 5 true .freshGoods = false := by decide

/- 原文
第四十三条　经营者违反本条例第十九条、第二十条规定的，没收违法所得，可并处违法所得五倍以下罚款；情节严重的，责令停业整顿。
-/

/- 第十九条或第二十条违法行为的并处罚款。违反任一指定条文时可以并处罚款，数额不超过违法所得五倍 -/
def withinAdditionalFineLimit (violates19 violates20 : Bool) (proceeds fine : Nat) : Bool :=
  (violates19 || violates20) && decide (fine ≤ 5 * proceeds)

theorem fineAtLimitAndBeyond (proceeds : Nat) :
    withinAdditionalFineLimit false true proceeds (5 * proceeds) = true ∧
      withinAdditionalFineLimit false true proceeds (5 * proceeds + 1) = false := by
  simp [withinAdditionalFineLimit]

example : withinAdditionalFineLimit true false 4 20 = true := by decide
example : withinAdditionalFineLimit false false 4 20 = false := by decide
example : withinAdditionalFineLimit false true 4 21 = false := by decide

end LocalLaw.«河北省».«本级».«河北省反不正当竞争条例»
