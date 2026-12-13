import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第三十六条（节选）　高新技术企业及国家鼓励类投资项目，除享受国家有关优惠政策外，给予一定试产期的优惠待遇。
试产期优惠适用对象
-/
-- 限给予试产期优惠的两类对象，不设具体期限或金额。
def appliesTo_0a3fa4418af9_36 (highTechEnterprise nationallyEncouragedInvestment : Bool) : Bool :=
  highTechEnterprise || nationallyEncouragedInvestment
theorem rule_0a3fa4418af9_36 : appliesTo_0a3fa4418af9_36 false true = true ∧ appliesTo_0a3fa4418af9_36 false false = false := by decide
example : appliesTo_0a3fa4418af9_36 false true = true := by decide
example : appliesTo_0a3fa4418af9_36 true false = true := by decide
example : appliesTo_0a3fa4418af9_36 false false = false := by decide

end LocalLaw.Supplement
