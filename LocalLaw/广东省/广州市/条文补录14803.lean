import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第三十七条（节选）　养老机构暂停、终止养老服务或者租赁养老服务场地（设施）到期不再续租的，应当于六十日前向养老机构备案的民政部门提交入住老年人的安置方案，相关安置责任和费用由养老机构承担。
完整前件与应办分支
-/
def check_9082bdd79955_37 : Rule :=
  ⟨"养老机构暂停、终止养老服务或者租赁养老服务场地（设施）到期不再续租的", "应当于六十日前向养老机构备案的民政部门提交入住老年人的安置方案，相关安置责任和费用由养老机构承担", .duty⟩
theorem rule_9082bdd79955_37 (e : Evidence) :
    applyRule check_9082bdd79955_37 e = result check_9082bdd79955_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9082bdd79955_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9082bdd79955_37.response = .yes :=
  triggered_iff check_9082bdd79955_37 e
example : tests check_9082bdd79955_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
