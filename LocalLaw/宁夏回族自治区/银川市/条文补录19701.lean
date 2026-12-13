import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第三十四条（节选）　其中未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
分句前提与独立义务核查
-/
def check_008ac7551bd8_34 : Rule :=
  ⟨"其中未获得市人民代表大会通过的法规案，", "本分句依上下文确定的适用主体", "", "提请市人民代表大会审议决定", .duty⟩
theorem rule_008ac7551bd8_34 (e : Evidence) :
    review check_008ac7551bd8_34 e = outcome check_008ac7551bd8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_008ac7551bd8_34.context = .yes ∧ e.party check_008ac7551bd8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_008ac7551bd8_34.action = .yes ∧ qualification check_008ac7551bd8_34 e = .yes :=
  review_iff check_008ac7551bd8_34 e
example : tests check_008ac7551bd8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文节选
第十一条（节选）　被动吸烟者有权要求禁止吸烟场所的所在单位履行本条例规定的职责。
分句前提与独立行权核查
-/
def check_ba9a56074b51_11 : Rule :=
  ⟨"被动吸烟者", "本分句依上下文确定的适用主体", "", "要求禁止吸烟场所的所在单位履行本条例规定的职责", .right⟩
theorem rule_ba9a56074b51_11 (e : Evidence) :
    review check_ba9a56074b51_11 e = outcome check_ba9a56074b51_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9a56074b51_11.context = .yes ∧ e.party check_ba9a56074b51_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9a56074b51_11.action = .yes ∧ qualification check_ba9a56074b51_11 e = .yes :=
  review_iff check_ba9a56074b51_11 e
example : tests check_ba9a56074b51_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
