import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第二十八条（节选）　台湾同胞以外的投资者以资金、技术、良种等到农业合作试验区从事农业生产经营的，享受本条例规定的优惠待遇。
农业合作试验区经营优惠
-/
-- 投资方式限原文资金技术良种等，处理在区内从事农业生产经营的优惠资格。
def appliesTo_f121466f2ac8_28 (nonTaiwanInvestor investmentAsListed insideZone agriculturalBusiness : Bool) : Bool :=
  nonTaiwanInvestor && investmentAsListed && insideZone && agriculturalBusiness
theorem rule_f121466f2ac8_28 : appliesTo_f121466f2ac8_28 true true true true = true ∧ appliesTo_f121466f2ac8_28 false true true true = false := by decide
example : appliesTo_f121466f2ac8_28 true true true true = true := by decide
example : appliesTo_f121466f2ac8_28 false true true true = false := by decide
example : appliesTo_f121466f2ac8_28 true false true true = false := by decide
example : appliesTo_f121466f2ac8_28 true true false true = false := by decide
example : appliesTo_f121466f2ac8_28 true true true false = false := by decide

end LocalLaw.Supplement
