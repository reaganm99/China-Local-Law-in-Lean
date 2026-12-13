import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《晋中市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
原文节选
第三条（节选）　街道办事处、社区居民委员会、村民委员会、物业服务企业应当协助做好实施工作。
适用语境与履行义务
-/
def check_e9fe932e6b89_3 : Rule :=
  ⟨"街道办事处、社区居民委员会、村民委员会、物业服务企业", "街道办事处、社区居民委员会、村民委员会、物业服务企业", "", "协助做好实施工作", .duty⟩
theorem rule_e9fe932e6b89_3 (e : Evidence) :
    review check_e9fe932e6b89_3 e = outcome check_e9fe932e6b89_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9fe932e6b89_3.context = .yes ∧ e.party check_e9fe932e6b89_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9fe932e6b89_3.action = .yes ∧ qualification check_e9fe932e6b89_3 e = .yes :=
  review_iff check_e9fe932e6b89_3 e
example : tests check_e9fe932e6b89_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
