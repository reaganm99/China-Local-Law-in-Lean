import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第十九条（节选）　具有上述情形之一，属于国家级、省级代表性传承人的，由自治州、县（市）文化主管部门逐级上报，提出取消该项目代表性传承人资格的建议。
按条内指引核对完整前件与指定办理分支
-/
def check_5ec0b2def8e8_19 : Rule :=
  ⟨"具有上述情形之一，属于国家级、省级代表性传承人的", "由自治州、县（市）文化主管部门逐级上报，提出取消该项目代表性传承人资格的建议", .assignment⟩
theorem rule_5ec0b2def8e8_19 (e : Evidence) :
    applyRule check_5ec0b2def8e8_19 e = result check_5ec0b2def8e8_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ec0b2def8e8_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ec0b2def8e8_19.response = .yes :=
  triggered_iff check_5ec0b2def8e8_19 e
example : tests check_5ec0b2def8e8_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
