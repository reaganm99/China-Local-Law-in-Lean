import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第二十七条（节选）　法律援助机构或者公安机关、人民检察院、人民法院和司法行政部门应当对需要法律援助或者司法救助的留守儿童给予帮助，依法为其提供法律援助或者司法救助。
明示主体的整句履行义务
-/
def check_641f3b59ba48_27 : Rule :=
  ⟨"法律援助机构或者公安机关、人民检察院、人民法院和司法行政部门", "法律援助机构或者公安机关、人民检察院、人民法院和司法行政部门", "", "对需要法律援助或者司法救助的留守儿童给予帮助，依法为其提供法律援助或者司法救助", .duty⟩
theorem rule_641f3b59ba48_27 (e : Evidence) :
    review check_641f3b59ba48_27 e = outcome check_641f3b59ba48_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_27.context = .yes ∧ e.party check_641f3b59ba48_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_27.action = .yes ∧ qualification check_641f3b59ba48_27 e = .yes :=
  review_iff check_641f3b59ba48_27 e
example : tests check_641f3b59ba48_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
