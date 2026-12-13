import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第十七条（节选）　安装其他电器、电力、电信等设施，应当严格执行国家有关规定，
办理程度核对
-/
def check_4028106d266e_17 : Rule := ⟨"安装其他电器、电力、电信等设施，", .quality, "严格", "执行国家有关规定"⟩
theorem rule_4028106d266e_17 (e : Evidence) :
    review check_4028106d266e_17 e = .met ↔ fulfilled check_4028106d266e_17 e :=
  met_iff check_4028106d266e_17 e
example : tests check_4028106d266e_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
