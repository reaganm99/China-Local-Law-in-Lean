import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第三十六条（节选）　公安机关可以会同有关行政管理部门划定犬只户外活动公共区域，限定遛犬时间。
明示主体的整句选择办理
-/
def check_fe3a14d16910_36 : Rule :=
  ⟨"公安机关", "公安机关", "", "会同有关行政管理部门划定犬只户外活动公共区域，限定遛犬时间", .choice⟩
theorem rule_fe3a14d16910_36 (e : Evidence) :
    review check_fe3a14d16910_36 e = outcome check_fe3a14d16910_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe3a14d16910_36.context = .yes ∧ e.party check_fe3a14d16910_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe3a14d16910_36.action = .yes ∧ qualification check_fe3a14d16910_36 e = .yes :=
  review_iff check_fe3a14d16910_36 e
example : tests check_fe3a14d16910_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第三十六条（节选）　教育、卫生健康等部门和学校应当公布和宣传心理健康咨询热线，为师生和家长免费提供心理健康咨询、辅导等服务。
明示主体的整句履行义务
-/
def check_a8eb9c3d8121_36 : Rule :=
  ⟨"教育、卫生健康等部门和学校", "教育、卫生健康等部门和学校", "", "公布和宣传心理健康咨询热线，为师生和家长免费提供心理健康咨询、辅导等服务", .duty⟩
theorem rule_a8eb9c3d8121_36 (e : Evidence) :
    review check_a8eb9c3d8121_36 e = outcome check_a8eb9c3d8121_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8eb9c3d8121_36.context = .yes ∧ e.party check_a8eb9c3d8121_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8eb9c3d8121_36.action = .yes ∧ qualification check_a8eb9c3d8121_36 e = .yes :=
  review_iff check_a8eb9c3d8121_36 e
example : tests check_a8eb9c3d8121_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第二十四条（节选）　市、县级人民政府应当加强院前医疗急救队伍建设。
明示主体的整句履行义务
-/
def check_f83d7fcb1036_24 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "加强院前医疗急救队伍建设", .duty⟩
theorem rule_f83d7fcb1036_24 (e : Evidence) :
    review check_f83d7fcb1036_24 e = outcome check_f83d7fcb1036_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f83d7fcb1036_24.context = .yes ∧ e.party check_f83d7fcb1036_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f83d7fcb1036_24.action = .yes ∧ qualification check_f83d7fcb1036_24 e = .yes :=
  review_iff check_f83d7fcb1036_24 e
example : tests check_f83d7fcb1036_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
