import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第十一条（节选）　依法应当服预备役未编入民兵组织的公民，必须到户籍所在地的县（市、市辖区）兵役机关指定的地点进行预备役登记。
公民预备役登记适用
-/
-- 仅判断依法应服预备役且未编入民兵组织的登记义务。
def appliesTo_256171ac2db3_11 (reserveRequired inMilitia : Bool) : Bool :=
  reserveRequired && !inMilitia
theorem rule_256171ac2db3_11 : appliesTo_256171ac2db3_11 true false = true ∧ appliesTo_256171ac2db3_11 false false = false := by decide
example : appliesTo_256171ac2db3_11 true false = true := by decide
example : appliesTo_256171ac2db3_11 false false = false := by decide
example : appliesTo_256171ac2db3_11 true true = false := by decide

end LocalLaw.Supplement
