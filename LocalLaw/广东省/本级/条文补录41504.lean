import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第十三条（节选）　欠缴养老保险费、又没有能力补缴的单位，可用固定资产或实物变现抵缴。
养老保险欠费抵缴途径
-/
-- 仅判断准许单位将资产变现抵缴的条件。
def appliesTo_dbc68c29efae_13 (employer arrears cannotRepay realizedFixedAssets realizedGoods : Bool) : Bool :=
  employer && arrears && cannotRepay && (realizedFixedAssets || realizedGoods)
theorem rule_dbc68c29efae_13 : appliesTo_dbc68c29efae_13 true true true false true = true ∧ appliesTo_dbc68c29efae_13 false true true false true = false := by decide
example : appliesTo_dbc68c29efae_13 true true true false true = true := by decide
example : appliesTo_dbc68c29efae_13 true true true true false = true := by decide
example : appliesTo_dbc68c29efae_13 false true true false true = false := by decide
example : appliesTo_dbc68c29efae_13 true false true false true = false := by decide
example : appliesTo_dbc68c29efae_13 true true false false true = false := by decide
example : appliesTo_dbc68c29efae_13 true true true false false = false := by decide

end LocalLaw.Supplement
