import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第四十五条（节选）　县级以上人民政府有关部门，企业、高等院校、研究开发机构等单位应当建立健全科研诚信审核、科研伦理审查制度和信息公开、举报投诉、通报曝光等工作机制。
适用语境与履行义务
-/
def check_2a89dd8dc4c4_45 : Rule :=
  ⟨"县级以上人民政府有关部门", "企业、高等院校、研究开发机构等单位", "", "建立健全科研诚信审核、科研伦理审查制度和信息公开、举报投诉、通报曝光等工作机制", .duty⟩
theorem rule_2a89dd8dc4c4_45 (e : Evidence) :
    review check_2a89dd8dc4c4_45 e = outcome check_2a89dd8dc4c4_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a89dd8dc4c4_45.context = .yes ∧ e.party check_2a89dd8dc4c4_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a89dd8dc4c4_45.action = .yes ∧ qualification check_2a89dd8dc4c4_45 e = .yes :=
  review_iff check_2a89dd8dc4c4_45 e
example : tests check_2a89dd8dc4c4_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第十三条（节选）　广播、电视、报刊、网络等媒体应当开展社会信用公益性宣传，普及社会信用知识，提高社会公众信用意识，营造诚信环境。
适用语境与履行义务
-/
def check_6a9c7b1d79ed_13 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", "广播、电视、报刊、网络等媒体", "", "开展社会信用公益性宣传，普及社会信用知识，提高社会公众信用意识，营造诚信环境", .duty⟩
theorem rule_6a9c7b1d79ed_13 (e : Evidence) :
    review check_6a9c7b1d79ed_13 e = outcome check_6a9c7b1d79ed_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a9c7b1d79ed_13.context = .yes ∧ e.party check_6a9c7b1d79ed_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a9c7b1d79ed_13.action = .yes ∧ qualification check_6a9c7b1d79ed_13 e = .yes :=
  review_iff check_6a9c7b1d79ed_13 e
example : tests check_6a9c7b1d79ed_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
