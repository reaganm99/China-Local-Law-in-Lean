import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第十五条（节选）　捐赠建设的工程项目，由受赠人对工程项目的兴建和管理负责；但是，捐赠协议另有约定的，从其约定。
捐赠建设工程受赠人默认责任
-/
-- 核对受赠人负责兴建和管理的一般情形，捐赠协议另有约定时由该约定处理。
def appliesTo_2e8ccd247d08_15 (donatedProject recipient differentAgreement : Bool) : Bool :=
  donatedProject && recipient && !differentAgreement
theorem rule_2e8ccd247d08_15 : appliesTo_2e8ccd247d08_15 true true false = true ∧ appliesTo_2e8ccd247d08_15 false true false = false := by decide
example : appliesTo_2e8ccd247d08_15 true true false = true := by decide
example : appliesTo_2e8ccd247d08_15 false true false = false := by decide
example : appliesTo_2e8ccd247d08_15 true false false = false := by decide
example : appliesTo_2e8ccd247d08_15 true true true = false := by decide

end LocalLaw.Supplement
