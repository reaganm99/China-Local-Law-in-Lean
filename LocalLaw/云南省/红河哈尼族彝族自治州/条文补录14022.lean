import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第六条（节选）　三海保护管理遵循科学规划、统一管理、保护优先、综合防治、合理利用的原则。
并列工作原则逐项记录
-/
def check_edd8197f25fa_6 : Rule :=
  ⟨"三海保护管理遵循科学规划、统一管理、保护优先、综合防治、合理利用的原则。", ["科学规划", "统一管理", "保护优先", "综合防治", "合理利用"], .plain⟩
theorem rule_edd8197f25fa_6 (e : Evidence) :
    review check_edd8197f25fa_6 e = .recorded ↔ e.scope check_edd8197f25fa_6.passage = .yes ∧ e.sameCase = .yes ∧
      check_edd8197f25fa_6.items ≠ [] ∧ (∀ x ∈ check_edd8197f25fa_6.items, e.item x = .yes) ∧
      relationFact check_edd8197f25fa_6 e = .yes :=
  recorded_iff check_edd8197f25fa_6 e
example : tests check_edd8197f25fa_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
