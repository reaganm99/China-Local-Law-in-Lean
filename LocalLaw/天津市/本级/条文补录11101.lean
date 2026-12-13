import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第五十条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_2f5eb3d9452c_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_2f5eb3d9452c_50 (e : Evidence) :
    review check_2f5eb3d9452c_50 e = .recorded ↔ e.scope check_2f5eb3d9452c_50.passage = .yes ∧ e.sameCase = .yes ∧
      check_2f5eb3d9452c_50.items ≠ [] ∧ (∀ x ∈ check_2f5eb3d9452c_50.items, e.item x = .yes) ∧
      relationFact check_2f5eb3d9452c_50 e = .yes :=
  recorded_iff check_2f5eb3d9452c_50 e
example : tests check_2f5eb3d9452c_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第七条（节选）　（七）遵循公开、民主的原则，通过多种形式听取公众的意见和建议。
并列工作原则逐项记录
-/
def check_c2f1437f4504_7 : Rule :=
  ⟨"（七）遵循公开、民主的原则，通过多种形式听取公众的意见和建议。", ["公开", "民主"], .plain⟩
theorem rule_c2f1437f4504_7 (e : Evidence) :
    review check_c2f1437f4504_7 e = .recorded ↔ e.scope check_c2f1437f4504_7.passage = .yes ∧ e.sameCase = .yes ∧
      check_c2f1437f4504_7.items ≠ [] ∧ (∀ x ∈ check_c2f1437f4504_7.items, e.item x = .yes) ∧
      relationFact check_c2f1437f4504_7 e = .yes :=
  recorded_iff check_c2f1437f4504_7 e
example : tests check_c2f1437f4504_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第二十九条（节选）　重点大气污染物排放单位的污染物排放总量，由生态环境主管部门根据重点大气污染物排放总量控制计划和排放标准，按照公开、公平、公正的原则予以核定。
并列工作原则逐项记录
-/
def check_9a0d228dba15_29 : Rule :=
  ⟨"重点大气污染物排放单位的污染物排放总量，由生态环境主管部门根据重点大气污染物排放总量控制计划和排放标准，按照公开、公平、公正的原则予以核定。", ["公开", "公平", "公正"], .plain⟩
theorem rule_9a0d228dba15_29 (e : Evidence) :
    review check_9a0d228dba15_29 e = .recorded ↔ e.scope check_9a0d228dba15_29.passage = .yes ∧ e.sameCase = .yes ∧
      check_9a0d228dba15_29.items ≠ [] ∧ (∀ x ∈ check_9a0d228dba15_29.items, e.item x = .yes) ∧
      relationFact check_9a0d228dba15_29 e = .yes :=
  recorded_iff check_9a0d228dba15_29 e
example : tests check_9a0d228dba15_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文节选
第二条（节选）　本市把扩大就业放在经济社会发展的突出位置，实施积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，统筹城乡就业，多渠道扩大就业，以创业带动就业，逐步建立和完善市场就业机制。
并列工作原则逐项记录
-/
def check_afe5a4bb5fd6_2 : Rule :=
  ⟨"本市把扩大就业放在经济社会发展的突出位置，实施积极的就业政策，坚持劳动者自主择业、市场调节就业、政府促进就业的方针，统筹城乡就业，多渠道扩大就业，以创业带动就业，逐步建立和完善市场就业机制。", ["劳动者自主择业", "市场调节就业", "政府促进就业"], .plain⟩
theorem rule_afe5a4bb5fd6_2 (e : Evidence) :
    review check_afe5a4bb5fd6_2 e = .recorded ↔ e.scope check_afe5a4bb5fd6_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_afe5a4bb5fd6_2.items ≠ [] ∧ (∀ x ∈ check_afe5a4bb5fd6_2.items, e.item x = .yes) ∧
      relationFact check_afe5a4bb5fd6_2 e = .yes :=
  recorded_iff check_afe5a4bb5fd6_2 e
example : tests check_afe5a4bb5fd6_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
