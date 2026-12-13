import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第二条（节选）　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，对可能引起水土流失的自然资源开发利用、生产建设等活动，坚持谁开发谁保护，谁造成水土流失谁负责治理的原则。
明示工作方针与并列要求
-/
def check_1a0fea2e80a9_2 : Rule :=
  ⟨"水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，对可能引起水土流失的自然资源开发利用、生产建设等活动，坚持谁开发谁保护，谁造成水土流失谁负责治理的原则。", ["预防为主", "保护优先", "全面规划", "综合治理", "因地制宜", "突出重点", "科学管理", "注重效益"], .plain⟩
theorem rule_1a0fea2e80a9_2 (e : Evidence) :
    review check_1a0fea2e80a9_2 e = .recorded ↔ e.scope check_1a0fea2e80a9_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_1a0fea2e80a9_2.items ≠ [] ∧ (∀ x ∈ check_1a0fea2e80a9_2.items, e.item x = .yes) ∧
      relationFact check_1a0fea2e80a9_2 e = .yes :=
  recorded_iff check_1a0fea2e80a9_2 e
example : tests check_1a0fea2e80a9_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
