import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第二十九条（节选）　留守儿童的父母或者被委托人不依法履行监护、照护职责或者侵犯留守儿童合法权益的，由其居住地的村（居）民委员会予以劝诫、制止；
分句明示条件·完整前件与指定办理分支
-/
def check_641f3b59ba48_29 : Rule :=
  ⟨"留守儿童的父母或者被委托人不依法履行监护、照护职责或者侵犯留守儿童合法权益的", "由其居住地的村（居）民委员会予以劝诫、制止", .assignment⟩
theorem rule_641f3b59ba48_29 (e : Evidence) :
    applyRule check_641f3b59ba48_29 e = result check_641f3b59ba48_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_641f3b59ba48_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_641f3b59ba48_29.response = .yes :=
  triggered_iff check_641f3b59ba48_29 e
example : tests check_641f3b59ba48_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
