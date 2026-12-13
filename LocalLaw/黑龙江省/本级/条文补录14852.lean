import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第十四条（节选）　民族乡应坚持改革、开放的方针，根据民族特点，合理调整产业结构，因地制宜地发展农、林、牧、副、渔业生产，积极发展乡镇企业，开展横向联系，扩大商品生产，促进民族乡经济全面发展。
并列工作原则逐项记录
-/
def check_8d80eb2d91e9_14 : Rule :=
  ⟨"民族乡应坚持改革、开放的方针，根据民族特点，合理调整产业结构，因地制宜地发展农、林、牧、副、渔业生产，积极发展乡镇企业，开展横向联系，扩大商品生产，促进民族乡经济全面发展。", ["改革", "开放"], .plain⟩
theorem rule_8d80eb2d91e9_14 (e : Evidence) :
    review check_8d80eb2d91e9_14 e = .recorded ↔ e.scope check_8d80eb2d91e9_14.passage = .yes ∧ e.sameCase = .yes ∧
      check_8d80eb2d91e9_14.items ≠ [] ∧ (∀ x ∈ check_8d80eb2d91e9_14.items, e.item x = .yes) ∧
      relationFact check_8d80eb2d91e9_14 e = .yes :=
  recorded_iff check_8d80eb2d91e9_14 e
example : tests check_8d80eb2d91e9_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第八条（节选）　管委会应当根据合作区建设和发展的需要，按照精简、统一、效能的原则，经批准设立必要的工作机构。
并列工作原则逐项记录
-/
def check_dbb87c3a9025_8 : Rule :=
  ⟨"管委会应当根据合作区建设和发展的需要，按照精简、统一、效能的原则，经批准设立必要的工作机构。", ["精简", "统一", "效能"], .plain⟩
theorem rule_dbb87c3a9025_8 (e : Evidence) :
    review check_dbb87c3a9025_8 e = .recorded ↔ e.scope check_dbb87c3a9025_8.passage = .yes ∧ e.sameCase = .yes ∧
      check_dbb87c3a9025_8.items ≠ [] ∧ (∀ x ∈ check_dbb87c3a9025_8.items, e.item x = .yes) ∧
      relationFact check_dbb87c3a9025_8 e = .yes :=
  recorded_iff check_dbb87c3a9025_8 e
example : tests check_dbb87c3a9025_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
