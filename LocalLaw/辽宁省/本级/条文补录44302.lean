import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第十一条（节选）　小型畜禽定点屠宰点应当具备待宰间、屠宰间及必要的屠宰设备，有经考核合格的屠宰技术人员和专、兼职肉品品质检验人员，有符合环境保护要求的污染防治设施和无害化处理设施，并符合卫生防疫规定。
小型定点屠宰点人员条件
-/
-- 限列明的人员资格部分，须有考核合格的屠宰技术人员以及专职或兼职肉品品质检验人员，其他场地及环保条件另计。
def appliesTo_c7178334f4ab_11 (qualifiedTechnicians fullTimeInspector partTimeInspector : Bool) : Bool :=
  qualifiedTechnicians && (fullTimeInspector || partTimeInspector)
theorem rule_c7178334f4ab_11 : appliesTo_c7178334f4ab_11 true false true = true ∧ appliesTo_c7178334f4ab_11 false false true = false := by decide
example : appliesTo_c7178334f4ab_11 true false true = true := by decide
example : appliesTo_c7178334f4ab_11 true true false = true := by decide
example : appliesTo_c7178334f4ab_11 false false true = false := by decide
example : appliesTo_c7178334f4ab_11 true false false = false := by decide

end LocalLaw.Supplement
