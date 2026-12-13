import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第二十八条（节选）　自然资源主管部门应当严格控制饮用水水源保护区和保护范围内建设用地，
办理程度核对
-/
def check_ed6b243ef825_28 : Rule := ⟨"自然资源主管部门", .quality, "严格", "控制饮用水水源保护区和保护范围内建设用地"⟩
theorem rule_ed6b243ef825_28 (e : Evidence) :
    review check_ed6b243ef825_28 e = .met ↔ fulfilled check_ed6b243ef825_28 e :=
  met_iff check_ed6b243ef825_28 e
example : tests check_ed6b243ef825_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
