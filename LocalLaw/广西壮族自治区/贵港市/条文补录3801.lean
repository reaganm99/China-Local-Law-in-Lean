import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第四条（节选）　金田起义遗址保护工作应当遵循保护为主、分级管理和合理利用的原则。
原则适用核对
-/
def check_39860db91a69_4 : Rule := ⟨"金田起义遗址保护工作", none, .principle, "保护为主、分级管理和合理利用的原则",
    "保护为主、分级管理和合理利用的原则", [], none⟩
theorem rule_39860db91a69_4 (e : Evidence) :
    review check_39860db91a69_4 e = .unmet ↔ gap check_39860db91a69_4 e :=
  gap_iff check_39860db91a69_4 e
example : tests check_39860db91a69_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第三条（节选）　畜禽养殖污染防治应当坚持预防为主、防治结合、损害担责、部门监管、社会参与的原则。
原则适用核对
-/
def check_f912e94e4d4f_3 : Rule := ⟨"畜禽养殖污染防治", none, .principle, "预防为主、防治结合、损害担责、部门监管、社会参与的原则",
    "预防为主、防治结合、损害担责、部门监管、社会参与的原则", [], none⟩
theorem rule_f912e94e4d4f_3 (e : Evidence) :
    review check_f912e94e4d4f_3 e = .unmet ↔ gap check_f912e94e4d4f_3 e :=
  gap_iff check_f912e94e4d4f_3 e
example : tests check_f912e94e4d4f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
