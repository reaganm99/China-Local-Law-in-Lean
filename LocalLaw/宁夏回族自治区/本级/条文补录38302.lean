import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第十六条（节选）　投标者不得采取下列手段串通投标，损害招标人的利益或者社会公共利益：（一）互相串通，共同抬高或者压低投标报价；
串通报价的禁止情形
-/
-- 仅核对第一项共同抬高或压低报价且损害列明利益的情形。
def appliesTo_3d6bc906a97c_16 (bidder collusion jointlyRaise jointlyLower harmsTenderer harmsPublic : Bool) : Bool :=
  bidder && collusion && (jointlyRaise || jointlyLower) && (harmsTenderer || harmsPublic)
theorem rule_3d6bc906a97c_16 : appliesTo_3d6bc906a97c_16 true true false true false true = true ∧ appliesTo_3d6bc906a97c_16 false true false true false true = false := by decide
example : appliesTo_3d6bc906a97c_16 true true false true false true = true := by decide
example : appliesTo_3d6bc906a97c_16 true true false true true false = true := by decide
example : appliesTo_3d6bc906a97c_16 true true true false false true = true := by decide
example : appliesTo_3d6bc906a97c_16 true true true false true false = true := by decide
example : appliesTo_3d6bc906a97c_16 false true false true false true = false := by decide
example : appliesTo_3d6bc906a97c_16 true false false true false true = false := by decide
example : appliesTo_3d6bc906a97c_16 true true false false false true = false := by decide
example : appliesTo_3d6bc906a97c_16 true true false true false false = false := by decide

end LocalLaw.Supplement
