import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第三十条（节选）　被判处有期徒刑、拘役而没有附加剥夺政治权利的人，在执行地所在选区登记。
服刑地选区登记条件
-/
-- 有期徒刑或拘役限原文刑种，判断在执行地所在选区登记的分支。
def appliesTo_9ec180083ac7_30 (imprisonment detention politicalRightsRemoved : Bool) : Bool :=
  (imprisonment || detention) && !politicalRightsRemoved
theorem rule_9ec180083ac7_30 : appliesTo_9ec180083ac7_30 false true false = true ∧ appliesTo_9ec180083ac7_30 false false false = false := by decide
example : appliesTo_9ec180083ac7_30 false true false = true := by decide
example : appliesTo_9ec180083ac7_30 true false false = true := by decide
example : appliesTo_9ec180083ac7_30 false false false = false := by decide
example : appliesTo_9ec180083ac7_30 false true true = false := by decide

end LocalLaw.Supplement
