import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第三条（节选）　（七）地方性法规规范应当明确、具体，突出地方特色，具有针对性和可执行性。
适用语境与履行义务
-/
def check_50e926db5f3d_3 : Rule :=
  ⟨"（七）地方性法规规范", "（七）地方性法规规范", "", "明确、具体，突出地方特色，具有针对性和可执行性", .duty⟩
theorem rule_50e926db5f3d_3 (e : Evidence) :
    review check_50e926db5f3d_3 e = outcome check_50e926db5f3d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e926db5f3d_3.context = .yes ∧ e.party check_50e926db5f3d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e926db5f3d_3.action = .yes ∧ qualification check_50e926db5f3d_3 e = .yes :=
  review_iff check_50e926db5f3d_3 e
example : tests check_50e926db5f3d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第二十六条（节选）　任何单位和个人都有权对民宿经营活动中的违法行为向有关主管部门进行投诉、举报。
适用语境与行使权利
-/
def check_1a0c1522651b_26 : Rule :=
  ⟨"任何单位和个人都", "任何单位和个人都", "", "对民宿经营活动中的违法行为向有关主管部门进行投诉、举报", .right⟩
theorem rule_1a0c1522651b_26 (e : Evidence) :
    review check_1a0c1522651b_26 e = outcome check_1a0c1522651b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a0c1522651b_26.context = .yes ∧ e.party check_1a0c1522651b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a0c1522651b_26.action = .yes ∧ qualification check_1a0c1522651b_26 e = .yes :=
  review_iff check_1a0c1522651b_26 e
example : tests check_1a0c1522651b_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第三十一条（节选）　市、雅鲁藏布江流域县（区）人民政府应当因地制宜建设农村污水、垃圾处理设施，逐步推进农村污水、垃圾集中处理。
适用语境与履行义务
-/
def check_bca12989c8dc_31 : Rule :=
  ⟨"市、雅鲁藏布江流域县（区）人民政府", "市、雅鲁藏布江流域县（区）人民政府", "", "因地制宜建设农村污水、垃圾处理设施，逐步推进农村污水、垃圾集中处理", .duty⟩
theorem rule_bca12989c8dc_31 (e : Evidence) :
    review check_bca12989c8dc_31 e = outcome check_bca12989c8dc_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_bca12989c8dc_31.context = .yes ∧ e.party check_bca12989c8dc_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bca12989c8dc_31.action = .yes ∧ qualification check_bca12989c8dc_31 e = .yes :=
  review_iff check_bca12989c8dc_31 e
example : tests check_bca12989c8dc_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
