import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第三条（节选）　养犬管理实行政府部门监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。
原则的逐项及关联记录
-/
def check_9526c430861e_3 : Rule :=
  ⟨"养犬管理实行政府部门监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。", ["政府部门监管", "养犬人自律", "基层组织参与和社会公众监督相结合"], .link⟩
theorem rule_9526c430861e_3 (e : Evidence) :
    review check_9526c430861e_3 e = .recorded ↔ e.scope check_9526c430861e_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_9526c430861e_3.items ≠ [] ∧ (∀ x ∈ check_9526c430861e_3.items, e.item x = .yes) ∧
      relationFact check_9526c430861e_3 e = .yes :=
  recorded_iff check_9526c430861e_3 e
example : tests check_9526c430861e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第五条（节选）　城市供水用水实行合理开发、保护水资源和计划用水、节约用水相结合的原则。
原则的逐项及关联记录
-/
def check_59caad0b5898_5 : Rule :=
  ⟨"城市供水用水实行合理开发、保护水资源和计划用水、节约用水相结合的原则。", ["合理开发", "保护水资源和计划用水", "节约用水相结合"], .link⟩
theorem rule_59caad0b5898_5 (e : Evidence) :
    review check_59caad0b5898_5 e = .recorded ↔ e.scope check_59caad0b5898_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_59caad0b5898_5.items ≠ [] ∧ (∀ x ∈ check_59caad0b5898_5.items, e.item x = .yes) ∧
      relationFact check_59caad0b5898_5 e = .yes :=
  recorded_iff check_59caad0b5898_5 e
example : tests check_59caad0b5898_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第五条（节选）　城市道路管理实行统一规划、配套建设、协调发展和建设、养护、管理并重的原则。
原则的逐项及关联记录
-/
def check_5263dfcf94ea_5 : Rule :=
  ⟨"城市道路管理实行统一规划、配套建设、协调发展和建设、养护、管理并重的原则。", ["统一规划", "配套建设", "协调发展和建设", "养护", "管理并重"], .link⟩
theorem rule_5263dfcf94ea_5 (e : Evidence) :
    review check_5263dfcf94ea_5 e = .recorded ↔ e.scope check_5263dfcf94ea_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_5263dfcf94ea_5.items ≠ [] ∧ (∀ x ∈ check_5263dfcf94ea_5.items, e.item x = .yes) ∧
      relationFact check_5263dfcf94ea_5 e = .yes :=
  recorded_iff check_5263dfcf94ea_5 e
example : tests check_5263dfcf94ea_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
