import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第十三条（节选）　承包方对所承包的资源、资产，享有生产经营决策权、产品处分权和收益权，但不准改变合同约定的用途。
承包经营权利的用途限制
-/
-- 限所承包的资源和资产，行使原文权利时不得改变合同用途。
def appliesTo_77494c24e603_13 (contractedAsset productionDecision productDisposal incomeRight changesAgreedUse : Bool) : Bool :=
  contractedAsset && (productionDecision || productDisposal || incomeRight) && !changesAgreedUse
theorem rule_77494c24e603_13 : appliesTo_77494c24e603_13 true false false true false = true ∧ appliesTo_77494c24e603_13 false false false true false = false := by decide
example : appliesTo_77494c24e603_13 true false false true false = true := by decide
example : appliesTo_77494c24e603_13 true false true false false = true := by decide
example : appliesTo_77494c24e603_13 true true false false false = true := by decide
example : appliesTo_77494c24e603_13 false false false true false = false := by decide
example : appliesTo_77494c24e603_13 true false false false false = false := by decide
example : appliesTo_77494c24e603_13 true false false true true = false := by decide

end LocalLaw.Supplement
