import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第九十条（节选）　常务委员会对不适当的市政府规章，有权予以撤销。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_36c6976a8d08_90 : Rule :=
  ⟨"常务委员会对不适当的市政府规章，", "本分句依上下文确定的适用主体", "", "予以撤销", .right⟩
theorem rule_36c6976a8d08_90 (e : Evidence) :
    review check_36c6976a8d08_90 e = outcome check_36c6976a8d08_90.mode true ↔ e.sameEvent = true ∧
    e.applies check_36c6976a8d08_90.context = .yes ∧ e.party check_36c6976a8d08_90.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36c6976a8d08_90.action = .yes ∧ qualification check_36c6976a8d08_90 e = .yes :=
  review_iff check_36c6976a8d08_90 e
example : tests check_36c6976a8d08_90 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第八条（节选）　从事科技中介服务的单位和个人，应当遵守法律、法规，按照公平竞争、平等自愿、互利有偿和诚实信用的原则开展业务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48f4f5e7cbf3_8 : Rule :=
  ⟨"从事科技中介服务的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守法律、法规，按照公平竞争、平等自愿、互利有偿和诚实信用的原则开展业务", .duty⟩
theorem rule_48f4f5e7cbf3_8 (e : Evidence) :
    review check_48f4f5e7cbf3_8 e = outcome check_48f4f5e7cbf3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f4f5e7cbf3_8.context = .yes ∧ e.party check_48f4f5e7cbf3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f4f5e7cbf3_8.action = .yes ∧ qualification check_48f4f5e7cbf3_8 e = .yes :=
  review_iff check_48f4f5e7cbf3_8 e
example : tests check_48f4f5e7cbf3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
