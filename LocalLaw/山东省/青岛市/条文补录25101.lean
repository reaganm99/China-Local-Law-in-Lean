import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第四条（节选）　突发事件应对工作实行预防为主、预防与应急相结合的原则，建立统一领导、综合协调、分类管理、分级负责、属地管理为主的应急管理体制。
明示工作方针与协调关系
-/
def check_4cd48f082797_4 : Rule :=
  ⟨"突发事件应对工作实行预防为主、预防与应急相结合的原则，建立统一领导、综合协调、分类管理、分级负责、属地管理为主的应急管理体制。", ["预防为主", "预防与应急相结合"], .link⟩
theorem rule_4cd48f082797_4 (e : Evidence) :
    review check_4cd48f082797_4 e = .recorded ↔ e.scope check_4cd48f082797_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_4cd48f082797_4.items ≠ [] ∧ (∀ x ∈ check_4cd48f082797_4.items, e.item x = .yes) ∧
      relationFact check_4cd48f082797_4 e = .yes :=
  recorded_iff check_4cd48f082797_4 e
example : tests check_4cd48f082797_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
