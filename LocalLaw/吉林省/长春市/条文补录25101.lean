import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持安全发展，坚持安全第一、预防为主、综合治理的方针，坚持分级负责、属地管理，坚持管行业必须管安全、管业务必须管安全、管生产经营必须管安全和谁主管谁负责的原则，强化和落实生产经营单位主体责任，建立生产经营单位负责、职工参与、政府监管、行业自律和社会监督的机制。
明示工作方针与并列要求
-/
def check_df78ac8642fc_3 : Rule :=
  ⟨"安全生产工作应当以人为本，坚持安全发展，坚持安全第一、预防为主、综合治理的方针，坚持分级负责、属地管理，坚持管行业必须管安全、管业务必须管安全、管生产经营必须管安全和谁主管谁负责的原则，强化和落实生产经营单位主体责任，建立生产经营单位负责、职工参与、政府监管、行业自律和社会监督的机制。", ["安全第一", "预防为主", "综合治理"], .plain⟩
theorem rule_df78ac8642fc_3 (e : Evidence) :
    review check_df78ac8642fc_3 e = .recorded ↔ e.scope check_df78ac8642fc_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_df78ac8642fc_3.items ≠ [] ∧ (∀ x ∈ check_df78ac8642fc_3.items, e.item x = .yes) ∧
      relationFact check_df78ac8642fc_3 e = .yes :=
  recorded_iff check_df78ac8642fc_3 e
example : tests check_df78ac8642fc_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
