import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第三条（节选）　家庭教育实行党委领导、政府指导、部门协作、家庭负责、社会协同的工作机制。
陈述事项逐项核实
-/
def check_46d9e6c60d7d_3 : Rule :=
  ⟨"家庭教育实行党委领导、政府指导、部门协作、家庭负责、社会协同的工作机制。", ["党委领导", "政府指导", "部门协作", "家庭负责", "社会协同"], .series⟩
theorem rule_46d9e6c60d7d_3 (e : Evidence) :
    review check_46d9e6c60d7d_3 e = .recorded ↔ e.scope check_46d9e6c60d7d_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_46d9e6c60d7d_3.items ≠ [] ∧ (∀ x ∈ check_46d9e6c60d7d_3.items, e.item x = .yes) ∧
      relationFact check_46d9e6c60d7d_3 e = .yes :=
  recorded_iff check_46d9e6c60d7d_3 e
example : tests check_46d9e6c60d7d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第三条（节选）　消防工作坚持中国共产党的领导，坚持人民至上、生命至上，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，落实消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_a983eb2c3aed_3 : Rule :=
  ⟨"消防工作坚持中国共产党的领导，坚持人民至上、生命至上，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，落实消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_a983eb2c3aed_3 (e : Evidence) :
    review check_a983eb2c3aed_3 e = .recorded ↔ e.scope check_a983eb2c3aed_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_a983eb2c3aed_3.items ≠ [] ∧ (∀ x ∈ check_a983eb2c3aed_3.items, e.item x = .yes) ∧
      relationFact check_a983eb2c3aed_3 e = .yes :=
  recorded_iff check_a983eb2c3aed_3 e
example : tests check_a983eb2c3aed_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
