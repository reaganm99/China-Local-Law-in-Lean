import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第四条（节选）　元上都遗址保护管理工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，确保遗址的真实性和完整性。
明示工作方针与并列要求
-/
def check_853764cc5acd_4 : Rule :=
  ⟨"元上都遗址保护管理工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，确保遗址的真实性和完整性。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_853764cc5acd_4 (e : Evidence) :
    review check_853764cc5acd_4 e = .recorded ↔ e.scope check_853764cc5acd_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_853764cc5acd_4.items ≠ [] ∧ (∀ x ∈ check_853764cc5acd_4.items, e.item x = .yes) ∧
      relationFact check_853764cc5acd_4 e = .yes :=
  recorded_iff check_853764cc5acd_4 e
example : tests check_853764cc5acd_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第三条（节选）　文物工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，以铸牢中华民族共同体意识为主线，贯彻保护为主、抢救第一、合理利用、加强管理的方针。
明示工作方针与并列要求
-/
def check_7a8372014cb8_3 : Rule :=
  ⟨"文物工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，以铸牢中华民族共同体意识为主线，贯彻保护为主、抢救第一、合理利用、加强管理的方针。", ["保护为主", "抢救第一", "合理利用", "加强管理"], .plain⟩
theorem rule_7a8372014cb8_3 (e : Evidence) :
    review check_7a8372014cb8_3 e = .recorded ↔ e.scope check_7a8372014cb8_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_7a8372014cb8_3.items ≠ [] ∧ (∀ x ∈ check_7a8372014cb8_3.items, e.item x = .yes) ∧
      relationFact check_7a8372014cb8_3 e = .yes :=
  recorded_iff check_7a8372014cb8_3 e
example : tests check_7a8372014cb8_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
