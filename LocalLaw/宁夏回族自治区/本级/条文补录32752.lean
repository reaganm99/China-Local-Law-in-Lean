import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第三条（节选）　旅游业发展应当遵循社会效益、经济效益和生态效益相统一的原则，以全域旅游发展为主线，体现塞上江南、神奇宁夏特色，形成政府引导、依法监管、市场运作、企业经营、全社会共同参与的发展格局。
明示工作方针与协调关系
-/
def check_19da1a6ddcf5_3 : Rule :=
  ⟨"旅游业发展应当遵循社会效益、经济效益和生态效益相统一的原则，以全域旅游发展为主线，体现塞上江南、神奇宁夏特色，形成政府引导、依法监管、市场运作、企业经营、全社会共同参与的发展格局。", ["社会效益", "经济效益和生态效益相统一"], .link⟩
theorem rule_19da1a6ddcf5_3 (e : Evidence) :
    review check_19da1a6ddcf5_3 e = .recorded ↔ e.scope check_19da1a6ddcf5_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_19da1a6ddcf5_3.items ≠ [] ∧ (∀ x ∈ check_19da1a6ddcf5_3.items, e.item x = .yes) ∧
      relationFact check_19da1a6ddcf5_3 e = .yes :=
  recorded_iff check_19da1a6ddcf5_3 e
example : tests check_19da1a6ddcf5_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
