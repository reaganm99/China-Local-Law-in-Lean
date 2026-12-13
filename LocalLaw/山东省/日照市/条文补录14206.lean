import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第二十五条（节选）　向社会提供有偿停车服务的停车设施，经营者应当依法办理市场主体登记。
限定方式与履行义务
-/
def check_59751a7ced43_25 : Rule :=
  ⟨"向社会提供有偿停车服务的停车设施", "经营者", "依法", "办理市场主体登记", .duty⟩
theorem rule_59751a7ced43_25 (e : Evidence) :
    review check_59751a7ced43_25 e = outcome check_59751a7ced43_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_59751a7ced43_25.context = .yes ∧ e.party check_59751a7ced43_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59751a7ced43_25.action = .yes ∧ qualification check_59751a7ced43_25 e = .yes :=
  review_iff check_59751a7ced43_25 e
example : tests check_59751a7ced43_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第十四条（节选）　临时管理规约不得侵害物业买受人的合法权益。
适用语境与禁止行为
-/
def check_72c390d7a7aa_14 : Rule :=
  ⟨"临时管理规约", "临时管理规约", "", "侵害物业买受人的合法权益", .ban⟩
theorem rule_72c390d7a7aa_14 (e : Evidence) :
    review check_72c390d7a7aa_14 e = outcome check_72c390d7a7aa_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_72c390d7a7aa_14.context = .yes ∧ e.party check_72c390d7a7aa_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72c390d7a7aa_14.action = .yes ∧ qualification check_72c390d7a7aa_14 e = .yes :=
  review_iff check_72c390d7a7aa_14 e
example : tests check_72c390d7a7aa_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第五十七条（节选）　有关行政主管部门在接到物业服务人、业主委员会的报告后，应当依法对违法行为进行处理。
限定方式与履行义务
-/
def check_72c390d7a7aa_57 : Rule :=
  ⟨"有关行政主管部门在接到物业服务人、业主委员会的报告后", "有关行政主管部门在接到物业服务人、业主委员会的报告后", "依法", "对违法行为进行处理", .duty⟩
theorem rule_72c390d7a7aa_57 (e : Evidence) :
    review check_72c390d7a7aa_57 e = outcome check_72c390d7a7aa_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_72c390d7a7aa_57.context = .yes ∧ e.party check_72c390d7a7aa_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72c390d7a7aa_57.action = .yes ∧ qualification check_72c390d7a7aa_57 e = .yes :=
  review_iff check_72c390d7a7aa_57 e
example : tests check_72c390d7a7aa_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
