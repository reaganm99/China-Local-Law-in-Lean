import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第十二条（节选）　畜牧兽医主管部门应当将犬只免疫信息通过网络等即时抄送养犬主管部门。
同一主体整组行为的履行义务
-/
def check_4b009fa80391_12 : Rule :=
  ⟨"本条适用范围与共同条件", "畜牧兽医主管部门", "", "将犬只免疫信息通过网络等即时抄送养犬主管部门", .duty⟩
theorem rule_4b009fa80391_12 (e : Evidence) :
    review check_4b009fa80391_12 e = outcome check_4b009fa80391_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b009fa80391_12.context = .yes ∧ e.party check_4b009fa80391_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b009fa80391_12.action = .yes ∧ qualification check_4b009fa80391_12 e = .yes :=
  review_iff check_4b009fa80391_12 e
example : tests check_4b009fa80391_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
