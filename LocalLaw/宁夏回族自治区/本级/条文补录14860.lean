import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第十四条（节选）　行政执法主体应当严格遵守法律、法规和规章有关行政执法程序的规定；
办理程度核对
-/
def check_59a581020a34_14 : Rule := ⟨"行政执法主体", .quality, "严格", "遵守法律、法规和规章有关行政执法程序的规定"⟩
theorem rule_59a581020a34_14 (e : Evidence) :
    review check_59a581020a34_14 e = .met ↔ fulfilled check_59a581020a34_14 e :=
  met_iff check_59a581020a34_14 e
example : tests check_59a581020a34_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
