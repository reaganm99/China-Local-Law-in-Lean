import Std

/- 《宁夏回族自治区反不正当竞争条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2012-03-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区反不正当竞争条例»

/- 原文
第八条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。
有下列情形之一的，不属于不正当竞争行为：
（一）销售鲜活商品；
（二）处理有效期限即将到期的商品或者其他积压的商品；
（三）季节性降价；
（四）因清偿债务、转产、歇业降价销售商品。
-/

/- 全条。以排挤竞争对手为目的且低于成本的销售，若不属于四项例外，即触发本条禁止。 -/
def belowCostSaleProhibited (price cost : Nat) (exclusionPurpose freshGoods
    nearExpiryOrBacklogged seasonal debtConversionOrClosure : Bool) : Prop :=
  price < cost ∧ exclusionPurpose = true ∧ freshGoods = false ∧
    nearExpiryOrBacklogged = false ∧ seasonal = false ∧ debtConversionOrClosure = false

theorem seasonalReductionException (price cost : Nat)
    (exclusionPurpose freshGoods nearExpiryOrBacklogged debtConversionOrClosure : Bool) :
    ¬ belowCostSaleProhibited price cost exclusionPurpose freshGoods
      nearExpiryOrBacklogged true debtConversionOrClosure := by
  simp [belowCostSaleProhibited]

example : belowCostSaleProhibited 9 10 true false false false false := by
  unfold belowCostSaleProhibited
  decide

example : ¬ belowCostSaleProhibited 10 10 true false false false false := by
  unfold belowCostSaleProhibited
  decide

/- 原文
第二十八条　监督检查部门工作人员在检查不正当竞争行为时，执法人员不得少于两人，并应当向当事人或者有关人员出示检查证件；经营者有商业秘密的，应当为其保密。
-/

/- 全条。检查时执法人员至少两人，且应出示检查证件；存在商业秘密时还须保密。 -/
def inspectionCompliant (officers : Nat) (credentialsShown hasTradeSecret
    secrecyPreserved : Bool) : Prop :=
  2 ≤ officers ∧ credentialsShown = true ∧
    (hasTradeSecret = true → secrecyPreserved = true)

theorem oneOfficerInsufficient (credentialsShown hasTradeSecret secrecyPreserved : Bool) :
    ¬ inspectionCompliant 1 credentialsShown hasTradeSecret secrecyPreserved := by
  intro compliant
  have impossible : ¬ (2 ≤ (1 : Nat)) := by decide
  exact impossible compliant.1

example : inspectionCompliant 2 true false false := by
  unfold inspectionCompliant
  decide

example : ¬ inspectionCompliant 2 true true false := by
  unfold inspectionCompliant
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区反不正当竞争条例»
