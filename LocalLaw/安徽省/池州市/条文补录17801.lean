import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第二十六条（节选）　重点管理区内，因生育幼犬致使超过限养数量、放弃饲养或者因不符合条件无法办理养犬登记的犬只，养犬人应当依法处置。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_97f30cab418c_26 : Rule :=
  ⟨"重点管理区内，因生育幼犬致使超过限养数量、放弃饲养或者因不符合条件无法办理养犬登记的犬只，养犬人", "本分句依上下文确定的适用主体", "", "依法处置", .duty⟩
theorem rule_97f30cab418c_26 (e : Evidence) :
    review check_97f30cab418c_26 e = outcome check_97f30cab418c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_97f30cab418c_26.context = .yes ∧ e.party check_97f30cab418c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97f30cab418c_26.action = .yes ∧ qualification check_97f30cab418c_26 e = .yes :=
  review_iff check_97f30cab418c_26 e
example : tests check_97f30cab418c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第十一条（节选）　公民、法人和其他组织有依法参与城市管理的权利，有维护市容整洁和公共秩序的义务，有权对违反城市管理的行为进行劝阻、举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9ddf1a8e5ec8_11 : Rule :=
  ⟨"公民、法人和其他组织有依法参与城市管理的权利，有维护市容整洁和公共秩序的义务，", "本分句依上下文确定的适用主体", "", "对违反城市管理的行为进行劝阻、举报", .right⟩
theorem rule_9ddf1a8e5ec8_11 (e : Evidence) :
    review check_9ddf1a8e5ec8_11 e = outcome check_9ddf1a8e5ec8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ddf1a8e5ec8_11.context = .yes ∧ e.party check_9ddf1a8e5ec8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ddf1a8e5ec8_11.action = .yes ∧ qualification check_9ddf1a8e5ec8_11 e = .yes :=
  review_iff check_9ddf1a8e5ec8_11 e
example : tests check_9ddf1a8e5ec8_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
