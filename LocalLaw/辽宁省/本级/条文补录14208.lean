import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_c28e43681fd5_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_c28e43681fd5_2 (e : Evidence) :
    review check_c28e43681fd5_2 e = .recorded ↔ e.scope check_c28e43681fd5_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_c28e43681fd5_2.items ≠ [] ∧ (∀ x ∈ check_c28e43681fd5_2.items, e.item x = .yes) ∧
      relationFact check_c28e43681fd5_2 e = .yes :=
  recorded_iff check_c28e43681fd5_2 e
example : tests check_c28e43681fd5_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第三条（节选）　爱国卫生工作实行政府组织、部门协作、全民动手、科学治理、社会监督、分类指导的方针。
并列工作原则逐项记录
-/
def check_e67428e3329d_3 : Rule :=
  ⟨"爱国卫生工作实行政府组织、部门协作、全民动手、科学治理、社会监督、分类指导的方针。", ["政府组织", "部门协作", "全民动手", "科学治理", "社会监督", "分类指导"], .plain⟩
theorem rule_e67428e3329d_3 (e : Evidence) :
    review check_e67428e3329d_3 e = .recorded ↔ e.scope check_e67428e3329d_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_e67428e3329d_3.items ≠ [] ∧ (∀ x ∈ check_e67428e3329d_3.items, e.item x = .yes) ∧
      relationFact check_e67428e3329d_3 e = .yes :=
  recorded_iff check_e67428e3329d_3 e
example : tests check_e67428e3329d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
