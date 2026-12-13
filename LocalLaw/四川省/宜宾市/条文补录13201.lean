import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第四十五条（节选）　违反本条例第二十二条第二款规定，在经申请列入名录的老窖池、老作坊、酿酒遗址和贮酒场所周边一百米内新建、改建、扩建污染环境的设施，或者进行化工、印染、喷涂、养殖等影响其安全及生态环境的生产、商业等活动的，由有关的行政主管部门依法处理。
完整前件与指定办理分支
-/
def check_bfd71880517c_45 : Rule :=
  ⟨"违反本条例第二十二条第二款规定，在经申请列入名录的老窖池、老作坊、酿酒遗址和贮酒场所周边一百米内新建、改建、扩建污染环境的设施，或者进行化工、印染、喷涂、养殖等影响其安全及生态环境的生产、商业等活动的", "由有关的行政主管部门依法处理", .assignment⟩
theorem rule_bfd71880517c_45 (e : Evidence) :
    applyRule check_bfd71880517c_45 e = result check_bfd71880517c_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bfd71880517c_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bfd71880517c_45.response = .yes :=
  triggered_iff check_bfd71880517c_45 e
example : tests check_bfd71880517c_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
