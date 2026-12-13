import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第二十三条（节选）　用于城乡供水的新设备、新管网或者经改造的原有设备、管网，应当进行清洗、消毒，经具备法定资质的水质检测机构检验水质合格后，方可投入使用。
城乡供水设备管网投用前提
-/
-- 针对城乡供水的新设或改造对象，须完成两项处理且有合资格机构的合格结论。
def appliesTo_447d787a3cf1_23 (newSupply renovated cleaned disinfected qualifiedLab waterPassed : Bool) : Bool :=
  (newSupply || renovated) && cleaned && disinfected && qualifiedLab && waterPassed
theorem rule_447d787a3cf1_23 : appliesTo_447d787a3cf1_23 false true true true true true = true ∧ appliesTo_447d787a3cf1_23 false false true true true true = false := by decide
example : appliesTo_447d787a3cf1_23 false true true true true true = true := by decide
example : appliesTo_447d787a3cf1_23 true false true true true true = true := by decide
example : appliesTo_447d787a3cf1_23 false false true true true true = false := by decide
example : appliesTo_447d787a3cf1_23 false true false true true true = false := by decide
example : appliesTo_447d787a3cf1_23 false true true false true true = false := by decide
example : appliesTo_447d787a3cf1_23 false true true true false true = false := by decide
example : appliesTo_447d787a3cf1_23 false true true true true false = false := by decide

end LocalLaw.Supplement
