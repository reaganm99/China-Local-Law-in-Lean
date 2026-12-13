import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第三十二条（节选）　车站、商场、医院、图书馆等公共场所的经营管理者应当按照规定设置其场所禁止行为的标识。
分句前提与独立义务核查
-/
def check_85561b286fe0_32 : Rule :=
  ⟨"车站、商场、医院、图书馆等公共场所的经营管理者", "本分句依上下文确定的适用主体", "", "按照规定设置其场所禁止行为的标识", .duty⟩
theorem rule_85561b286fe0_32 (e : Evidence) :
    review check_85561b286fe0_32 e = outcome check_85561b286fe0_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_85561b286fe0_32.context = .yes ∧ e.party check_85561b286fe0_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85561b286fe0_32.action = .yes ∧ qualification check_85561b286fe0_32 e = .yes :=
  review_iff check_85561b286fe0_32 e
example : tests check_85561b286fe0_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
