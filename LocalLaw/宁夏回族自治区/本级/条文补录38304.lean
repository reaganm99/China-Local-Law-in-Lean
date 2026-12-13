import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第三十八条（节选）　对最低生活保障对象、最低生活保障边缘家庭、刚性支出困难家庭、防止返贫监测对象中有劳动能力并处于失业状态的人员，通过贷款贴息、社会保险补贴、岗位补贴、培训补贴、费用减免、公益性岗位安置、促进企业事业单位吸纳就业等方式，给予就业救助。
就业救助的四类困难对象
-/
-- 四类对象均须有劳动能力且失业，具体援助方式另核。
def appliesTo_719fa6e5c2d3_38 (minimumIncome nearMinimumHousehold highExpenseHousehold povertyMonitoring ableToWork unemployed : Bool) : Bool :=
  (minimumIncome || nearMinimumHousehold || highExpenseHousehold || povertyMonitoring) && ableToWork && unemployed
theorem rule_719fa6e5c2d3_38 : appliesTo_719fa6e5c2d3_38 false false false true true true = true ∧ appliesTo_719fa6e5c2d3_38 false false false false true true = false := by decide
example : appliesTo_719fa6e5c2d3_38 false false false true true true = true := by decide
example : appliesTo_719fa6e5c2d3_38 false false true false true true = true := by decide
example : appliesTo_719fa6e5c2d3_38 false true false false true true = true := by decide
example : appliesTo_719fa6e5c2d3_38 true false false false true true = true := by decide
example : appliesTo_719fa6e5c2d3_38 false false false false true true = false := by decide
example : appliesTo_719fa6e5c2d3_38 false false false true false true = false := by decide
example : appliesTo_719fa6e5c2d3_38 false false false true true false = false := by decide

end LocalLaw.Supplement
