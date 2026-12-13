import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第四十九条（节选）　遇到抢险救灾等紧急情况，必须修剪或者砍伐树木的，可以先行处理，及时向当地园林部门报告。
按条内指引核对完整前件与可选分支
-/
def check_0e413a032353_49 : Rule :=
  ⟨"遇到抢险救灾等紧急情况，必须修剪或者砍伐树木的", "可以先行处理，及时向当地园林部门报告", .option⟩
theorem rule_0e413a032353_49 (e : Evidence) :
    applyRule check_0e413a032353_49 e = result check_0e413a032353_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e413a032353_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e413a032353_49.response = .yes :=
  triggered_iff check_0e413a032353_49 e
example : tests check_0e413a032353_49 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
