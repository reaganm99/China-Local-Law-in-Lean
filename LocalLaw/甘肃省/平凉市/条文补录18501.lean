import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第七条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省级地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_3b295c1678ae_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省级地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的", "从其规定", .referral⟩
theorem rule_3b295c1678ae_7 (e : Evidence) :
    applyRule check_3b295c1678ae_7 e = result check_3b295c1678ae_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3b295c1678ae_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3b295c1678ae_7.response = .yes :=
  triggered_iff check_3b295c1678ae_7 e
example : tests check_3b295c1678ae_7 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
