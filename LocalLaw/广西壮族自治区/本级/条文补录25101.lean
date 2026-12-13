import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第八条（节选）　自贸试验区建立允许试错、宽容失误的机制。
陈述事项逐项核实
-/
def check_c0adb6b0108b_8 : Rule :=
  ⟨"自贸试验区建立允许试错、宽容失误的机制。", ["允许试错", "宽容失误"], .series⟩
theorem rule_c0adb6b0108b_8 (e : Evidence) :
    review check_c0adb6b0108b_8 e = .recorded ↔ e.scope check_c0adb6b0108b_8.passage = .yes ∧ e.sameCase = .yes ∧
      check_c0adb6b0108b_8.items ≠ [] ∧ (∀ x ∈ check_c0adb6b0108b_8.items, e.item x = .yes) ∧
      relationFact check_c0adb6b0108b_8 e = .yes :=
  recorded_iff check_c0adb6b0108b_8 e
example : tests check_c0adb6b0108b_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第三条（节选）　消防工作坚持党的全面领导，坚持人民至上、生命至上，统筹发展和安全，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
明示工作方针与协调关系
-/
def check_c72ecc48ed37_3 : Rule :=
  ⟨"消防工作坚持党的全面领导，坚持人民至上、生命至上，统筹发展和安全，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。", ["预防为主", "防消结合"], .link⟩
theorem rule_c72ecc48ed37_3 (e : Evidence) :
    review check_c72ecc48ed37_3 e = .recorded ↔ e.scope check_c72ecc48ed37_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_c72ecc48ed37_3.items ≠ [] ∧ (∀ x ∈ check_c72ecc48ed37_3.items, e.item x = .yes) ∧
      relationFact check_c72ecc48ed37_3 e = .yes :=
  recorded_iff check_c72ecc48ed37_3 e
example : tests check_c72ecc48ed37_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第四条（节选）　突发事件应对工作坚持预防为主、预防与应急相结合的原则，实行统一领导、综合协调、分类管理、分级负责、属地管理为主的应急管理体制。
明示工作方针与协调关系
-/
def check_1f21668d2bba_4 : Rule :=
  ⟨"突发事件应对工作坚持预防为主、预防与应急相结合的原则，实行统一领导、综合协调、分类管理、分级负责、属地管理为主的应急管理体制。", ["预防为主", "预防与应急相结合"], .link⟩
theorem rule_1f21668d2bba_4 (e : Evidence) :
    review check_1f21668d2bba_4 e = .recorded ↔ e.scope check_1f21668d2bba_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_1f21668d2bba_4.items ≠ [] ∧ (∀ x ∈ check_1f21668d2bba_4.items, e.item x = .yes) ∧
      relationFact check_1f21668d2bba_4 e = .yes :=
  recorded_iff check_1f21668d2bba_4 e
example : tests check_1f21668d2bba_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第十六条（节选）　红色资源保护实行抢救性保护和预防性保护、本体保护和周边保护、单点保护和集群保护相结合的原则。
明示工作方针与协调关系
-/
def check_0e52eec342f2_16 : Rule :=
  ⟨"红色资源保护实行抢救性保护和预防性保护、本体保护和周边保护、单点保护和集群保护相结合的原则。", ["抢救性保护和预防性保护", "本体保护和周边保护", "单点保护和集群保护相结合"], .link⟩
theorem rule_0e52eec342f2_16 (e : Evidence) :
    review check_0e52eec342f2_16 e = .recorded ↔ e.scope check_0e52eec342f2_16.passage = .yes ∧ e.sameCase = .yes ∧
      check_0e52eec342f2_16.items ≠ [] ∧ (∀ x ∈ check_0e52eec342f2_16.items, e.item x = .yes) ∧
      relationFact check_0e52eec342f2_16 e = .yes :=
  recorded_iff check_0e52eec342f2_16 e
example : tests check_0e52eec342f2_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
