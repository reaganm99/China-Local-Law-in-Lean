import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第四条（节选）　红山文化遗址群的保护管理工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，确保遗址的真实性和完整性，保持周边环境与遗址的协调。
明示工作方针与并列要求
-/
def check_5bf3dd6a2f04_4 : Rule :=
  ⟨"红山文化遗址群的保护管理工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，确保遗址的真实性和完整性，保持周边环境与遗址的协调。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_5bf3dd6a2f04_4 (e : Evidence) :
    review check_5bf3dd6a2f04_4 e = .recorded ↔ e.scope check_5bf3dd6a2f04_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_5bf3dd6a2f04_4.items ≠ [] ∧ (∀ x ∈ check_5bf3dd6a2f04_4.items, e.item x = .yes) ∧
      relationFact check_5bf3dd6a2f04_4 e = .yes :=
  recorded_iff check_5bf3dd6a2f04_4 e
example : tests check_5bf3dd6a2f04_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
