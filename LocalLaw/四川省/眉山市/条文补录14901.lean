import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第四十二条（节选）　市、县（区）人民政府及其有关部门应当坚持处罚与教育相结合，采取预警提示、说服教育、劝导示范、案例展示、指导建议等多种方式纠正市场主体的违法行为。
明示主体的整句履行义务
-/
def check_3d593e3ad18e_42 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "", "坚持处罚与教育相结合，采取预警提示、说服教育、劝导示范、案例展示、指导建议等多种方式纠正市场主体的违法行为", .duty⟩
theorem rule_3d593e3ad18e_42 (e : Evidence) :
    review check_3d593e3ad18e_42 e = outcome check_3d593e3ad18e_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d593e3ad18e_42.context = .yes ∧ e.party check_3d593e3ad18e_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d593e3ad18e_42.action = .yes ∧ qualification check_3d593e3ad18e_42 e = .yes :=
  review_iff check_3d593e3ad18e_42 e
example : tests check_3d593e3ad18e_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第九条（节选）　市、县人民政府及其城乡规划主管部门应当积极应用现代科技手段，对城乡规划实施动态监测和管理，提高管理效能。
明示主体的整句履行义务
-/
def check_adfa622165bf_9 : Rule :=
  ⟨"市、县人民政府及其城乡规划主管部门", "市、县人民政府及其城乡规划主管部门", "", "积极应用现代科技手段，对城乡规划实施动态监测和管理，提高管理效能", .duty⟩
theorem rule_adfa622165bf_9 (e : Evidence) :
    review check_adfa622165bf_9 e = outcome check_adfa622165bf_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_adfa622165bf_9.context = .yes ∧ e.party check_adfa622165bf_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adfa622165bf_9.action = .yes ∧ qualification check_adfa622165bf_9 e = .yes :=
  review_iff check_adfa622165bf_9 e
example : tests check_adfa622165bf_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第六条（节选）　市、区县人民政府应当建设饮用水备用水源、应急水源或者开展区域联网供水。
明示主体的整句履行义务
-/
def check_004236776583_6 : Rule :=
  ⟨"市、区县人民政府", "市、区县人民政府", "", "建设饮用水备用水源、应急水源或者开展区域联网供水", .duty⟩
theorem rule_004236776583_6 (e : Evidence) :
    review check_004236776583_6 e = outcome check_004236776583_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_004236776583_6.context = .yes ∧ e.party check_004236776583_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_004236776583_6.action = .yes ∧ qualification check_004236776583_6 e = .yes :=
  review_iff check_004236776583_6 e
example : tests check_004236776583_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
