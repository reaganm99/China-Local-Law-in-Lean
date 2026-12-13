import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第三条（节选）　养犬管理坚持政府监管、养犬人自律、基层组织参与和公众监督相结合的原则。
原则的逐项及关联记录
-/
def check_00d8551127d1_3 : Rule :=
  ⟨"养犬管理坚持政府监管、养犬人自律、基层组织参与和公众监督相结合的原则。", ["政府监管", "养犬人自律", "基层组织参与和公众监督相结合"], .link⟩
theorem rule_00d8551127d1_3 (e : Evidence) :
    review check_00d8551127d1_3 e = .recorded ↔ e.scope check_00d8551127d1_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_00d8551127d1_3.items ≠ [] ∧ (∀ x ∈ check_00d8551127d1_3.items, e.item x = .yes) ∧
      relationFact check_00d8551127d1_3 e = .yes :=
  recorded_iff check_00d8551127d1_3 e
example : tests check_00d8551127d1_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第三十三条（节选）　渭河流域水资源利用应当坚持节水优先、统筹兼顾、集约使用、精打细算，严守水资源开发利用控制、用水效率控制和水功能区限制纳污红线，坚持以水定城、以水定地、以水定人、以水定产，实施最严格水资源管理，优化水资源配置，优先满足城乡居民生活用水，保障基本生态用水，统筹生产用水。
并列措施记录核对
-/
def check_0deb042d1e21_33 : Rule :=
  ⟨"渭河流域水资源利用应当坚持节水优先、统筹兼顾、集约使用、精打细算，严守水资源开发利用控制、用水效率控制和水功能区限制纳污红线，坚持以水定城、以水定地、以水定人、以水定产，实施最严格水资源管理，优化水资源配置，优先满足城乡居民生活用水，保障基本生态用水，统筹生产用水。", ["节水优先", "统筹兼顾", "集约使用", "精打细算"], .series⟩
theorem rule_0deb042d1e21_33 (e : Evidence) :
    review check_0deb042d1e21_33 e = .recorded ↔ e.scope check_0deb042d1e21_33.passage = .yes ∧ e.sameCase = .yes ∧
      check_0deb042d1e21_33.items ≠ [] ∧ (∀ x ∈ check_0deb042d1e21_33.items, e.item x = .yes) ∧
      relationFact check_0deb042d1e21_33 e = .yes :=
  recorded_iff check_0deb042d1e21_33 e
example : tests check_0deb042d1e21_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
