import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第二十三条（节选）　市人民政府应当制定和公布农村垃圾的分类处理指导意见。
适用语境与履行义务
-/
def check_224267fe70b0_23 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "制定和公布农村垃圾的分类处理指导意见", .duty⟩
theorem rule_224267fe70b0_23 (e : Evidence) :
    review check_224267fe70b0_23 e = outcome check_224267fe70b0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_224267fe70b0_23.context = .yes ∧ e.party check_224267fe70b0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_224267fe70b0_23.action = .yes ∧ qualification check_224267fe70b0_23 e = .yes :=
  review_iff check_224267fe70b0_23 e
example : tests check_224267fe70b0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第二十七条（节选）　电力、通信等部门对道路附属绿地的养护工作应当予以配合。
适用语境与履行义务
-/
def check_1f22c159645e_27 : Rule :=
  ⟨"电力、通信等部门对道路附属绿地的养护工作", "电力、通信等部门对道路附属绿地的养护工作", "", "予以配合", .duty⟩
theorem rule_1f22c159645e_27 (e : Evidence) :
    review check_1f22c159645e_27 e = outcome check_1f22c159645e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f22c159645e_27.context = .yes ∧ e.party check_1f22c159645e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f22c159645e_27.action = .yes ∧ qualification check_1f22c159645e_27 e = .yes :=
  review_iff check_1f22c159645e_27 e
example : tests check_1f22c159645e_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第十七条（节选）　网络运营者应当文明办网，依法依规经营，规范管理传播渠道，防止有害信息传播。
适用语境与履行义务
-/
def check_144c768c5c3d_17 : Rule :=
  ⟨"网络运营者", "网络运营者", "", "文明办网，依法依规经营，规范管理传播渠道，防止有害信息传播", .duty⟩
theorem rule_144c768c5c3d_17 (e : Evidence) :
    review check_144c768c5c3d_17 e = outcome check_144c768c5c3d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_144c768c5c3d_17.context = .yes ∧ e.party check_144c768c5c3d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_144c768c5c3d_17.action = .yes ∧ qualification check_144c768c5c3d_17 e = .yes :=
  review_iff check_144c768c5c3d_17 e
example : tests check_144c768c5c3d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
