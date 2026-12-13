import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第八条（节选）　公共场所按照谁主办谁负责、谁经营谁负责的原则，实行治安责任制。
明示工作方针与并列要求
-/
def check_7932f6c1a851_8 : Rule :=
  ⟨"公共场所按照谁主办谁负责、谁经营谁负责的原则，实行治安责任制。", ["谁主办谁负责", "谁经营谁负责"], .plain⟩
theorem rule_7932f6c1a851_8 (e : Evidence) :
    review check_7932f6c1a851_8 e = .recorded ↔ e.scope check_7932f6c1a851_8.passage = .yes ∧ e.sameCase = .yes ∧
      check_7932f6c1a851_8.items ≠ [] ∧ (∀ x ∈ check_7932f6c1a851_8.items, e.item x = .yes) ∧
      relationFact check_7932f6c1a851_8 e = .yes :=
  recorded_iff check_7932f6c1a851_8 e
example : tests check_7932f6c1a851_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第三条（节选）　消防工作贯彻预防为主、防消结合的方针，坚持人民至上、生命至上，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_01a9c73ee46d_3 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，坚持人民至上、生命至上，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_01a9c73ee46d_3 (e : Evidence) :
    review check_01a9c73ee46d_3 e = .recorded ↔ e.scope check_01a9c73ee46d_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_01a9c73ee46d_3.items ≠ [] ∧ (∀ x ∈ check_01a9c73ee46d_3.items, e.item x = .yes) ∧
      relationFact check_01a9c73ee46d_3 e = .yes :=
  recorded_iff check_01a9c73ee46d_3 e
example : tests check_01a9c73ee46d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第四条（节选）　非物质文化遗产保护工作贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与、长远规划、分步实施的原则。
明示工作方针与并列要求
-/
def check_3790a84de09f_4 : Rule :=
  ⟨"非物质文化遗产保护工作贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与、长远规划、分步实施的原则。", ["保护为主", "抢救第一", "合理利用", "传承发展"], .plain⟩
theorem rule_3790a84de09f_4 (e : Evidence) :
    review check_3790a84de09f_4 e = .recorded ↔ e.scope check_3790a84de09f_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_3790a84de09f_4.items ≠ [] ∧ (∀ x ∈ check_3790a84de09f_4.items, e.item x = .yes) ∧
      relationFact check_3790a84de09f_4 e = .yes :=
  recorded_iff check_3790a84de09f_4 e
example : tests check_3790a84de09f_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
