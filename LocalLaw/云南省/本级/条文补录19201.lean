import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第八条（节选）　职工依法享有平等就业和选择职业、取得劳动报酬、休息休假、获得安全卫生保护的权利；
明文权利的行使记录
-/
def check_64f566872831_8 : Rule :=
  ⟨"职工", "本分句依上下文确定的适用主体", "", "平等就业和选择职业、取得劳动报酬、休息休假、获得安全卫生保护", .right⟩
theorem rule_64f566872831_8 (e : Evidence) :
    review check_64f566872831_8 e = outcome check_64f566872831_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_64f566872831_8.context = .yes ∧ e.party check_64f566872831_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64f566872831_8.action = .yes ∧ qualification check_64f566872831_8 e = .yes :=
  review_iff check_64f566872831_8 e
example : tests check_64f566872831_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
