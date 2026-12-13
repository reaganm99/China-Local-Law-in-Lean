import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第三十二条（节选）　向常务委员会提出法规案，提案人应当在常务委员会会议召开的三十日前将法规案提交常务委员会，
首项明确行为的履行义务
-/
def check_637dda4ef60e_32 : Rule :=
  ⟨"向常务委员会提出法规案，提案人", "本分句依上下文确定的适用主体", "", "在常务委员会会议召开的三十日前将法规案提交常务委员会", .duty⟩
theorem rule_637dda4ef60e_32 (e : Evidence) :
    review check_637dda4ef60e_32 e = outcome check_637dda4ef60e_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_637dda4ef60e_32.context = .yes ∧ e.party check_637dda4ef60e_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_637dda4ef60e_32.action = .yes ∧ qualification check_637dda4ef60e_32 e = .yes :=
  review_iff check_637dda4ef60e_32 e
example : tests check_637dda4ef60e_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第二十八条（节选）　县级人民政府农业农村部门应当推广农业农村新技术的使用，
首项明确行为的履行义务
-/
def check_c65d18a93cf7_28 : Rule :=
  ⟨"本条适用范围与共同条件", "县级人民政府农业农村部门", "", "推广农业农村新技术的使用", .duty⟩
theorem rule_c65d18a93cf7_28 (e : Evidence) :
    review check_c65d18a93cf7_28 e = outcome check_c65d18a93cf7_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c65d18a93cf7_28.context = .yes ∧ e.party check_c65d18a93cf7_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c65d18a93cf7_28.action = .yes ∧ qualification check_c65d18a93cf7_28 e = .yes :=
  review_iff check_c65d18a93cf7_28 e
example : tests check_c65d18a93cf7_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
