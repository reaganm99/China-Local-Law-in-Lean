import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第十七条（节选）　投标者和招标者不得采取下列不正当竞争手段串通投标，排挤其他竞争对手的公平竞争：（一）招标者在公开开标之前，开启标书或者将招标底价泄露给投标者；
串通投标的首项情形
-/
-- 限第一项禁止行为并以原文所称串通排挤公平竞争为前提。
def appliesTo_3d6bc906a97c_17 (tenderer beforePublicOpening opensBid disclosesBaseToBidder : Bool) : Bool :=
  tenderer && beforePublicOpening && (opensBid || disclosesBaseToBidder)
theorem rule_3d6bc906a97c_17 : appliesTo_3d6bc906a97c_17 true true false true = true ∧ appliesTo_3d6bc906a97c_17 false true false true = false := by decide
example : appliesTo_3d6bc906a97c_17 true true false true = true := by decide
example : appliesTo_3d6bc906a97c_17 true true true false = true := by decide
example : appliesTo_3d6bc906a97c_17 false true false true = false := by decide
example : appliesTo_3d6bc906a97c_17 true false false true = false := by decide
example : appliesTo_3d6bc906a97c_17 true true false false = false := by decide

end LocalLaw.Supplement
