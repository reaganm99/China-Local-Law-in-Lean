import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第三十七条（节选）　本条例未作规定，国家法律、法规和《滇池保护条例》已有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_846d07661d62_37 : Rule :=
  ⟨"本条例未作规定，国家法律、法规和《滇池保护条例》已有规定的", "从其规定", .referral⟩
theorem rule_846d07661d62_37 (e : Evidence) :
    applyRule check_846d07661d62_37 e = result check_846d07661d62_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_846d07661d62_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_846d07661d62_37.response = .yes :=
  triggered_iff check_846d07661d62_37 e
example : tests check_846d07661d62_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第三十八条（节选）　符合追认烈士条件的，按照有关规定办理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_30b2145e9465_38 : Rule :=
  ⟨"符合追认烈士条件的", "按照有关规定办理", .referral⟩
theorem rule_30b2145e9465_38 (e : Evidence) :
    applyRule check_30b2145e9465_38 e = result check_30b2145e9465_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30b2145e9465_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30b2145e9465_38.response = .yes :=
  triggered_iff check_30b2145e9465_38 e
example : tests check_30b2145e9465_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
