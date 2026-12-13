import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第三十八条（节选）　实施污染环境、破坏生态等行为，造成他人民事权益损害的，不论有无过错，应当承担民事责任。
适用语境与履行义务
-/
def check_58458c5574c3_38 : Rule :=
  ⟨"实施污染环境、破坏生态等行为，造成他人民事权益损害的，不论有无过错", "实施污染环境、破坏生态等行为，造成他人民事权益损害的，不论有无过错", "", "承担民事责任", .duty⟩
theorem rule_58458c5574c3_38 (e : Evidence) :
    review check_58458c5574c3_38 e = outcome check_58458c5574c3_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_58458c5574c3_38.context = .yes ∧ e.party check_58458c5574c3_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58458c5574c3_38.action = .yes ∧ qualification check_58458c5574c3_38 e = .yes :=
  review_iff check_58458c5574c3_38 e
example : tests check_58458c5574c3_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第三十八条（节选）　市、县（市、区）人民政府及其有关部门应当通过组织引导、政策激励等措施培育苹果产业龙头企业、农民合作社、家庭农场、社会化服务组织等新型经营主体。
适用语境与履行义务
-/
def check_3cef652fa6bf_38 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "通过组织引导、政策激励等措施培育苹果产业龙头企业、农民合作社、家庭农场、社会化服务组织等新型经营主体", .duty⟩
theorem rule_3cef652fa6bf_38 (e : Evidence) :
    review check_3cef652fa6bf_38 e = outcome check_3cef652fa6bf_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cef652fa6bf_38.context = .yes ∧ e.party check_3cef652fa6bf_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cef652fa6bf_38.action = .yes ∧ qualification check_3cef652fa6bf_38 e = .yes :=
  review_iff check_3cef652fa6bf_38 e
example : tests check_3cef652fa6bf_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
