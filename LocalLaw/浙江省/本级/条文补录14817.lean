import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第八十六条（节选）　行政执法应当加强说服教育、劝导示范、行政指导等非强制行政手段的运用。
适用语境与履行义务
-/
def check_fd3f4ddfd8a6_86 : Rule :=
  ⟨"行政执法", "行政执法", "", "加强说服教育、劝导示范、行政指导等非强制行政手段的运用", .duty⟩
theorem rule_fd3f4ddfd8a6_86 (e : Evidence) :
    review check_fd3f4ddfd8a6_86 e = outcome check_fd3f4ddfd8a6_86.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd3f4ddfd8a6_86.context = .yes ∧ e.party check_fd3f4ddfd8a6_86.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd3f4ddfd8a6_86.action = .yes ∧ qualification check_fd3f4ddfd8a6_86 e = .yes :=
  review_iff check_fd3f4ddfd8a6_86 e
example : tests check_fd3f4ddfd8a6_86 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第十五条（节选）　建设单位报批的生态环境影响报告书应当附具对有关单位、专家和公众意见采纳或者不采纳的意见。
适用语境与履行义务
-/
def check_54f0da2e9810_15 : Rule :=
  ⟨"建设单位报批的生态环境影响报告书", "建设单位报批的生态环境影响报告书", "", "附具对有关单位、专家和公众意见采纳或者不采纳的意见", .duty⟩
theorem rule_54f0da2e9810_15 (e : Evidence) :
    review check_54f0da2e9810_15 e = outcome check_54f0da2e9810_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_54f0da2e9810_15.context = .yes ∧ e.party check_54f0da2e9810_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54f0da2e9810_15.action = .yes ∧ qualification check_54f0da2e9810_15 e = .yes :=
  review_iff check_54f0da2e9810_15 e
example : tests check_54f0da2e9810_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
