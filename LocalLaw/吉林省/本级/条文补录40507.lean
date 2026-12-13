import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第三十一条（节选）　在远湖区内堆放工业废渣及其他有毒有害废弃物，必须采取有效的防渗、防溢措施，否则不准堆放。
远湖区堆放废弃物的限制
-/
-- 只判断两类废弃物堆放时任一有效措施缺失的禁止分支。
def appliesTo_bed2be018281_31 (farLakeZone industrialSlag otherToxicWaste seepageControl overflowControl : Bool) : Bool :=
  farLakeZone && (industrialSlag || otherToxicWaste) && (!seepageControl || !overflowControl)
theorem rule_bed2be018281_31 : appliesTo_bed2be018281_31 true false true false false = true ∧ appliesTo_bed2be018281_31 false false true false false = false := by decide
example : appliesTo_bed2be018281_31 true false true false false = true := by decide
example : appliesTo_bed2be018281_31 true true false false false = true := by decide
example : appliesTo_bed2be018281_31 false false true false false = false := by decide
example : appliesTo_bed2be018281_31 true false false false false = false := by decide
example : appliesTo_bed2be018281_31 true false true true true = false := by decide

end LocalLaw.Supplement
