import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第九条（节选）　省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，立足地方立法实施性、补充性、探索性的功能定位，通过制定、修改、废止和解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_97c3cc85b930_9 : Rule :=
  ⟨"省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，立足地方立法实施性、补充性、探索性的功能定位，通过制定、修改、废止和解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_97c3cc85b930_9 (e : Evidence) :
    review check_97c3cc85b930_9 e = .recorded ↔ e.scope check_97c3cc85b930_9.passage = .yes ∧ e.sameCase = .yes ∧
      check_97c3cc85b930_9.items ≠ [] ∧ (∀ x ∈ check_97c3cc85b930_9.items, e.item x = .yes) ∧
      relationFact check_97c3cc85b930_9 e = .yes :=
  recorded_iff check_97c3cc85b930_9 e
example : tests check_97c3cc85b930_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第十九条（节选）　民族自治地方的自治机关依靠科学技术进步，按照经济、社会、生态效益相统一的原则，以市场为导向，研究制定本地区县乡企业发展规划及有关政策，促进县乡企业高质量、高速度、高效益地发展。
原则的逐项及关联记录
-/
def check_7a5747c9611a_19 : Rule :=
  ⟨"民族自治地方的自治机关依靠科学技术进步，按照经济、社会、生态效益相统一的原则，以市场为导向，研究制定本地区县乡企业发展规划及有关政策，促进县乡企业高质量、高速度、高效益地发展。", ["经济", "社会", "生态效益相统一"], .link⟩
theorem rule_7a5747c9611a_19 (e : Evidence) :
    review check_7a5747c9611a_19 e = .recorded ↔ e.scope check_7a5747c9611a_19.passage = .yes ∧ e.sameCase = .yes ∧
      check_7a5747c9611a_19.items ≠ [] ∧ (∀ x ∈ check_7a5747c9611a_19.items, e.item x = .yes) ∧
      relationFact check_7a5747c9611a_19 e = .yes :=
  recorded_iff check_7a5747c9611a_19 e
example : tests check_7a5747c9611a_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第二条（节选）　地质环境保护坚持预防为主、避让与治理相结合和谁开发谁保护、谁破坏谁治理的原则。
并列工作原则逐项记录
-/
def check_e38c14fe24de_2 : Rule :=
  ⟨"地质环境保护坚持预防为主、避让与治理相结合和谁开发谁保护、谁破坏谁治理的原则。", ["预防为主", "避让与治理相结合和谁开发谁保护", "谁破坏谁治理"], .plain⟩
theorem rule_e38c14fe24de_2 (e : Evidence) :
    review check_e38c14fe24de_2 e = .recorded ↔ e.scope check_e38c14fe24de_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_e38c14fe24de_2.items ≠ [] ∧ (∀ x ∈ check_e38c14fe24de_2.items, e.item x = .yes) ∧
      relationFact check_e38c14fe24de_2 e = .yes :=
  recorded_iff check_e38c14fe24de_2 e
example : tests check_e38c14fe24de_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_338b9f9fd12f_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_338b9f9fd12f_2 (e : Evidence) :
    review check_338b9f9fd12f_2 e = .recorded ↔ e.scope check_338b9f9fd12f_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_338b9f9fd12f_2.items ≠ [] ∧ (∀ x ∈ check_338b9f9fd12f_2.items, e.item x = .yes) ∧
      relationFact check_338b9f9fd12f_2 e = .yes :=
  recorded_iff check_338b9f9fd12f_2 e
example : tests check_338b9f9fd12f_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
