import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第四十一条（节选）　执行任务的消防车、救护车、应急抢险工程车、警车以及法律、法规规定的其他应当免收停车费的车辆使用道路停车泊位的，应当给予优先使用，并免收费用。
按条内指引核对完整前件与应办分支
-/
def check_ba7e7447f6be_41 : Rule :=
  ⟨"执行任务的消防车、救护车、应急抢险工程车、警车以及法律、法规规定的其他应当免收停车费的车辆使用道路停车泊位的", "应当给予优先使用，并免收费用", .duty⟩
theorem rule_ba7e7447f6be_41 (e : Evidence) :
    applyRule check_ba7e7447f6be_41 e = result check_ba7e7447f6be_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba7e7447f6be_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba7e7447f6be_41.response = .yes :=
  triggered_iff check_ba7e7447f6be_41 e
example : tests check_ba7e7447f6be_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
