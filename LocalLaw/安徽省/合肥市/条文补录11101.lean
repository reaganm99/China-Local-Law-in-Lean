import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第四条（节选）　城乡规划工作实行统一领导、统一规划、统一管理。
并列措施记录核对
-/
def check_17f0adbb0342_4 : Rule :=
  ⟨"城乡规划工作实行统一领导、统一规划、统一管理。", ["统一领导", "统一规划", "统一管理"], .series⟩
theorem rule_17f0adbb0342_4 (e : Evidence) :
    review check_17f0adbb0342_4 e = .recorded ↔ e.scope check_17f0adbb0342_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_17f0adbb0342_4.items ≠ [] ∧ (∀ x ∈ check_17f0adbb0342_4.items, e.item x = .yes) ∧
      relationFact check_17f0adbb0342_4 e = .yes :=
  recorded_iff check_17f0adbb0342_4 e
example : tests check_17f0adbb0342_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第十八条（节选）　新建居民住宅区实行水表出户、一户一表、计量到户。
并列措施记录核对
-/
def check_26073ceee461_18 : Rule :=
  ⟨"新建居民住宅区实行水表出户、一户一表、计量到户。", ["水表出户", "一户一表", "计量到户"], .series⟩
theorem rule_26073ceee461_18 (e : Evidence) :
    review check_26073ceee461_18 e = .recorded ↔ e.scope check_26073ceee461_18.passage = .yes ∧ e.sameCase = .yes ∧
      check_26073ceee461_18.items ≠ [] ∧ (∀ x ∈ check_26073ceee461_18.items, e.item x = .yes) ∧
      relationFact check_26073ceee461_18 e = .yes :=
  recorded_iff check_26073ceee461_18 e
example : tests check_26073ceee461_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第四条（节选）　市政设施实行统一规划、配套建设、协调发展和建设、管理、养护并重的原则。
原则的逐项及关联记录
-/
def check_bf2c6b460b4e_4 : Rule :=
  ⟨"市政设施实行统一规划、配套建设、协调发展和建设、管理、养护并重的原则。", ["统一规划", "配套建设", "协调发展和建设", "管理", "养护并重"], .link⟩
theorem rule_bf2c6b460b4e_4 (e : Evidence) :
    review check_bf2c6b460b4e_4 e = .recorded ↔ e.scope check_bf2c6b460b4e_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_bf2c6b460b4e_4.items ≠ [] ∧ (∀ x ∈ check_bf2c6b460b4e_4.items, e.item x = .yes) ∧
      relationFact check_bf2c6b460b4e_4 e = .yes :=
  recorded_iff check_bf2c6b460b4e_4 e
example : tests check_bf2c6b460b4e_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
