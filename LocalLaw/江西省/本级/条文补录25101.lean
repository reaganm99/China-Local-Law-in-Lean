import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第三条（节选）　医疗纠纷的预防与处理，实行属地管理、分级负责、预防为主、依法处理的原则。
明示工作方针与并列要求
-/
def check_6bc161365c4e_3 : Rule :=
  ⟨"医疗纠纷的预防与处理，实行属地管理、分级负责、预防为主、依法处理的原则。", ["属地管理", "分级负责", "预防为主", "依法处理"], .plain⟩
theorem rule_6bc161365c4e_3 (e : Evidence) :
    review check_6bc161365c4e_3 e = .recorded ↔ e.scope check_6bc161365c4e_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_6bc161365c4e_3.items ≠ [] ∧ (∀ x ∈ check_6bc161365c4e_3.items, e.item x = .yes) ∧
      relationFact check_6bc161365c4e_3 e = .yes :=
  recorded_iff check_6bc161365c4e_3 e
example : tests check_6bc161365c4e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第四条（节选）　植物保护工作应当遵循预防为主、综合治理的方针，坚持农业有害生物治理与农产品质量安全、环境保护并重的原则。
明示工作方针与并列要求
-/
def check_57b3eac4a48f_4 : Rule :=
  ⟨"植物保护工作应当遵循预防为主、综合治理的方针，坚持农业有害生物治理与农产品质量安全、环境保护并重的原则。", ["预防为主", "综合治理"], .plain⟩
theorem rule_57b3eac4a48f_4 (e : Evidence) :
    review check_57b3eac4a48f_4 e = .recorded ↔ e.scope check_57b3eac4a48f_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_57b3eac4a48f_4.items ≠ [] ∧ (∀ x ∈ check_57b3eac4a48f_4.items, e.item x = .yes) ∧
      relationFact check_57b3eac4a48f_4 e = .yes :=
  recorded_iff check_57b3eac4a48f_4 e
example : tests check_57b3eac4a48f_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第三条（节选）　消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_af7a4912421b_3 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_af7a4912421b_3 (e : Evidence) :
    review check_af7a4912421b_3 e = .recorded ↔ e.scope check_af7a4912421b_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_af7a4912421b_3.items ≠ [] ∧ (∀ x ∈ check_af7a4912421b_3.items, e.item x = .yes) ∧
      relationFact check_af7a4912421b_3 e = .yes :=
  recorded_iff check_af7a4912421b_3 e
example : tests check_af7a4912421b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
