import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第三条（节选）　对老年人合法权益的保护实行国家、社会、家庭相结合的原则。
原则的逐项及关联记录
-/
def check_80470668d3a0_3 : Rule :=
  ⟨"对老年人合法权益的保护实行国家、社会、家庭相结合的原则。", ["国家", "社会", "家庭相结合"], .link⟩
theorem rule_80470668d3a0_3 (e : Evidence) :
    review check_80470668d3a0_3 e = .recorded ↔ e.scope check_80470668d3a0_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_80470668d3a0_3.items ≠ [] ∧ (∀ x ∈ check_80470668d3a0_3.items, e.item x = .yes) ∧
      relationFact check_80470668d3a0_3 e = .yes :=
  recorded_iff check_80470668d3a0_3 e
example : tests check_80470668d3a0_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第四十三条（节选）　城市照明应当按照节能、低碳、环保的要求，由市、县（市）、双阳区、九台区市政设施主管部门统一确定启闭时间。
并列工作原则逐项记录
-/
def check_232aed0c9b24_43 : Rule :=
  ⟨"城市照明应当按照节能、低碳、环保的要求，由市、县（市）、双阳区、九台区市政设施主管部门统一确定启闭时间。", ["节能", "低碳", "环保"], .plain⟩
theorem rule_232aed0c9b24_43 (e : Evidence) :
    review check_232aed0c9b24_43 e = .recorded ↔ e.scope check_232aed0c9b24_43.passage = .yes ∧ e.sameCase = .yes ∧
      check_232aed0c9b24_43.items ≠ [] ∧ (∀ x ∈ check_232aed0c9b24_43.items, e.item x = .yes) ∧
      relationFact check_232aed0c9b24_43 e = .yes :=
  recorded_iff check_232aed0c9b24_43 e
example : tests check_232aed0c9b24_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
