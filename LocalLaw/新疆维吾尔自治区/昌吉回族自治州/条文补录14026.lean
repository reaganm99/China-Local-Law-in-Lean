import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第三条（节选）　平安建设工作坚持党的领导，坚持以人民为中心，坚持共建共治共享，坚持依法治理、系统治理、综合治理、源头治理和专项治理，坚持属地管理和谁主管谁负责、谁经营谁负责的原则。
并列工作原则逐项记录
-/
def check_81200a7c2e1b_3 : Rule :=
  ⟨"平安建设工作坚持党的领导，坚持以人民为中心，坚持共建共治共享，坚持依法治理、系统治理、综合治理、源头治理和专项治理，坚持属地管理和谁主管谁负责、谁经营谁负责的原则。", ["属地管理和谁主管谁负责", "谁经营谁负责"], .plain⟩
theorem rule_81200a7c2e1b_3 (e : Evidence) :
    review check_81200a7c2e1b_3 e = .recorded ↔ e.scope check_81200a7c2e1b_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_81200a7c2e1b_3.items ≠ [] ∧ (∀ x ∈ check_81200a7c2e1b_3.items, e.item x = .yes) ∧
      relationFact check_81200a7c2e1b_3 e = .yes :=
  recorded_iff check_81200a7c2e1b_3 e
example : tests check_81200a7c2e1b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第三条（节选）　煤矿安全智能化建设实行企业主导、政府引导、部门监管、社会参与的运作方式，坚持以人为本、安全高效和分类建设、分级达标的原则，保障安全性，推进智能化。
并列工作原则逐项记录
-/
def check_72517a167d62_3 : Rule :=
  ⟨"煤矿安全智能化建设实行企业主导、政府引导、部门监管、社会参与的运作方式，坚持以人为本、安全高效和分类建设、分级达标的原则，保障安全性，推进智能化。", ["以人为本", "安全高效和分类建设", "分级达标"], .plain⟩
theorem rule_72517a167d62_3 (e : Evidence) :
    review check_72517a167d62_3 e = .recorded ↔ e.scope check_72517a167d62_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_72517a167d62_3.items ≠ [] ∧ (∀ x ∈ check_72517a167d62_3.items, e.item x = .yes) ∧
      relationFact check_72517a167d62_3 e = .yes :=
  recorded_iff check_72517a167d62_3 e
example : tests check_72517a167d62_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
