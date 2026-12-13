import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第三条（节选）　市容和环境卫生工作按照统一领导、分级负责、属地管理、公众参与和社会监督相结合的原则，实行科学化、精细化、智能化的管理。
原则的逐项及关联记录
-/
def check_1a2c3b94b74e_3 : Rule :=
  ⟨"市容和环境卫生工作按照统一领导、分级负责、属地管理、公众参与和社会监督相结合的原则，实行科学化、精细化、智能化的管理。", ["统一领导", "分级负责", "属地管理", "公众参与和社会监督相结合"], .link⟩
theorem rule_1a2c3b94b74e_3 (e : Evidence) :
    review check_1a2c3b94b74e_3 e = .recorded ↔ e.scope check_1a2c3b94b74e_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_1a2c3b94b74e_3.items ≠ [] ∧ (∀ x ∈ check_1a2c3b94b74e_3.items, e.item x = .yes) ∧
      relationFact check_1a2c3b94b74e_3 e = .yes :=
  recorded_iff check_1a2c3b94b74e_3 e
example : tests check_1a2c3b94b74e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第三条（节选）　对矿产资源勘查、开发利用、保护和管理实行统一规划、合理布局、综合勘查、合理开采和综合利用的方针。
并列工作原则逐项记录
-/
def check_acc68d3d4573_3 : Rule :=
  ⟨"对矿产资源勘查、开发利用、保护和管理实行统一规划、合理布局、综合勘查、合理开采和综合利用的方针。", ["统一规划", "合理布局", "综合勘查", "合理开采和综合利用"], .plain⟩
theorem rule_acc68d3d4573_3 (e : Evidence) :
    review check_acc68d3d4573_3 e = .recorded ↔ e.scope check_acc68d3d4573_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_acc68d3d4573_3.items ≠ [] ∧ (∀ x ∈ check_acc68d3d4573_3.items, e.item x = .yes) ∧
      relationFact check_acc68d3d4573_3 e = .yes :=
  recorded_iff check_acc68d3d4573_3 e
example : tests check_acc68d3d4573_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
