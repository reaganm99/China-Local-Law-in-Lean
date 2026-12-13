import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第四条（节选）　建筑垃圾管理遵循减量化、资源化、无害化和谁产生谁负责的原则，构建统筹规划、政府主导、属地监管、分类处理、全过程监管的管理体系。
并列工作原则逐项记录
-/
def check_4308aac2db1e_4 : Rule :=
  ⟨"建筑垃圾管理遵循减量化、资源化、无害化和谁产生谁负责的原则，构建统筹规划、政府主导、属地监管、分类处理、全过程监管的管理体系。", ["减量化", "资源化", "无害化和谁产生谁负责"], .plain⟩
theorem rule_4308aac2db1e_4 (e : Evidence) :
    review check_4308aac2db1e_4 e = .recorded ↔ e.scope check_4308aac2db1e_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_4308aac2db1e_4.items ≠ [] ∧ (∀ x ∈ check_4308aac2db1e_4.items, e.item x = .yes) ∧
      relationFact check_4308aac2db1e_4 e = .yes :=
  recorded_iff check_4308aac2db1e_4 e
example : tests check_4308aac2db1e_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第四条（节选）　档案工作实行统一领导、分级管理的原则，健全档案管理体系，保护档案的完整、安全，便于利用。
并列工作原则逐项记录
-/
def check_3cae32e0732e_4 : Rule :=
  ⟨"档案工作实行统一领导、分级管理的原则，健全档案管理体系，保护档案的完整、安全，便于利用。", ["统一领导", "分级管理"], .plain⟩
theorem rule_3cae32e0732e_4 (e : Evidence) :
    review check_3cae32e0732e_4 e = .recorded ↔ e.scope check_3cae32e0732e_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_3cae32e0732e_4.items ≠ [] ∧ (∀ x ∈ check_3cae32e0732e_4.items, e.item x = .yes) ∧
      relationFact check_3cae32e0732e_4 e = .yes :=
  recorded_iff check_3cae32e0732e_4 e
example : tests check_3cae32e0732e_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
