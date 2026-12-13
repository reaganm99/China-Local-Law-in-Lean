import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第十五条（节选）　设置道路停车泊位应当符合有关标准或者规范。
适用语境与履行义务
-/
def check_5ddcb8b48d9d_15 : Rule :=
  ⟨"设置道路停车泊位", "设置道路停车泊位", "", "符合有关标准或者规范", .duty⟩
theorem rule_5ddcb8b48d9d_15 (e : Evidence) :
    review check_5ddcb8b48d9d_15 e = outcome check_5ddcb8b48d9d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ddcb8b48d9d_15.context = .yes ∧ e.party check_5ddcb8b48d9d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ddcb8b48d9d_15.action = .yes ∧ qualification check_5ddcb8b48d9d_15 e = .yes :=
  review_iff check_5ddcb8b48d9d_15 e
example : tests check_5ddcb8b48d9d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第二十条（节选）　海洋养殖渔船应当在养殖证载明的养殖范围内从事养殖作业。
适用语境与履行义务
-/
def check_2a5e490a7b2b_20 : Rule :=
  ⟨"海洋养殖渔船", "海洋养殖渔船", "", "在养殖证载明的养殖范围内从事养殖作业", .duty⟩
theorem rule_2a5e490a7b2b_20 (e : Evidence) :
    review check_2a5e490a7b2b_20 e = outcome check_2a5e490a7b2b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a5e490a7b2b_20.context = .yes ∧ e.party check_2a5e490a7b2b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a5e490a7b2b_20.action = .yes ∧ qualification check_2a5e490a7b2b_20 e = .yes :=
  review_iff check_2a5e490a7b2b_20 e
example : tests check_2a5e490a7b2b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
