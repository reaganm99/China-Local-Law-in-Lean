import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第十五条（节选）　代表性传承人因年龄、健康等原因丧失传承、传播能力的，由市、旗县级文化和旅游主管部门终止其代表性传承人资格，授予其非物质文化遗产代表性传承人荣誉称号，继续发放代表性传承人固定补助，重新认定该项目代表性传承人。
分句明示条件·完整前件与指定办理分支
-/
def check_66e3dd7090ab_15 : Rule :=
  ⟨"代表性传承人因年龄、健康等原因丧失传承、传播能力的", "由市、旗县级文化和旅游主管部门终止其代表性传承人资格，授予其非物质文化遗产代表性传承人荣誉称号，继续发放代表性传承人固定补助，重新认定该项目代表性传承人", .assignment⟩
theorem rule_66e3dd7090ab_15 (e : Evidence) :
    applyRule check_66e3dd7090ab_15 e = result check_66e3dd7090ab_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_66e3dd7090ab_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_66e3dd7090ab_15.response = .yes :=
  triggered_iff check_66e3dd7090ab_15 e
example : tests check_66e3dd7090ab_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
