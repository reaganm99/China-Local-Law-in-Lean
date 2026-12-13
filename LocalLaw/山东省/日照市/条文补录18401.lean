import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第二十九条（节选）　公园管理单位应当制定安全管理制度和突发事件应急预案，
首项明确行为的履行义务
-/
def check_d3134a3c0314_29 : Rule :=
  ⟨"本条适用范围与共同条件", "公园管理单位", "", "制定安全管理制度和突发事件应急预案", .duty⟩
theorem rule_d3134a3c0314_29 (e : Evidence) :
    review check_d3134a3c0314_29 e = outcome check_d3134a3c0314_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3134a3c0314_29.context = .yes ∧ e.party check_d3134a3c0314_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3134a3c0314_29.action = .yes ∧ qualification check_d3134a3c0314_29 e = .yes :=
  review_iff check_d3134a3c0314_29 e
example : tests check_d3134a3c0314_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第三十四条（节选）　政府投资建设的道路、公共场地设置的停车泊位收取停车费的，应当由城市管理主管部门会同相关部门组织实施使用权出（转）让，
首项明确行为的履行义务
-/
def check_59751a7ced43_34 : Rule :=
  ⟨"政府投资建设的道路、公共场地设置的停车泊位收取停车费的，", "本分句依上下文确定的适用主体", "", "由城市管理主管部门会同相关部门组织实施使用权出（转）让", .duty⟩
theorem rule_59751a7ced43_34 (e : Evidence) :
    review check_59751a7ced43_34 e = outcome check_59751a7ced43_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_59751a7ced43_34.context = .yes ∧ e.party check_59751a7ced43_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59751a7ced43_34.action = .yes ∧ qualification check_59751a7ced43_34 e = .yes :=
  review_iff check_59751a7ced43_34 e
example : tests check_59751a7ced43_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第三十七条（节选）　业主委员会任期届满九十日前，乡镇人民政府、街道办事处应当指导、协助成立换届选举小组，
首项明确行为的履行义务
-/
def check_72c390d7a7aa_37 : Rule :=
  ⟨"业主委员会任期届满九十日前", "乡镇人民政府、街道办事处", "", "指导、协助成立换届选举小组", .duty⟩
theorem rule_72c390d7a7aa_37 (e : Evidence) :
    review check_72c390d7a7aa_37 e = outcome check_72c390d7a7aa_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_72c390d7a7aa_37.context = .yes ∧ e.party check_72c390d7a7aa_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72c390d7a7aa_37.action = .yes ∧ qualification check_72c390d7a7aa_37 e = .yes :=
  review_iff check_72c390d7a7aa_37 e
example : tests check_72c390d7a7aa_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
