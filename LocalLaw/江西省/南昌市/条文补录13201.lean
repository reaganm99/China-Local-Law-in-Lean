import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第四十四条（节选）　在历史文化名城保护和管理中涉及传统村落、文物保护单位、不可移动文物、近现代工业遗产、古遗址、历史环境要素、非物质文化遗产以及具有历史文化价值和纪念意义的老地名保护的，执行有关法律、法规的规定。
完整前件与适用依据分支
-/
def check_1b54e1fab548_44 : Rule :=
  ⟨"在历史文化名城保护和管理中涉及传统村落、文物保护单位、不可移动文物、近现代工业遗产、古遗址、历史环境要素、非物质文化遗产以及具有历史文化价值和纪念意义的老地名保护的", "执行有关法律、法规的规定", .referral⟩
theorem rule_1b54e1fab548_44 (e : Evidence) :
    applyRule check_1b54e1fab548_44 e = result check_1b54e1fab548_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b54e1fab548_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b54e1fab548_44.response = .yes :=
  triggered_iff check_1b54e1fab548_44 e
example : tests check_1b54e1fab548_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
