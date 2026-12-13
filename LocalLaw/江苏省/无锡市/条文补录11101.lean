import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第四十一条（节选）　村（居）民委员会、农村集体经济组织等应当在镇（街道）和村（社区）党组织的领导下，实行民主选举、民主协商、民主决策、民主管理、民主监督，发展农村集体经济，维护农民合法权益，健全村务、财务公开制度和监督机制，接受村（居）民监督。
并列措施记录核对
-/
def check_11cef00b7965_41 : Rule :=
  ⟨"村（居）民委员会、农村集体经济组织等应当在镇（街道）和村（社区）党组织的领导下，实行民主选举、民主协商、民主决策、民主管理、民主监督，发展农村集体经济，维护农民合法权益，健全村务、财务公开制度和监督机制，接受村（居）民监督。", ["民主选举", "民主协商", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_11cef00b7965_41 (e : Evidence) :
    review check_11cef00b7965_41 e = .recorded ↔ e.scope check_11cef00b7965_41.passage = .yes ∧ e.sameCase = .yes ∧
      check_11cef00b7965_41.items ≠ [] ∧ (∀ x ∈ check_11cef00b7965_41.items, e.item x = .yes) ∧
      relationFact check_11cef00b7965_41 e = .yes :=
  recorded_iff check_11cef00b7965_41 e
example : tests check_11cef00b7965_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第五条（节选）　本市排水实行统一规划、配套建设、雨污分流和建设、维护、管理并重的原则。
原则的逐项及关联记录
-/
def check_949201351e5f_5 : Rule :=
  ⟨"本市排水实行统一规划、配套建设、雨污分流和建设、维护、管理并重的原则。", ["统一规划", "配套建设", "雨污分流和建设", "维护", "管理并重"], .link⟩
theorem rule_949201351e5f_5 (e : Evidence) :
    review check_949201351e5f_5 e = .recorded ↔ e.scope check_949201351e5f_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_949201351e5f_5.items ≠ [] ∧ (∀ x ∈ check_949201351e5f_5.items, e.item x = .yes) ∧
      relationFact check_949201351e5f_5 e = .yes :=
  recorded_iff check_949201351e5f_5 e
example : tests check_949201351e5f_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
