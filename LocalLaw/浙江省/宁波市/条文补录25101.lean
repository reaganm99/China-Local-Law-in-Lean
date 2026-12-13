import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第四条（节选）　非物质文化遗产保护坚持政府主导、社会参与，贯彻保护为主、抢救第一、合理利用、传承发展的方针，提升非物质文化遗产系统性保护水平。
明示工作方针与并列要求
-/
def check_518174251823_4 : Rule :=
  ⟨"非物质文化遗产保护坚持政府主导、社会参与，贯彻保护为主、抢救第一、合理利用、传承发展的方针，提升非物质文化遗产系统性保护水平。", ["保护为主", "抢救第一", "合理利用", "传承发展"], .plain⟩
theorem rule_518174251823_4 (e : Evidence) :
    review check_518174251823_4 e = .recorded ↔ e.scope check_518174251823_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_518174251823_4.items ≠ [] ∧ (∀ x ∈ check_518174251823_4.items, e.item x = .yes) ∧
      relationFact check_518174251823_4 e = .yes :=
  recorded_iff check_518174251823_4 e
example : tests check_518174251823_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
