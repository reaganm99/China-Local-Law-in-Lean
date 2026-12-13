import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第三十六条（节选）　本省的有关法规与本条例相抵触的，以本条例为准。
本省有关法规冲突的适用
-/
-- 只处理本省有关法规抵触时优先适用本条例的明文分支。
def appliesTo_0ba4a75d5e8c_36 (provincialRule conflictsWithThis : Bool) : Bool :=
  provincialRule && conflictsWithThis
theorem rule_0ba4a75d5e8c_36 : appliesTo_0ba4a75d5e8c_36 true true = true ∧ appliesTo_0ba4a75d5e8c_36 false true = false := by decide
example : appliesTo_0ba4a75d5e8c_36 true true = true := by decide
example : appliesTo_0ba4a75d5e8c_36 false true = false := by decide
example : appliesTo_0ba4a75d5e8c_36 true false = false := by decide

end LocalLaw.Supplement
