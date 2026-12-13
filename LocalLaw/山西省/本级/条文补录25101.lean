import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第三条（节选）　文物工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、加强管理的方针。
明示工作方针与并列要求
-/
def check_b8ccdbd0218a_3 : Rule :=
  ⟨"文物工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、加强管理的方针。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_b8ccdbd0218a_3 (e : Evidence) :
    review check_b8ccdbd0218a_3 e = .recorded ↔ e.scope check_b8ccdbd0218a_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_b8ccdbd0218a_3.items ≠ [] ∧ (∀ x ∈ check_b8ccdbd0218a_3.items, e.item x = .yes) ∧
      relationFact check_b8ccdbd0218a_3 e = .yes :=
  recorded_iff check_b8ccdbd0218a_3 e
example : tests check_b8ccdbd0218a_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第四条（节选）　预防职务犯罪工作应当贯彻标本兼治、综合治理、惩防并举、注重预防的方针，坚持教育、制度、监督并重的原则，实行内部预防、专门预防、社会预防相结合。
明示工作方针与协调关系
-/
def check_cbf45a24c78a_4 : Rule :=
  ⟨"预防职务犯罪工作应当贯彻标本兼治、综合治理、惩防并举、注重预防的方针，坚持教育、制度、监督并重的原则，实行内部预防、专门预防、社会预防相结合。", ["标本兼治", "综合治理", "惩防并举", "注重预防"], .link⟩
theorem rule_cbf45a24c78a_4 (e : Evidence) :
    review check_cbf45a24c78a_4 e = .recorded ↔ e.scope check_cbf45a24c78a_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_cbf45a24c78a_4.items ≠ [] ∧ (∀ x ∈ check_cbf45a24c78a_4.items, e.item x = .yes) ∧
      relationFact check_cbf45a24c78a_4 e = .yes :=
  recorded_iff check_cbf45a24c78a_4 e
example : tests check_cbf45a24c78a_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
