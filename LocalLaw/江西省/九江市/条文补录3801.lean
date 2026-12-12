import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第三条（节选）　历史建筑的保护应当遵循严格保护、科学管理、合理利用、社会参与的原则。
原则适用核对
-/
def check_7f35c026810a_3 : Rule := ⟨"历史建筑的保护", none, .principle, "严格保护、科学管理、合理利用、社会参与的原则",
    "严格保护、科学管理、合理利用、社会参与的原则", [], none⟩
theorem rule_7f35c026810a_3 (e : Evidence) :
    review check_7f35c026810a_3 e = .unmet ↔ gap check_7f35c026810a_3 e :=
  gap_iff check_7f35c026810a_3 e
example : tests check_7f35c026810a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《九江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d4df830de5dc3
原文节选
第十五条（节选）　维护和修缮历史建筑，应当符合有关技术规范、质量标准和保护图则的要求。
符合要求核对
-/
def check_7f35c026810a_15 : Rule := ⟨"维护和修缮历史建筑，", none, .matchRule, "有关技术规范、质量标准和保护图则的要求",
    "有关技术规范、质量标准和保护图则的要求", [], none⟩
theorem rule_7f35c026810a_15 (e : Evidence) :
    review check_7f35c026810a_15 e = .unmet ↔ gap check_7f35c026810a_15 e :=
  gap_iff check_7f35c026810a_15 e
example : tests check_7f35c026810a_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
