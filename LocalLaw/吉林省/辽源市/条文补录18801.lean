import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第五十七条（节选）　自行退出或者强制退出供热市场的供热经营企业，其企业资产的转让由企业自主决定；
事项与原文指定办理方
-/
def check_8899824e13c3_57 : Rule :=
  ⟨"自行退出或者强制退出供热市场的供热经营企业，其企业资产的转让", "由企业自主决定", .assignment⟩
theorem rule_8899824e13c3_57 (e : Evidence) :
    applyRule check_8899824e13c3_57 e = result check_8899824e13c3_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8899824e13c3_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8899824e13c3_57.response = .yes :=
  triggered_iff check_8899824e13c3_57 e
example : tests check_8899824e13c3_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
