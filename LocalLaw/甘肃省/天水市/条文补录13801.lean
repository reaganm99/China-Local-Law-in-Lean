import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第十九条（节选）　伏羲祭典非物质文化遗产项目保护单位、代表性传承人有权申请文化和旅游主管部门在经费、场所和公益交流等方面的支持和保障。
适用语境与行使权利
-/
def check_ca3df2e419b8_19 : Rule :=
  ⟨"伏羲祭典非物质文化遗产项目保护单位、代表性传承人", "伏羲祭典非物质文化遗产项目保护单位、代表性传承人", "", "申请文化和旅游主管部门在经费、场所和公益交流等方面的支持和保障", .right⟩
theorem rule_ca3df2e419b8_19 (e : Evidence) :
    review check_ca3df2e419b8_19 e = outcome check_ca3df2e419b8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca3df2e419b8_19.context = .yes ∧ e.party check_ca3df2e419b8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca3df2e419b8_19.action = .yes ∧ qualification check_ca3df2e419b8_19 e = .yes :=
  review_iff check_ca3df2e419b8_19 e
example : tests check_ca3df2e419b8_19 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893
原文节选
第十五条（节选）　市、县（区）人民政府及有关部门应当建立举报、投诉、查处制度，公布举报投诉电话、邮箱等，及时受理、查处不文明行为。
适用语境与履行义务
-/
def check_0b7f46101442_15 : Rule :=
  ⟨"市、县（区）人民政府及有关部门", "市、县（区）人民政府及有关部门", "", "建立举报、投诉、查处制度，公布举报投诉电话、邮箱等，及时受理、查处不文明行为", .duty⟩
theorem rule_0b7f46101442_15 (e : Evidence) :
    review check_0b7f46101442_15 e = outcome check_0b7f46101442_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7f46101442_15.context = .yes ∧ e.party check_0b7f46101442_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7f46101442_15.action = .yes ∧ qualification check_0b7f46101442_15 e = .yes :=
  review_iff check_0b7f46101442_15 e
example : tests check_0b7f46101442_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
