import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第二十二条（节选）　自治区人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_86c365e18969_22 : Rule := ⟨"自治区人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_86c365e18969_22 (e : Evidence) :
    review check_86c365e18969_22 e = .met ↔ fulfilled check_86c365e18969_22 e :=
  met_iff check_86c365e18969_22 e
example : tests check_86c365e18969_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
