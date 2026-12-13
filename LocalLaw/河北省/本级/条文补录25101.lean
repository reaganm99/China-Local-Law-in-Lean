import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第四条（节选）　保护公民举报应遵循为举报人保密、举报有功受奖和举报人合法权益不受侵害的原则。
明示工作方针与并列要求
-/
def check_d731baccf2d4_4 : Rule :=
  ⟨"保护公民举报应遵循为举报人保密、举报有功受奖和举报人合法权益不受侵害的原则。", ["为举报人保密", "举报有功受奖和举报人合法权益不受侵害"], .plain⟩
theorem rule_d731baccf2d4_4 (e : Evidence) :
    review check_d731baccf2d4_4 e = .recorded ↔ e.scope check_d731baccf2d4_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_d731baccf2d4_4.items ≠ [] ∧ (∀ x ∈ check_d731baccf2d4_4.items, e.item x = .yes) ∧
      relationFact check_d731baccf2d4_4 e = .yes :=
  recorded_iff check_d731baccf2d4_4 e
example : tests check_d731baccf2d4_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第三条（节选）　消防工作坚持人民至上、生命至上，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_7f6d626aee9b_3 : Rule :=
  ⟨"消防工作坚持人民至上、生命至上，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_7f6d626aee9b_3 (e : Evidence) :
    review check_7f6d626aee9b_3 e = .recorded ↔ e.scope check_7f6d626aee9b_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_7f6d626aee9b_3.items ≠ [] ∧ (∀ x ∈ check_7f6d626aee9b_3.items, e.item x = .yes) ∧
      relationFact check_7f6d626aee9b_3 e = .yes :=
  recorded_iff check_7f6d626aee9b_3 e
example : tests check_7f6d626aee9b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
