import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第四条（节选）　城市供水和节约用水工作实行开发水源和计划用水、节约用水相结合的原则。
原则的逐项及关联记录
-/
def check_30a492a1f802_4 : Rule :=
  ⟨"城市供水和节约用水工作实行开发水源和计划用水、节约用水相结合的原则。", ["开发水源和计划用水", "节约用水相结合"], .link⟩
theorem rule_30a492a1f802_4 (e : Evidence) :
    review check_30a492a1f802_4 e = .recorded ↔ e.scope check_30a492a1f802_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_30a492a1f802_4.items ≠ [] ∧ (∀ x ∈ check_30a492a1f802_4.items, e.item x = .yes) ∧
      relationFact check_30a492a1f802_4 e = .yes :=
  recorded_iff check_30a492a1f802_4 e
example : tests check_30a492a1f802_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_496b186005d9_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_496b186005d9_2 (e : Evidence) :
    review check_496b186005d9_2 e = .recorded ↔ e.scope check_496b186005d9_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_496b186005d9_2.items ≠ [] ∧ (∀ x ∈ check_496b186005d9_2.items, e.item x = .yes) ∧
      relationFact check_496b186005d9_2 e = .yes :=
  recorded_iff check_496b186005d9_2 e
example : tests check_496b186005d9_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第十二条（节选）　政务数据的共享应当遵循共享为常态、不共享为例外的原则。
并列工作原则逐项记录
-/
def check_85f02f3fc469_12 : Rule :=
  ⟨"政务数据的共享应当遵循共享为常态、不共享为例外的原则。", ["共享为常态", "不共享为例外"], .plain⟩
theorem rule_85f02f3fc469_12 (e : Evidence) :
    review check_85f02f3fc469_12 e = .recorded ↔ e.scope check_85f02f3fc469_12.passage = .yes ∧ e.sameCase = .yes ∧
      check_85f02f3fc469_12.items ≠ [] ∧ (∀ x ∈ check_85f02f3fc469_12.items, e.item x = .yes) ∧
      relationFact check_85f02f3fc469_12 e = .yes :=
  recorded_iff check_85f02f3fc469_12 e
example : tests check_85f02f3fc469_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
