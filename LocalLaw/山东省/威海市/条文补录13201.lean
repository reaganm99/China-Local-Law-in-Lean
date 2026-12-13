import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第四十九条（节选）　对违反本条例规定的行为，法律、法规对其法律责任已有规定的，依照相关规定执行。
完整前件与适用依据分支
-/
def check_aa6d0d64f364_49 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规对其法律责任已有规定的", "依照相关规定执行", .referral⟩
theorem rule_aa6d0d64f364_49 (e : Evidence) :
    applyRule check_aa6d0d64f364_49 e = result check_aa6d0d64f364_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa6d0d64f364_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa6d0d64f364_49.response = .yes :=
  triggered_iff check_aa6d0d64f364_49 e
example : tests check_aa6d0d64f364_49 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第十二条（节选）　饮用水水源保护区划定后，因公共利益需要、自然环境发生变化等情况需要调整或者取消的，按照原批准程序重新报请批准后公布。
完整前件与适用依据分支
-/
def check_ccbaa8488601_12 : Rule :=
  ⟨"饮用水水源保护区划定后，因公共利益需要、自然环境发生变化等情况需要调整或者取消的", "按照原批准程序重新报请批准后公布", .referral⟩
theorem rule_ccbaa8488601_12 (e : Evidence) :
    applyRule check_ccbaa8488601_12 e = result check_ccbaa8488601_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ccbaa8488601_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ccbaa8488601_12.response = .yes :=
  triggered_iff check_ccbaa8488601_12 e
example : tests check_ccbaa8488601_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
