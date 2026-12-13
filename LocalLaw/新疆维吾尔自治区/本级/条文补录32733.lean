import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第四条（节选）　保护木卡姆艺术遵循保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与、长远规划、分步实施的原则，保持其真实性、完整性和传统特色。
明示工作方针与并列要求
-/
def check_76852e1327f0_4 : Rule :=
  ⟨"保护木卡姆艺术遵循保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与、长远规划、分步实施的原则，保持其真实性、完整性和传统特色。", ["保护为主", "抢救第一", "合理利用", "传承发展"], .plain⟩
theorem rule_76852e1327f0_4 (e : Evidence) :
    review check_76852e1327f0_4 e = .recorded ↔ e.scope check_76852e1327f0_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_76852e1327f0_4.items ≠ [] ∧ (∀ x ∈ check_76852e1327f0_4.items, e.item x = .yes) ∧
      relationFact check_76852e1327f0_4 e = .yes :=
  recorded_iff check_76852e1327f0_4 e
example : tests check_76852e1327f0_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
