import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第十二条（节选）　职工代表因参加职工代表大会及其组织的活动而占用法定工作时间的，其工资福利等待遇不受影响。
参会占用工时待遇保障
-/
-- 核对待遇不受影响的启动条件。工时须由该次会议或大会组织的活动占用。
def repBenefits_4b53a8c74d37_12 (delegate congress organizedActivity statutoryWorkTime : Bool) : Bool :=
  delegate && (congress || organizedActivity) && statutoryWorkTime
theorem rule_4b53a8c74d37_12 : repBenefits_4b53a8c74d37_12 true true false true = true ∧ repBenefits_4b53a8c74d37_12 true false false true = false := by decide
example : repBenefits_4b53a8c74d37_12 true true false true = true := by decide
example : repBenefits_4b53a8c74d37_12 true false false true = false := by decide
example : repBenefits_4b53a8c74d37_12 false true false true = false := by decide
example : repBenefits_4b53a8c74d37_12 true false true false = false := by decide

end LocalLaw.Supplement
