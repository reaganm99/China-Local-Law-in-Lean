import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第十二条（节选）　市、县（市）区人民政府应当结合全国科普日、全国科技活动周、安徽省科技活动周、合肥科技创新日以及全国防灾减灾日等，组织开展各项主题科普活动。
同一主体整组行为的履行义务
-/
def check_b98b59b26b32_12 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）区人民政府", "", "结合全国科普日、全国科技活动周、安徽省科技活动周、合肥科技创新日以及全国防灾减灾日等，组织开展各项主题科普活动", .duty⟩
theorem rule_b98b59b26b32_12 (e : Evidence) :
    review check_b98b59b26b32_12 e = outcome check_b98b59b26b32_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b98b59b26b32_12.context = .yes ∧ e.party check_b98b59b26b32_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b98b59b26b32_12.action = .yes ∧ qualification check_b98b59b26b32_12 e = .yes :=
  review_iff check_b98b59b26b32_12 e
example : tests check_b98b59b26b32_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第三十条（节选）　有关人民政府应当予以纠正，并依法追究直接责任人员和其他责任人员的行政责任；
同一主体整组行为的履行义务
-/
def check_b0a200cd1d0b_30 : Rule :=
  ⟨"本条适用范围与共同条件", "有关人民政府", "", "予以纠正，并依法追究直接责任人员和其他责任人员的行政责任", .duty⟩
theorem rule_b0a200cd1d0b_30 (e : Evidence) :
    review check_b0a200cd1d0b_30 e = outcome check_b0a200cd1d0b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0a200cd1d0b_30.context = .yes ∧ e.party check_b0a200cd1d0b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0a200cd1d0b_30.action = .yes ∧ qualification check_b0a200cd1d0b_30 e = .yes :=
  review_iff check_b0a200cd1d0b_30 e
example : tests check_b0a200cd1d0b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
