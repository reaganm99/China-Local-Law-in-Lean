import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第三条（节选）　城市市容和环境卫生工作实行统一领导、分区负责、专业管理、公众参与和社会监督相结合的原则。
原则的逐项及关联记录
-/
def check_95c5dd905a4d_3 : Rule :=
  ⟨"城市市容和环境卫生工作实行统一领导、分区负责、专业管理、公众参与和社会监督相结合的原则。", ["统一领导", "分区负责", "专业管理", "公众参与和社会监督相结合"], .link⟩
theorem rule_95c5dd905a4d_3 (e : Evidence) :
    review check_95c5dd905a4d_3 e = .recorded ↔ e.scope check_95c5dd905a4d_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_95c5dd905a4d_3.items ≠ [] ∧ (∀ x ∈ check_95c5dd905a4d_3.items, e.item x = .yes) ∧
      relationFact check_95c5dd905a4d_3 e = .yes :=
  recorded_iff check_95c5dd905a4d_3 e
example : tests check_95c5dd905a4d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第四条（节选）　民间传世铜鼓保护工作贯彻保护为主、合理利用、加强管理、传承发展的方针。
并列工作原则逐项记录
-/
def check_f16056c8603f_4 : Rule :=
  ⟨"民间传世铜鼓保护工作贯彻保护为主、合理利用、加强管理、传承发展的方针。", ["保护为主", "合理利用", "加强管理", "传承发展"], .plain⟩
theorem rule_f16056c8603f_4 (e : Evidence) :
    review check_f16056c8603f_4 e = .recorded ↔ e.scope check_f16056c8603f_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_f16056c8603f_4.items ≠ [] ∧ (∀ x ∈ check_f16056c8603f_4.items, e.item x = .yes) ∧
      relationFact check_f16056c8603f_4 e = .yes :=
  recorded_iff check_f16056c8603f_4 e
example : tests check_f16056c8603f_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
