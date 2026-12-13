import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第二十二条（节选）　人民防空工程应当具有可行的平战功能转换措施，
分项核对（项目要求）
-/
-- 仅译人民防空工程欠缺条文所要求的可行措施的情形，项目归属、可行性由外部确认，不涉及具体措施。
def appliesTo_ff7f1656ee46_22 (coveredProject hasFeasibleMeasures : Bool) : Bool :=
  coveredProject && !hasFeasibleMeasures
theorem rule_ff7f1656ee46_22 (coveredProject hasFeasibleMeasures : Bool) :
    appliesTo_ff7f1656ee46_22 coveredProject hasFeasibleMeasures = true ↔ coveredProject = true ∧ hasFeasibleMeasures = false := by
  simp [appliesTo_ff7f1656ee46_22]
example : appliesTo_ff7f1656ee46_22 true false = true := by decide
example : appliesTo_ff7f1656ee46_22 true true = false := by decide
example : appliesTo_ff7f1656ee46_22 false true = false := by decide
example : appliesTo_ff7f1656ee46_22 false false = false := by decide

end LocalLaw.Supplement
