import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第十三条（节选）　检察机关、审判机关、公安机关、司法行政机关应当规范执法行为，依照规定公开其职责、权限和办理各种案件的程序、期限，实行执法责任制、错案责任追究制。
明示主体的整句履行义务
-/
def check_16219c7d61df_13 : Rule :=
  ⟨"检察机关、审判机关、公安机关、司法行政机关", "检察机关、审判机关、公安机关、司法行政机关", "", "规范执法行为，依照规定公开其职责、权限和办理各种案件的程序、期限，实行执法责任制、错案责任追究制", .duty⟩
theorem rule_16219c7d61df_13 (e : Evidence) :
    review check_16219c7d61df_13 e = outcome check_16219c7d61df_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_16219c7d61df_13.context = .yes ∧ e.party check_16219c7d61df_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16219c7d61df_13.action = .yes ∧ qualification check_16219c7d61df_13 e = .yes :=
  review_iff check_16219c7d61df_13 e
example : tests check_16219c7d61df_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
