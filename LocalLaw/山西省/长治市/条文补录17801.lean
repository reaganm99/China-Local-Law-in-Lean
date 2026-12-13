import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第八条（节选）　养犬重点管理区域内，任何单位和个人不得饲养禁养犬，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9dc1ad2a1490_8 : Rule :=
  ⟨"养犬重点管理区域内", "任何单位和个人", "", "饲养禁养犬", .ban⟩
theorem rule_9dc1ad2a1490_8 (e : Evidence) :
    review check_9dc1ad2a1490_8 e = outcome check_9dc1ad2a1490_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dc1ad2a1490_8.context = .yes ∧ e.party check_9dc1ad2a1490_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dc1ad2a1490_8.action = .yes ∧ qualification check_9dc1ad2a1490_8 e = .yes :=
  review_iff check_9dc1ad2a1490_8 e
example : tests check_9dc1ad2a1490_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第四十二条（节选）　文明使用互联网，遵守网络文明公约，不得编造、发布和传播虚假、庸俗、色情、迷信、奢侈等不良信息，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_44829883b391_42 : Rule :=
  ⟨"文明使用互联网，遵守网络文明公约，", "本分句依上下文确定的适用主体", "", "编造、发布和传播虚假、庸俗、色情、迷信、奢侈等不良信息", .ban⟩
theorem rule_44829883b391_42 (e : Evidence) :
    review check_44829883b391_42 e = outcome check_44829883b391_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_44829883b391_42.context = .yes ∧ e.party check_44829883b391_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44829883b391_42.action = .yes ∧ qualification check_44829883b391_42 e = .yes :=
  review_iff check_44829883b391_42 e
example : tests check_44829883b391_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
