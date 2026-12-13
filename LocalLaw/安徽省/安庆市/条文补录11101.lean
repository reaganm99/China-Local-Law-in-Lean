import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第三条（节选）　养犬活动实行严格管理、禁限结合、养犬人自律、基层群众性自治组织参与和社会公众监督相结合的原则。
原则的逐项及关联记录
-/
def check_0c9fa7fb8606_3 : Rule :=
  ⟨"养犬活动实行严格管理、禁限结合、养犬人自律、基层群众性自治组织参与和社会公众监督相结合的原则。", ["严格管理", "禁限结合", "养犬人自律", "基层群众性自治组织参与和社会公众监督相结合"], .link⟩
theorem rule_0c9fa7fb8606_3 (e : Evidence) :
    review check_0c9fa7fb8606_3 e = .recorded ↔ e.scope check_0c9fa7fb8606_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_0c9fa7fb8606_3.items ≠ [] ∧ (∀ x ∈ check_0c9fa7fb8606_3.items, e.item x = .yes) ∧
      relationFact check_0c9fa7fb8606_3 e = .yes :=
  recorded_iff check_0c9fa7fb8606_3 e
example : tests check_0c9fa7fb8606_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《安庆市长江江豚保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394
原文节选
第三条（节选）　长江江豚保护实行政府领导、部门分工负责、社会共同参与的保护机制，坚持严格监管、统筹协调以及就地保护优先、就地保护与迁地保护相结合的原则。
原则的逐项及关联记录
-/
def check_e3b24f71ce2e_3 : Rule :=
  ⟨"长江江豚保护实行政府领导、部门分工负责、社会共同参与的保护机制，坚持严格监管、统筹协调以及就地保护优先、就地保护与迁地保护相结合的原则。", ["严格监管", "统筹协调以及就地保护优先", "就地保护与迁地保护相结合"], .link⟩
theorem rule_e3b24f71ce2e_3 (e : Evidence) :
    review check_e3b24f71ce2e_3 e = .recorded ↔ e.scope check_e3b24f71ce2e_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_e3b24f71ce2e_3.items ≠ [] ∧ (∀ x ∈ check_e3b24f71ce2e_3.items, e.item x = .yes) ∧
      relationFact check_e3b24f71ce2e_3 e = .yes :=
  recorded_iff check_e3b24f71ce2e_3 e
example : tests check_e3b24f71ce2e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
