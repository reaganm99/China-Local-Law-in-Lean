import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第二十三条（节选）　（二）历史文化街区、名镇、名村以及历史风貌区保护规划，应当包括保护范围、不可移动文物、历史建筑、传统风貌建筑和传统格局、景观风貌及建筑高度、体量、风格、色彩等重要管控要求；
同一事项的主体范围与履行义务
-/
def check_f480ea87c881_23 : Rule :=
  ⟨"（二）历史文化街区、名镇、名村以及历史风貌区保护规划", "依原条核实的行为主体或事项", "", "包括保护范围、不可移动文物、历史建筑、传统风貌建筑和传统格局、景观风貌及建筑高度、体量、风格、色彩等重要管控要求", .duty⟩
theorem rule_f480ea87c881_23 (e : Evidence) :
    review check_f480ea87c881_23 e = outcome check_f480ea87c881_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f480ea87c881_23.context = .yes ∧ e.party check_f480ea87c881_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f480ea87c881_23.action = .yes ∧ qualification check_f480ea87c881_23 e = .yes :=
  review_iff check_f480ea87c881_23 e
example : tests check_f480ea87c881_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第八条（节选）　依照有关国家技术规范设置临时消防车通道、回车场、临时消防救援场地等临时消防设施和临时疏散设施的，施工现场防火技术方案应当包括相应设施的消防设计。
同一事项的主体范围与履行义务
-/
def check_6c3ca6275f7b_8 : Rule :=
  ⟨"依照有关国家技术规范设置临时消防车通道、回车场、临时消防救援场地等临时消防设施和临时疏散设施的", "施工现场防火技术方案", "", "包括相应设施的消防设计", .duty⟩
theorem rule_6c3ca6275f7b_8 (e : Evidence) :
    review check_6c3ca6275f7b_8 e = outcome check_6c3ca6275f7b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c3ca6275f7b_8.context = .yes ∧ e.party check_6c3ca6275f7b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c3ca6275f7b_8.action = .yes ∧ qualification check_6c3ca6275f7b_8 e = .yes :=
  review_iff check_6c3ca6275f7b_8 e
example : tests check_6c3ca6275f7b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
