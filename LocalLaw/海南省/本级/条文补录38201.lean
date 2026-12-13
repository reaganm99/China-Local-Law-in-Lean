import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第三十五条（节选）　从境外购买或者通过其他合法途径取得且拟申请办理国际船舶登记的旧船舶，按照有关规定免于办理重点旧机电产品进口许可证。
旧船舶进口许可证的豁免
-/
-- 只译按照有关规定免办重点旧机电产品进口许可证的范围。
def appliesTo_b4a055744cc3_35 (usedVessel boughtAbroad otherLegalAcquisition intendsInternationalRegistration applicableRules : Bool) : Bool :=
  usedVessel && (boughtAbroad || otherLegalAcquisition) && intendsInternationalRegistration && applicableRules
theorem rule_b4a055744cc3_35 : appliesTo_b4a055744cc3_35 true false true true true = true ∧ appliesTo_b4a055744cc3_35 false false true true true = false := by decide
example : appliesTo_b4a055744cc3_35 true false true true true = true := by decide
example : appliesTo_b4a055744cc3_35 true true false true true = true := by decide
example : appliesTo_b4a055744cc3_35 false false true true true = false := by decide
example : appliesTo_b4a055744cc3_35 true false false true true = false := by decide
example : appliesTo_b4a055744cc3_35 true false true false true = false := by decide
example : appliesTo_b4a055744cc3_35 true false true true false = false := by decide

end LocalLaw.Supplement
