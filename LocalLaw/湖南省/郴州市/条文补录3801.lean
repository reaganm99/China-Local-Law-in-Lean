import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第三条（节选）　房屋安全管理应当遵循安全使用、权责统一、预防为主、防治结合的原则。
原则适用核对
-/
def check_f75dcba1fc6f_3 : Rule := ⟨"房屋安全管理", none, .principle, "安全使用、权责统一、预防为主、防治结合的原则",
    "安全使用、权责统一、预防为主、防治结合的原则", [], none⟩
theorem rule_f75dcba1fc6f_3 (e : Evidence) :
    review check_f75dcba1fc6f_3 e = .unmet ↔ gap check_f75dcba1fc6f_3 e :=
  gap_iff check_f75dcba1fc6f_3 e
example : tests check_f75dcba1fc6f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
