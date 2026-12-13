import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第八条（节选）　农业农村主管部门应当公布犬只疫病免疫点地址和联系方式。
同一主体整组行为的履行义务
-/
def check_d1a1f976935f_8 : Rule :=
  ⟨"本条适用范围与共同条件", "农业农村主管部门", "", "公布犬只疫病免疫点地址和联系方式", .duty⟩
theorem rule_d1a1f976935f_8 (e : Evidence) :
    review check_d1a1f976935f_8 e = outcome check_d1a1f976935f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a1f976935f_8.context = .yes ∧ e.party check_d1a1f976935f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a1f976935f_8.action = .yes ∧ qualification check_d1a1f976935f_8 e = .yes :=
  review_iff check_d1a1f976935f_8 e
example : tests check_d1a1f976935f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第三十四条（节选）　水源污染事故发生后，履行统一领导职责或者负责组织处置突发事件的人民政府应当针对其性质、特点和危害程度，立即组织有关部门，调动应急救援队伍和社会力量，采取有效措施，进行应急处置。
同一主体整组行为的履行义务
-/
def check_b376b9c9558a_34 : Rule :=
  ⟨"水源污染事故发生后", "履行统一领导职责或者负责组织处置突发事件的人民政府", "", "针对其性质、特点和危害程度，立即组织有关部门，调动应急救援队伍和社会力量，采取有效措施，进行应急处置", .duty⟩
theorem rule_b376b9c9558a_34 (e : Evidence) :
    review check_b376b9c9558a_34 e = outcome check_b376b9c9558a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b376b9c9558a_34.context = .yes ∧ e.party check_b376b9c9558a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b376b9c9558a_34.action = .yes ∧ qualification check_b376b9c9558a_34 e = .yes :=
  review_iff check_b376b9c9558a_34 e
example : tests check_b376b9c9558a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
