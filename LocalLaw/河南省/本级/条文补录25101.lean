import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第二条（节选）　消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_c61207ddad50_2 : Rule :=
  ⟨"消防工作贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_c61207ddad50_2 (e : Evidence) :
    review check_c61207ddad50_2 e = .recorded ↔ e.scope check_c61207ddad50_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_c61207ddad50_2.items ≠ [] ∧ (∀ x ∈ check_c61207ddad50_2.items, e.item x = .yes) ∧
      relationFact check_c61207ddad50_2 e = .yes :=
  recorded_iff check_c61207ddad50_2 e
example : tests check_c61207ddad50_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第三十二条（节选）　坚持和发展新时代“枫桥经验”，按照预防为主、调解优先的原则，完善矛盾纠纷源头预防、排查预警、多元化解机制，促进人民调解、行政调解、司法调解、行业性专业性调解有机衔接，形成矛盾纠纷多元化解的大调解工作格局。
明示工作方针与并列要求
-/
def check_414b8e932f98_32 : Rule :=
  ⟨"坚持和发展新时代“枫桥经验”，按照预防为主、调解优先的原则，完善矛盾纠纷源头预防、排查预警、多元化解机制，促进人民调解、行政调解、司法调解、行业性专业性调解有机衔接，形成矛盾纠纷多元化解的大调解工作格局。", ["预防为主", "调解优先"], .plain⟩
theorem rule_414b8e932f98_32 (e : Evidence) :
    review check_414b8e932f98_32 e = .recorded ↔ e.scope check_414b8e932f98_32.passage = .yes ∧ e.sameCase = .yes ∧
      check_414b8e932f98_32.items ≠ [] ∧ (∀ x ∈ check_414b8e932f98_32.items, e.item x = .yes) ∧
      relationFact check_414b8e932f98_32 e = .yes :=
  recorded_iff check_414b8e932f98_32 e
example : tests check_414b8e932f98_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
