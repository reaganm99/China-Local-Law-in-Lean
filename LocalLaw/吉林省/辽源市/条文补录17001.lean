import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第十条（节选）　畜牧主管部门和公安机关应当分别公布办理犬只疫病免疫机构和养犬登记机关的地点和联系方式。
同一主体整组行为的履行义务
-/
def check_3d12b3eb342e_10 : Rule :=
  ⟨"本条适用范围与共同条件", "畜牧主管部门和公安机关", "", "分别公布办理犬只疫病免疫机构和养犬登记机关的地点和联系方式", .duty⟩
theorem rule_3d12b3eb342e_10 (e : Evidence) :
    review check_3d12b3eb342e_10 e = outcome check_3d12b3eb342e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d12b3eb342e_10.context = .yes ∧ e.party check_3d12b3eb342e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d12b3eb342e_10.action = .yes ∧ qualification check_3d12b3eb342e_10 e = .yes :=
  review_iff check_3d12b3eb342e_10 e
example : tests check_3d12b3eb342e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
