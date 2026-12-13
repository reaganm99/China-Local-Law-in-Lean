import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第十五条（节选）　灵活就业人员持有效身份证件和相关资料到当地医疗保险经办机构申请办理职工基本医疗保险参保登记手续。
灵活就业参保登记申请
-/
-- 判定申请主体、材料、经办地和申请险种是否具备，申请结果另计。
def enrollRequest_0900a18a86fb_15 (flexibleWorker validID relevantDocuments localAgent employeePlanRequest : Bool) : Bool :=
  flexibleWorker && validID && relevantDocuments && localAgent && employeePlanRequest
theorem rule_0900a18a86fb_15 : enrollRequest_0900a18a86fb_15 true true true true true = true ∧ enrollRequest_0900a18a86fb_15 true false true true true = false := by decide
example : enrollRequest_0900a18a86fb_15 true true true true true = true := by decide
example : enrollRequest_0900a18a86fb_15 true false true true true = false := by decide
example : enrollRequest_0900a18a86fb_15 true true false true true = false := by decide
example : enrollRequest_0900a18a86fb_15 true true true false true = false := by decide
example : enrollRequest_0900a18a86fb_15 true true true true false = false := by decide

end LocalLaw.Supplement
