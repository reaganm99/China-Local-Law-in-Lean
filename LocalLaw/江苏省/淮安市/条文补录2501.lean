import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第七条（节选）　公民应当积极参与文明行为促进活动。
办理程度核对
-/
def check_da58e444018b_7 : Rule := ⟨"公民", .quality, "积极", "参与文明行为促进活动"⟩
theorem rule_da58e444018b_7 (e : Evidence) :
    review check_da58e444018b_7 e = .met ↔ fulfilled check_da58e444018b_7 e :=
  met_iff check_da58e444018b_7 e
example : tests check_da58e444018b_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
