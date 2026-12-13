import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第二十二条（节选）　符合下列情形之一的单位或者职工应当到市住房公积金管理中心办理有关手续。
分句前提与独立义务核查
-/
def check_9910a0d76cfa_22 : Rule :=
  ⟨"符合下列情形之一的单位或者职工", "本分句依上下文确定的适用主体", "", "到市住房公积金管理中心办理有关手续", .duty⟩
theorem rule_9910a0d76cfa_22 (e : Evidence) :
    review check_9910a0d76cfa_22 e = outcome check_9910a0d76cfa_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9910a0d76cfa_22.context = .yes ∧ e.party check_9910a0d76cfa_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9910a0d76cfa_22.action = .yes ∧ qualification check_9910a0d76cfa_22 e = .yes :=
  review_iff check_9910a0d76cfa_22 e
example : tests check_9910a0d76cfa_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第八条（节选）　进入或者居住在景区的单位和个人有义务保护景区资源和公用设施，有权对破坏景区资源或者公用设施的行为予以制止或者检举。
分句前提与独立行权核查
-/
def check_bf479d4cf2c6_8 : Rule :=
  ⟨"进入或者居住在景区的单位和个人有义务保护景区资源和公用设施，", "本分句依上下文确定的适用主体", "", "对破坏景区资源或者公用设施的行为予以制止或者检举", .right⟩
theorem rule_bf479d4cf2c6_8 (e : Evidence) :
    review check_bf479d4cf2c6_8 e = outcome check_bf479d4cf2c6_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf479d4cf2c6_8.context = .yes ∧ e.party check_bf479d4cf2c6_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf479d4cf2c6_8.action = .yes ∧ qualification check_bf479d4cf2c6_8 e = .yes :=
  review_iff check_bf479d4cf2c6_8 e
example : tests check_bf479d4cf2c6_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
