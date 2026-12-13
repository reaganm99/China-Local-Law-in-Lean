import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第二十八条（节选）　禁止任何单位和个人歪曲、否认南京大屠杀史实，侮辱、诽谤南京大屠杀死难者、幸存者，编造、传播含有上述内容的有损国家和民族尊严、伤害人民感情的言论或者信息。
分句前提与独立禁止事项核查
-/
def check_b818cb4a569f_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人歪曲、否认南京大屠杀史实", .ban⟩
theorem rule_b818cb4a569f_28 (e : Evidence) :
    review check_b818cb4a569f_28 e = outcome check_b818cb4a569f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b818cb4a569f_28.context = .yes ∧ e.party check_b818cb4a569f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b818cb4a569f_28.action = .yes ∧ qualification check_b818cb4a569f_28 e = .yes :=
  review_iff check_b818cb4a569f_28 e
example : tests check_b818cb4a569f_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
