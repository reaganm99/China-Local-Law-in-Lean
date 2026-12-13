import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第十二条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，
首项明确行为的选择办理
-/
def check_cfaec50ad22c_12 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，", "本分句依上下文确定的适用主体", "", "先向常务委员会提出", .choice⟩
theorem rule_cfaec50ad22c_12 (e : Evidence) :
    review check_cfaec50ad22c_12 e = outcome check_cfaec50ad22c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfaec50ad22c_12.context = .yes ∧ e.party check_cfaec50ad22c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfaec50ad22c_12.action = .yes ∧ qualification check_cfaec50ad22c_12 e = .yes :=
  review_iff check_cfaec50ad22c_12 e
example : tests check_cfaec50ad22c_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第十四条（节选）　驾驶机动车应当遵守道路交通规则，
首项明确行为的履行义务
-/
def check_d722b24661b9_14 : Rule :=
  ⟨"驾驶机动车", "本分句依上下文确定的适用主体", "", "遵守道路交通规则", .duty⟩
theorem rule_d722b24661b9_14 (e : Evidence) :
    review check_d722b24661b9_14 e = outcome check_d722b24661b9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d722b24661b9_14.context = .yes ∧ e.party check_d722b24661b9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d722b24661b9_14.action = .yes ∧ qualification check_d722b24661b9_14 e = .yes :=
  review_iff check_d722b24661b9_14 e
example : tests check_d722b24661b9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
