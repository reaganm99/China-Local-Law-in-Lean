import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第二十一条（节选）　行政执法部门应当严格规范公正文明执法，
办理程度核对
-/
def check_99fc2cf806ac_21 : Rule := ⟨"行政执法部门", .quality, "严格", "规范公正文明执法"⟩
theorem rule_99fc2cf806ac_21 (e : Evidence) :
    review check_99fc2cf806ac_21 e = .met ↔ fulfilled check_99fc2cf806ac_21 e :=
  met_iff check_99fc2cf806ac_21 e
example : tests check_99fc2cf806ac_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
