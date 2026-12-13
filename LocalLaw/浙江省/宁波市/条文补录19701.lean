import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第五十四条（节选）　其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
分句前提与独立义务核查
-/
def check_ff1c158752a9_54 : Rule :=
  ⟨"其中，未获得市人民代表大会通过的地方性法规案，", "本分句依上下文确定的适用主体", "", "提请市人民代表大会审议决定", .duty⟩
theorem rule_ff1c158752a9_54 (e : Evidence) :
    review check_ff1c158752a9_54 e = outcome check_ff1c158752a9_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff1c158752a9_54.context = .yes ∧ e.party check_ff1c158752a9_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff1c158752a9_54.action = .yes ∧ qualification check_ff1c158752a9_54 e = .yes :=
  review_iff check_ff1c158752a9_54 e
example : tests check_ff1c158752a9_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第二十二条（节选）　三江河道管理范围内不得新建、改建或者扩建排污口，其中城乡排水设施覆盖的地区，现有的入江排污口应当限期取消。
分句前提与独立禁止事项核查
-/
def check_786be5bc8a2a_22 : Rule :=
  ⟨"三江河道管理范围内", "本分句依上下文确定的适用主体", "", "新建、改建或者扩建排污口", .ban⟩
theorem rule_786be5bc8a2a_22 (e : Evidence) :
    review check_786be5bc8a2a_22 e = outcome check_786be5bc8a2a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_786be5bc8a2a_22.context = .yes ∧ e.party check_786be5bc8a2a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_786be5bc8a2a_22.action = .yes ∧ qualification check_786be5bc8a2a_22 e = .yes :=
  review_iff check_786be5bc8a2a_22 e
example : tests check_786be5bc8a2a_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
