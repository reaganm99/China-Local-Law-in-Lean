import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第二十九条（节选）　商品房预售款是预购人依照合同的约定，预先支付给预售人，在商品房竣工验收交付使用前用作该商品房建设费用的款项。
预售款的定义要素
-/
-- 核对相同商品房的付款双方、合同、使用时段和用途。
def appliesTo_104061040fa4_29 (buyerPrepaidSeller perContract beforeAcceptanceAndDelivery constructionOfThisProperty : Bool) : Bool :=
  buyerPrepaidSeller && perContract && beforeAcceptanceAndDelivery && constructionOfThisProperty
theorem rule_104061040fa4_29 : appliesTo_104061040fa4_29 true true true true = true ∧ appliesTo_104061040fa4_29 false true true true = false := by decide
example : appliesTo_104061040fa4_29 true true true true = true := by decide
example : appliesTo_104061040fa4_29 false true true true = false := by decide
example : appliesTo_104061040fa4_29 true false true true = false := by decide
example : appliesTo_104061040fa4_29 true true false true = false := by decide
example : appliesTo_104061040fa4_29 true true true false = false := by decide

end LocalLaw.Supplement
