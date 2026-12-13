import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第十三条（节选）　审判机关、检察机关应当对因制度不健全、管理混乱等问题而发生职务犯罪案件的有关单位提出司法建议、检察建议，督促整改。
适用语境与履行义务
-/
def check_2017ff9a155f_13 : Rule :=
  ⟨"审判机关、检察机关", "审判机关、检察机关", "", "对因制度不健全、管理混乱等问题而发生职务犯罪案件的有关单位提出司法建议、检察建议，督促整改", .duty⟩
theorem rule_2017ff9a155f_13 (e : Evidence) :
    review check_2017ff9a155f_13 e = outcome check_2017ff9a155f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2017ff9a155f_13.context = .yes ∧ e.party check_2017ff9a155f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2017ff9a155f_13.action = .yes ∧ qualification check_2017ff9a155f_13 e = .yes :=
  review_iff check_2017ff9a155f_13 e
example : tests check_2017ff9a155f_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
