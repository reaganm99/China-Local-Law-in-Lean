import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第十九条（节选）　陈述人在听证会发表意见、陈述事实、说明理由，受法律保护，任何单位和个人不得打击、报复。
适用语境与禁止行为
-/
def check_273e78f1c4f8_19 : Rule :=
  ⟨"陈述人在听证会发表意见、陈述事实、说明理由，受法律保护", "任何单位和个人", "", "打击、报复", .ban⟩
theorem rule_273e78f1c4f8_19 (e : Evidence) :
    review check_273e78f1c4f8_19 e = outcome check_273e78f1c4f8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_273e78f1c4f8_19.context = .yes ∧ e.party check_273e78f1c4f8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_273e78f1c4f8_19.action = .yes ∧ qualification check_273e78f1c4f8_19 e = .yes :=
  review_iff check_273e78f1c4f8_19 e
example : tests check_273e78f1c4f8_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第三十二条（节选）　城市供水水质、水压检查监督情况应当向社会公布。
适用语境与履行义务
-/
def check_1483ca679844_32 : Rule :=
  ⟨"城市供水水质、水压检查监督情况", "城市供水水质、水压检查监督情况", "", "向社会公布", .duty⟩
theorem rule_1483ca679844_32 (e : Evidence) :
    review check_1483ca679844_32 e = outcome check_1483ca679844_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1483ca679844_32.context = .yes ∧ e.party check_1483ca679844_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1483ca679844_32.action = .yes ∧ qualification check_1483ca679844_32 e = .yes :=
  review_iff check_1483ca679844_32 e
example : tests check_1483ca679844_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第二十二条（节选）　练江流域内的区、镇人民政府（街道办事处）和村（居）民委员会、农村集体经济组织应当结合实施乡村振兴战略，推进完善农村排水、污水处理、垃圾收集转运、厕所改造等设施，通过设置农村公益性岗位等方式加强水体周边生态环境的巡查管护。
适用语境与履行义务
-/
def check_1a86ba00de2b_22 : Rule :=
  ⟨"练江流域内的区、镇人民政府（街道办事处）和村（居）民委员会、农村集体经济组织", "练江流域内的区、镇人民政府（街道办事处）和村（居）民委员会、农村集体经济组织", "", "结合实施乡村振兴战略，推进完善农村排水、污水处理、垃圾收集转运、厕所改造等设施，通过设置农村公益性岗位等方式加强水体周边生态环境的巡查管护", .duty⟩
theorem rule_1a86ba00de2b_22 (e : Evidence) :
    review check_1a86ba00de2b_22 e = outcome check_1a86ba00de2b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a86ba00de2b_22.context = .yes ∧ e.party check_1a86ba00de2b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a86ba00de2b_22.action = .yes ∧ qualification check_1a86ba00de2b_22 e = .yes :=
  review_iff check_1a86ba00de2b_22 e
example : tests check_1a86ba00de2b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
