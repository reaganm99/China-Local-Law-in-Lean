import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_d911870738d1_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_d911870738d1_2 (e : Evidence) :
    review check_d911870738d1_2 e = .recorded ↔ e.scope check_d911870738d1_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_d911870738d1_2.items ≠ [] ∧ (∀ x ∈ check_d911870738d1_2.items, e.item x = .yes) ∧
      relationFact check_d911870738d1_2 e = .yes :=
  recorded_iff check_d911870738d1_2 e
example : tests check_d911870738d1_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第三条（节选）　社会救助制度坚持托底线、救急难、可持续，与其他社会保障制度相衔接，社会救助水平与经济社会发展水平相适应。
并列措施记录核对
-/
def check_f99aa438d81a_3 : Rule :=
  ⟨"社会救助制度坚持托底线、救急难、可持续，与其他社会保障制度相衔接，社会救助水平与经济社会发展水平相适应。", ["托底线", "救急难", "可持续"], .series⟩
theorem rule_f99aa438d81a_3 (e : Evidence) :
    review check_f99aa438d81a_3 e = .recorded ↔ e.scope check_f99aa438d81a_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_f99aa438d81a_3.items ≠ [] ∧ (∀ x ∈ check_f99aa438d81a_3.items, e.item x = .yes) ∧
      relationFact check_f99aa438d81a_3 e = .yes :=
  recorded_iff check_f99aa438d81a_3 e
example : tests check_f99aa438d81a_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第三条（节选）　铁路安全管理坚持安全第一、预防为主、综合治理的方针，建立健全政府统筹、企业负责、路地协同的工作机制。
并列工作原则逐项记录
-/
def check_e87d283d2616_3 : Rule :=
  ⟨"铁路安全管理坚持安全第一、预防为主、综合治理的方针，建立健全政府统筹、企业负责、路地协同的工作机制。", ["安全第一", "预防为主", "综合治理"], .plain⟩
theorem rule_e87d283d2616_3 (e : Evidence) :
    review check_e87d283d2616_3 e = .recorded ↔ e.scope check_e87d283d2616_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_e87d283d2616_3.items ≠ [] ∧ (∀ x ∈ check_e87d283d2616_3.items, e.item x = .yes) ∧
      relationFact check_e87d283d2616_3 e = .yes :=
  recorded_iff check_e87d283d2616_3 e
example : tests check_e87d283d2616_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
