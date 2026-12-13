import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第二十条（节选）　市、县（市、区）人民政府及有关部门应当推进文明城市创建，加强城市规划建设管理，完善城市文明建设基础设施，保护城市历史文化和特色风貌，维护美丽整洁的生活环境、规范有序的社会秩序，提供便捷高效的公共服务，促进城市文明和谐宜居。
适用语境与履行义务
-/
def check_d797307f3cdf_20 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门", "市、县（市、区）人民政府及有关部门", "", "推进文明城市创建，加强城市规划建设管理，完善城市文明建设基础设施，保护城市历史文化和特色风貌，维护美丽整洁的生活环境、规范有序的社会秩序，提供便捷高效的公共服务，促进城市文明和谐宜居", .duty⟩
theorem rule_d797307f3cdf_20 (e : Evidence) :
    review check_d797307f3cdf_20 e = outcome check_d797307f3cdf_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d797307f3cdf_20.context = .yes ∧ e.party check_d797307f3cdf_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d797307f3cdf_20.action = .yes ∧ qualification check_d797307f3cdf_20 e = .yes :=
  review_iff check_d797307f3cdf_20 e
example : tests check_d797307f3cdf_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第二十五条（节选）　暴雨灾害发生地的镇人民政府、街道办事处应当以村（居）民委员会为单元，划分责任网格区，建立转移人员台账，明确转移责任，对独居老人、伤残人士、留守儿童等优先转移安置。
适用语境与履行义务
-/
def check_a3bfdf7b4694_25 : Rule :=
  ⟨"暴雨灾害发生地的镇人民政府、街道办事处", "暴雨灾害发生地的镇人民政府、街道办事处", "", "以村（居）民委员会为单元，划分责任网格区，建立转移人员台账，明确转移责任，对独居老人、伤残人士、留守儿童等优先转移安置", .duty⟩
theorem rule_a3bfdf7b4694_25 (e : Evidence) :
    review check_a3bfdf7b4694_25 e = outcome check_a3bfdf7b4694_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3bfdf7b4694_25.context = .yes ∧ e.party check_a3bfdf7b4694_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3bfdf7b4694_25.action = .yes ∧ qualification check_a3bfdf7b4694_25 e = .yes :=
  review_iff check_a3bfdf7b4694_25 e
example : tests check_a3bfdf7b4694_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
