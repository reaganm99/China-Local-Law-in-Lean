import Std

/- 《宣纸保护和发展条例》
宣城市人民代表大会常务委员会 · 索引公布日 2018-04-20，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
-/

namespace LocalLaw.«安徽省».«宣城市».«宣纸保护和发展条例»

/- 原文
第四十二条　违反本条例第三十五条规定，有下列行为之一的，由产品质量监督部门按照下列规定处罚：
（一）以假充真，以次充好的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额百分之五十以上三倍以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销营业执照。
（二）冒用或者伪造地理标志产品专用标志；伪造产地，伪造或者冒用他人的厂名、厂址的，责令改正，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销营业执照。
-/

/- 第四十二条第（一）项及第（二）项的罚款金额。以假充真、以次充好的罚款为货值金额的百分之五十至三倍，冒用或伪造相关标志、产地、厂名或厂址的罚款至多等于货值金额 -/
def inferiorOrFakeGoodsFineAmountCompliant (goodsValue fine : Nat) : Prop :=
  goodsValue ≤ 2 * fine ∧ fine ≤ 3 * goodsValue

def falseMarkOrOriginFineAmountCompliant (goodsValue fine : Nat) : Prop :=
  fine ≤ goodsValue

theorem aboveValueFineFailsSecondRange (goodsValue fine : Nat)
    (h : fine > goodsValue) :
    ¬ falseMarkOrOriginFineAmountCompliant goodsValue fine :=
  Nat.not_le_of_gt h

example : inferiorOrFakeGoodsFineAmountCompliant 100 50 ∧
    inferiorOrFakeGoodsFineAmountCompliant 100 300 ∧
    falseMarkOrOriginFineAmountCompliant 100 100 := by
  unfold inferiorOrFakeGoodsFineAmountCompliant falseMarkOrOriginFineAmountCompliant
  decide

example : ¬ inferiorOrFakeGoodsFineAmountCompliant 100 49 ∧
    ¬ inferiorOrFakeGoodsFineAmountCompliant 100 301 ∧
    ¬ falseMarkOrOriginFineAmountCompliant 100 101 := by
  unfold inferiorOrFakeGoodsFineAmountCompliant falseMarkOrOriginFineAmountCompliant
  decide

end LocalLaw.«安徽省».«宣城市».«宣纸保护和发展条例»
