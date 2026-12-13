import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第四条（节选）　生产经营单位的从业人员有依法获得安全生产保障的权利，并应当依法履行安全生产方面的义务。
行动合法性核对
-/
def check_4731334622b0_4 : Rule := ⟨"生产经营单位的从业人员有依法获得安全生产保障的权利，并", .lawful, "依法", "履行安全生产方面的义务"⟩
theorem rule_4731334622b0_4 (e : Evidence) :
    review check_4731334622b0_4 e = .met ↔ fulfilled check_4731334622b0_4 e :=
  met_iff check_4731334622b0_4 e
example : tests check_4731334622b0_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
