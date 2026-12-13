import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第二十七条（节选）　行政复议机关对当事人提出的行政复议申请，应当依法予以受理，
行动合法性核对
-/
def check_9c7edd3960be_27 : Rule := ⟨"行政复议机关对当事人提出的行政复议申请，", .lawful, "依法", "予以受理"⟩
theorem rule_9c7edd3960be_27 (e : Evidence) :
    review check_9c7edd3960be_27 e = .met ↔ fulfilled check_9c7edd3960be_27 e :=
  met_iff check_9c7edd3960be_27 e
example : tests check_9c7edd3960be_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
