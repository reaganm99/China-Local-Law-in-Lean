import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第十二条（节选）　市、县（市、区）人民政府应当制定重污染天气应对预案，报上一级人民政府生态环境主管部门备案，并向社会公布。
适用语境与履行义务
-/
def check_91996095d3f3_12 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "制定重污染天气应对预案，报上一级人民政府生态环境主管部门备案，并向社会公布", .duty⟩
theorem rule_91996095d3f3_12 (e : Evidence) :
    review check_91996095d3f3_12 e = outcome check_91996095d3f3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_91996095d3f3_12.context = .yes ∧ e.party check_91996095d3f3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91996095d3f3_12.action = .yes ∧ qualification check_91996095d3f3_12 e = .yes :=
  review_iff check_91996095d3f3_12 e
example : tests check_91996095d3f3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第四条（节选）　户外广告设置应当遵循统筹规划、合理布局、安全美观、节能环保的原则。
适用语境与履行义务
-/
def check_fc66f68e80e6_4 : Rule :=
  ⟨"户外广告设置", "户外广告设置", "", "遵循统筹规划、合理布局、安全美观、节能环保的原则", .duty⟩
theorem rule_fc66f68e80e6_4 (e : Evidence) :
    review check_fc66f68e80e6_4 e = outcome check_fc66f68e80e6_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc66f68e80e6_4.context = .yes ∧ e.party check_fc66f68e80e6_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc66f68e80e6_4.action = .yes ∧ qualification check_fc66f68e80e6_4 e = .yes :=
  review_iff check_fc66f68e80e6_4 e
example : tests check_fc66f68e80e6_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
