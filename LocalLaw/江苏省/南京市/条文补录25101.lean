import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第三条（节选）　消防工作贯彻预防为主、防消结合的方针，坚持人民至上、生命至上，实行消防安全党政同责，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，落实管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，建立健全消防安全责任制和社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_46663b52e1c9_3 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，坚持人民至上、生命至上，实行消防安全党政同责，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，落实管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，建立健全消防安全责任制和社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_46663b52e1c9_3 (e : Evidence) :
    review check_46663b52e1c9_3 e = .recorded ↔ e.scope check_46663b52e1c9_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_46663b52e1c9_3.items ≠ [] ∧ (∀ x ∈ check_46663b52e1c9_3.items, e.item x = .yes) ∧
      relationFact check_46663b52e1c9_3 e = .yes :=
  recorded_iff check_46663b52e1c9_3 e
example : tests check_46663b52e1c9_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第三条（节选）　非物质文化遗产保护工作坚持保护为主、抢救第一、传承发展、合理利用的方针，遵循政府主导、社会参与、统筹规划、分类保护的原则，注重非物质文化遗产的原真性、整体性和传承性。
明示工作方针与并列要求
-/
def check_d17ffa001aa2_3 : Rule :=
  ⟨"非物质文化遗产保护工作坚持保护为主、抢救第一、传承发展、合理利用的方针，遵循政府主导、社会参与、统筹规划、分类保护的原则，注重非物质文化遗产的原真性、整体性和传承性。", ["保护为主", "抢救第一", "传承发展", "合理利用"], .plain⟩
theorem rule_d17ffa001aa2_3 (e : Evidence) :
    review check_d17ffa001aa2_3 e = .recorded ↔ e.scope check_d17ffa001aa2_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_d17ffa001aa2_3.items ≠ [] ∧ (∀ x ∈ check_d17ffa001aa2_3.items, e.item x = .yes) ∧
      relationFact check_d17ffa001aa2_3 e = .yes :=
  recorded_iff check_d17ffa001aa2_3 e
example : tests check_d17ffa001aa2_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
