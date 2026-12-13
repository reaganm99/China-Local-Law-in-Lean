import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第二十条（节选）　按照前款规定不能确定管理责任人的，由城市管理行政主管部门确定管理责任人。
按条内指引核对完整前件与指定办理分支
-/
def check_4bf8addc7eae_20 : Rule :=
  ⟨"按照前款规定不能确定管理责任人的", "由城市管理行政主管部门确定管理责任人", .assignment⟩
theorem rule_4bf8addc7eae_20 (e : Evidence) :
    applyRule check_4bf8addc7eae_20 e = result check_4bf8addc7eae_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4bf8addc7eae_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4bf8addc7eae_20.response = .yes :=
  triggered_iff check_4bf8addc7eae_20 e
example : tests check_4bf8addc7eae_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
