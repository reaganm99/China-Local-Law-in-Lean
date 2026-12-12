import Std

/- 《上海市反不正当竞争条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285b84311ad8
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
-/

namespace LocalLaw.«上海市».«上海市反不正当竞争条例»

/- 原文
第十六条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。但有下列情形之一的除外：
（一）销售鲜活商品；
（二）处理有效期限即将到期的商品或者其他积压的商品；
（三）季节性降价；
（四）因清偿债务、转产、歇业、拆迁降价销售商品。
-/

/- 第十六条低价销售及法定例外。以下模型比较价格与成本，并分别记录排挤目的与是否存在任一列举例外。 -/
def belowCostSaleProhibited (price cost : Nat) (exclusionaryPurpose listedException : Bool) : Bool :=
  decide (price < cost) && exclusionaryPurpose && !listedException

theorem belowCostWithoutExceptionProhibited (price cost : Nat) (h : price < cost) :
    belowCostSaleProhibited price cost true false = true := by
  simp [belowCostSaleProhibited, h]

example : belowCostSaleProhibited 99 100 true false = true := by decide
example : belowCostSaleProhibited 99 100 true true = false := by decide
example : belowCostSaleProhibited 100 100 true false = false := by decide

/- 原文
第二十八条　本条例所称情节严重是指下列之一的情形：
（一）违法经营额在五十万元以上或者违法所得在五万元以上的，但违反本条例第十条规定，其违法经营额在二十万元以上或者违法所得在二万元以上的；
（二）因不正当竞争行为受行政处罚未满一年又从事不正当竞争行为的；
（三）利用职权进行不正当竞争行为，牟取经济利益五万元以上的；
（四）给被侵权者造成重大经济损失或者严重后果的。
-/

/- 第二十八条第一项金额标准。金额以元计，按是否违反第十条选取经营额和违法所得门槛。 -/
def seriousByAmount (articleTen : Bool) (turnover income : Nat) : Bool :=
  if articleTen then decide (200000 ≤ turnover ∨ 20000 ≤ income)
  else decide (500000 ≤ turnover ∨ 50000 ≤ income)

theorem articleTenIncomeThresholdSuffices (turnover income : Nat) (h : 20000 ≤ income) :
    seriousByAmount true turnover income = true := by
  simp [seriousByAmount, h]

example : seriousByAmount true 0 20000 = true := by decide
example : seriousByAmount false 0 20000 = false := by decide
example : seriousByAmount false 500000 0 = true := by decide

end LocalLaw.«上海市».«上海市反不正当竞争条例»
