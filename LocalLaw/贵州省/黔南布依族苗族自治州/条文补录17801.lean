import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第八条（节选）　公民、法人和其他组织有保护樟江流域生态环境的义务，有权对违反本条例的行为予以监督和举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8afa5423811a_8 : Rule :=
  ⟨"公民、法人和其他组织有保护樟江流域生态环境的义务，", "本分句依上下文确定的适用主体", "", "对违反本条例的行为予以监督和举报", .right⟩
theorem rule_8afa5423811a_8 (e : Evidence) :
    review check_8afa5423811a_8 e = outcome check_8afa5423811a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8afa5423811a_8.context = .yes ∧ e.party check_8afa5423811a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8afa5423811a_8.action = .yes ∧ qualification check_8afa5423811a_8 e = .yes :=
  review_iff check_8afa5423811a_8 e
example : tests check_8afa5423811a_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第四十一条（节选）　自治条例、单行条例、地方性法规标题的题注应当载明制定机关、通过日期、批准机关、批准日期等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e6983cc7edef_41 : Rule :=
  ⟨"自治条例、单行条例、地方性法规标题的题注", "本分句依上下文确定的适用主体", "", "载明制定机关、通过日期、批准机关、批准日期等", .duty⟩
theorem rule_e6983cc7edef_41 (e : Evidence) :
    review check_e6983cc7edef_41 e = outcome check_e6983cc7edef_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6983cc7edef_41.context = .yes ∧ e.party check_e6983cc7edef_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6983cc7edef_41.action = .yes ∧ qualification check_e6983cc7edef_41 e = .yes :=
  review_iff check_e6983cc7edef_41 e
example : tests check_e6983cc7edef_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
