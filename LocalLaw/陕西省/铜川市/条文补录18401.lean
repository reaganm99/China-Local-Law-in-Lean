import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第十七条（节选）　建设单位向城建档案管理机构移交建设工程档案，应当包含完整准确的海绵城市建设工程资料，
首项明确行为的履行义务
-/
def check_68bf4bd9a833_17 : Rule :=
  ⟨"建设单位向城建档案管理机构移交建设工程档案，", "本分句依上下文确定的适用主体", "", "包含完整准确的海绵城市建设工程资料", .duty⟩
theorem rule_68bf4bd9a833_17 (e : Evidence) :
    review check_68bf4bd9a833_17 e = outcome check_68bf4bd9a833_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_68bf4bd9a833_17.context = .yes ∧ e.party check_68bf4bd9a833_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68bf4bd9a833_17.action = .yes ∧ qualification check_68bf4bd9a833_17 e = .yes :=
  review_iff check_68bf4bd9a833_17 e
example : tests check_68bf4bd9a833_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
