import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第三条（节选）　本市突发事件应对工作坚持预防为主、预防与应急相结合的原则，实行统一领导、综合协调、分类管理、分级负责、属地管理为主的应急管理体制。
明示工作方针与协调关系
-/
def check_c747a087ce4a_3 : Rule :=
  ⟨"本市突发事件应对工作坚持预防为主、预防与应急相结合的原则，实行统一领导、综合协调、分类管理、分级负责、属地管理为主的应急管理体制。", ["预防为主", "预防与应急相结合"], .link⟩
theorem rule_c747a087ce4a_3 (e : Evidence) :
    review check_c747a087ce4a_3 e = .recorded ↔ e.scope check_c747a087ce4a_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_c747a087ce4a_3.items ≠ [] ∧ (∀ x ∈ check_c747a087ce4a_3.items, e.item x = .yes) ∧
      relationFact check_c747a087ce4a_3 e = .yes :=
  recorded_iff check_c747a087ce4a_3 e
example : tests check_c747a087ce4a_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第五十五条（节选）　本市按照因地制宜、多能互补、综合利用、讲求效益的原则，发展和推广太阳能、生物质能、地热能和风能等可再生能源利用技术。
明示工作方针与并列要求
-/
def check_5f0023bddd78_55 : Rule :=
  ⟨"本市按照因地制宜、多能互补、综合利用、讲求效益的原则，发展和推广太阳能、生物质能、地热能和风能等可再生能源利用技术。", ["因地制宜", "多能互补", "综合利用", "讲求效益"], .plain⟩
theorem rule_5f0023bddd78_55 (e : Evidence) :
    review check_5f0023bddd78_55 e = .recorded ↔ e.scope check_5f0023bddd78_55.passage = .yes ∧ e.sameCase = .yes ∧
      check_5f0023bddd78_55.items ≠ [] ∧ (∀ x ∈ check_5f0023bddd78_55.items, e.item x = .yes) ∧
      relationFact check_5f0023bddd78_55 e = .yes :=
  recorded_iff check_5f0023bddd78_55 e
example : tests check_5f0023bddd78_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第三条（节选）　消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_e9ae54ac125c_3 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_e9ae54ac125c_3 (e : Evidence) :
    review check_e9ae54ac125c_3 e = .recorded ↔ e.scope check_e9ae54ac125c_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_e9ae54ac125c_3.items ≠ [] ∧ (∀ x ∈ check_e9ae54ac125c_3.items, e.item x = .yes) ∧
      relationFact check_e9ae54ac125c_3 e = .yes :=
  recorded_iff check_e9ae54ac125c_3 e
example : tests check_e9ae54ac125c_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
