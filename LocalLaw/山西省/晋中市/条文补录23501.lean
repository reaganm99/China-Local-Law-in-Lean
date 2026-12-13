import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第十六条（节选）　（三）分类收集、运输专用车辆实行密闭运输，不得随意倾倒、丢弃、遗撒生活垃圾或者滴漏渗滤液；
同一事项的主体范围与禁止行为
-/
def check_9dc24a9dc065_16 : Rule :=
  ⟨"（三）分类收集、运输专用车辆实行密闭运输", "依原条核实的行为主体或事项", "", "随意倾倒、丢弃、遗撒生活垃圾或者滴漏渗滤液", .ban⟩
theorem rule_9dc24a9dc065_16 (e : Evidence) :
    review check_9dc24a9dc065_16 e = outcome check_9dc24a9dc065_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dc24a9dc065_16.context = .yes ∧ e.party check_9dc24a9dc065_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dc24a9dc065_16.action = .yes ∧ qualification check_9dc24a9dc065_16 e = .yes :=
  review_iff check_9dc24a9dc065_16 e
example : tests check_9dc24a9dc065_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第十八条（节选）　经有关部门批准，进入集中式饮用水水源保护区的，应当采取防渗、防溢、防漏安全防护措施，配备必要的防护用品和应急救援器材，防止发生事故污染饮用水水源。
同一事项的主体范围与履行义务
-/
def check_a0f77e9bab36_18 : Rule :=
  ⟨"经有关部门批准，进入集中式饮用水水源保护区的", "依原条核实的行为主体或事项", "", "采取防渗、防溢、防漏安全防护措施，配备必要的防护用品和应急救援器材，防止发生事故污染饮用水水源", .duty⟩
theorem rule_a0f77e9bab36_18 (e : Evidence) :
    review check_a0f77e9bab36_18 e = outcome check_a0f77e9bab36_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f77e9bab36_18.context = .yes ∧ e.party check_a0f77e9bab36_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f77e9bab36_18.action = .yes ∧ qualification check_a0f77e9bab36_18 e = .yes :=
  review_iff check_a0f77e9bab36_18 e
example : tests check_a0f77e9bab36_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
