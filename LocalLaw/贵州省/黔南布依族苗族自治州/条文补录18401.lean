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
第二十七条（节选）　樟江流域内县级人民政府应当依法划定和公布本行政区域内畜禽规模化养殖禁养区和禁建区，
首项明确行为的履行义务
-/
def check_8afa5423811a_27 : Rule :=
  ⟨"本条适用范围与共同条件", "樟江流域内县级人民政府", "依法", "划定和公布本行政区域内畜禽规模化养殖禁养区和禁建区", .duty⟩
theorem rule_8afa5423811a_27 (e : Evidence) :
    review check_8afa5423811a_27 e = outcome check_8afa5423811a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_8afa5423811a_27.context = .yes ∧ e.party check_8afa5423811a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8afa5423811a_27.action = .yes ∧ qualification check_8afa5423811a_27 e = .yes :=
  review_iff check_8afa5423811a_27 e
example : tests check_8afa5423811a_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第四十二条（节选）　自治条例、单行条例、地方性法规明确授权有关国家机关对专门事项作出实施配套规定的，应当于自治条例、单行条例、地方性法规施行之日起一年内作出，
首项明确行为的履行义务
-/
def check_e6983cc7edef_42 : Rule :=
  ⟨"自治条例、单行条例、地方性法规明确授权有关国家机关对专门事项作出实施配套规定的，", "本分句依上下文确定的适用主体", "", "于自治条例、单行条例、地方性法规施行之日起一年内作出", .duty⟩
theorem rule_e6983cc7edef_42 (e : Evidence) :
    review check_e6983cc7edef_42 e = outcome check_e6983cc7edef_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6983cc7edef_42.context = .yes ∧ e.party check_e6983cc7edef_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6983cc7edef_42.action = .yes ∧ qualification check_e6983cc7edef_42 e = .yes :=
  review_iff check_e6983cc7edef_42 e
example : tests check_e6983cc7edef_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
