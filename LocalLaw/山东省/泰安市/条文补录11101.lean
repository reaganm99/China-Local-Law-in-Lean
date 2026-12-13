import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第四条（节选）　大汶口文化遗址保护坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，确保历史的真实性、完整性和文化延续性，统筹协调遗址保护与当地经济、社会、生态环境的可持续发展。
并列工作原则逐项记录
-/
def check_99aad82d84eb_4 : Rule :=
  ⟨"大汶口文化遗址保护坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，确保历史的真实性、完整性和文化延续性，统筹协调遗址保护与当地经济、社会、生态环境的可持续发展。", ["保护第一", "加强管理", "挖掘价值", "有效利用", "让文物活起来"], .plain⟩
theorem rule_99aad82d84eb_4 (e : Evidence) :
    review check_99aad82d84eb_4 e = .recorded ↔ e.scope check_99aad82d84eb_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_99aad82d84eb_4.items ≠ [] ∧ (∀ x ∈ check_99aad82d84eb_4.items, e.item x = .yes) ∧
      relationFact check_99aad82d84eb_4 e = .yes :=
  recorded_iff check_99aad82d84eb_4 e
example : tests check_99aad82d84eb_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第七条（节选）　按照属地管理、分级负责的原则，推行汶阳田田长制，加强对汶阳田保护的网格化监管，强化对汶阳田的严格保护。
并列工作原则逐项记录
-/
def check_cc68abffa4dd_7 : Rule :=
  ⟨"按照属地管理、分级负责的原则，推行汶阳田田长制，加强对汶阳田保护的网格化监管，强化对汶阳田的严格保护。", ["属地管理", "分级负责"], .plain⟩
theorem rule_cc68abffa4dd_7 (e : Evidence) :
    review check_cc68abffa4dd_7 e = .recorded ↔ e.scope check_cc68abffa4dd_7.passage = .yes ∧ e.sameCase = .yes ∧
      check_cc68abffa4dd_7.items ≠ [] ∧ (∀ x ∈ check_cc68abffa4dd_7.items, e.item x = .yes) ∧
      relationFact check_cc68abffa4dd_7 e = .yes :=
  recorded_iff check_cc68abffa4dd_7 e
example : tests check_cc68abffa4dd_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
