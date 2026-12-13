import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当加强生猪定点屠宰的宣传教育，协助相关行政管理部门及动物卫生监督机构做好本辖区内生猪屠宰和生猪产品经营的相关监督管理工作。
同一主体整组行为的履行义务
-/
def check_a2b58e7ec9d4_4 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处", "", "加强生猪定点屠宰的宣传教育，协助相关行政管理部门及动物卫生监督机构做好本辖区内生猪屠宰和生猪产品经营的相关监督管理工作", .duty⟩
theorem rule_a2b58e7ec9d4_4 (e : Evidence) :
    review check_a2b58e7ec9d4_4 e = outcome check_a2b58e7ec9d4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2b58e7ec9d4_4.context = .yes ∧ e.party check_a2b58e7ec9d4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2b58e7ec9d4_4.action = .yes ∧ qualification check_a2b58e7ec9d4_4 e = .yes :=
  review_iff check_a2b58e7ec9d4_4 e
example : tests check_a2b58e7ec9d4_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第三十六条（节选）　市、县（市、区）人民政府农业农村主管部门应当建立投诉举报制度，公布举报电话、信箱或者电子邮箱，受理生猪屠宰违法行为的投诉、举报，及时依法处理，并为投诉、举报人保密。
同一主体整组行为的履行义务
-/
def check_a2b58e7ec9d4_36 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府农业农村主管部门", "", "建立投诉举报制度，公布举报电话、信箱或者电子邮箱，受理生猪屠宰违法行为的投诉、举报，及时依法处理，并为投诉、举报人保密", .duty⟩
theorem rule_a2b58e7ec9d4_36 (e : Evidence) :
    review check_a2b58e7ec9d4_36 e = outcome check_a2b58e7ec9d4_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2b58e7ec9d4_36.context = .yes ∧ e.party check_a2b58e7ec9d4_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2b58e7ec9d4_36.action = .yes ∧ qualification check_a2b58e7ec9d4_36 e = .yes :=
  review_iff check_a2b58e7ec9d4_36 e
example : tests check_a2b58e7ec9d4_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
