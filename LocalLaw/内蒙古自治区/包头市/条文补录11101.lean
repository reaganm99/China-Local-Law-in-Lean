import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第三条（节选）　城市绿化工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持以人为本、生态优先、以水定绿、因地制宜、科学规划、节约集约、适度绿化、建管并重的原则，兼顾自然生态效应、休闲游憩需求和历史人文保护。
原则的逐项及关联记录
-/
def check_fb6ea4ccd338_3 : Rule :=
  ⟨"城市绿化工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持以人为本、生态优先、以水定绿、因地制宜、科学规划、节约集约、适度绿化、建管并重的原则，兼顾自然生态效应、休闲游憩需求和历史人文保护。", ["以人为本", "生态优先", "以水定绿", "因地制宜", "科学规划", "节约集约", "适度绿化", "建管并重"], .link⟩
theorem rule_fb6ea4ccd338_3 (e : Evidence) :
    review check_fb6ea4ccd338_3 e = .recorded ↔ e.scope check_fb6ea4ccd338_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_fb6ea4ccd338_3.items ≠ [] ∧ (∀ x ∈ check_fb6ea4ccd338_3.items, e.item x = .yes) ∧
      relationFact check_fb6ea4ccd338_3 e = .yes :=
  recorded_iff check_fb6ea4ccd338_3 e
example : tests check_fb6ea4ccd338_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第三条（节选）　市政设施管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循以人为本、统筹规划、科学养护、安全便民和建设、养护、管理并重的原则。
原则的逐项及关联记录
-/
def check_2adbdcce9b70_3 : Rule :=
  ⟨"市政设施管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循以人为本、统筹规划、科学养护、安全便民和建设、养护、管理并重的原则。", ["以人为本", "统筹规划", "科学养护", "安全便民和建设", "养护", "管理并重"], .link⟩
theorem rule_2adbdcce9b70_3 (e : Evidence) :
    review check_2adbdcce9b70_3 e = .recorded ↔ e.scope check_2adbdcce9b70_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_2adbdcce9b70_3.items ≠ [] ∧ (∀ x ∈ check_2adbdcce9b70_3.items, e.item x = .yes) ∧
      relationFact check_2adbdcce9b70_3 e = .yes :=
  recorded_iff check_2adbdcce9b70_3 e
example : tests check_2adbdcce9b70_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
