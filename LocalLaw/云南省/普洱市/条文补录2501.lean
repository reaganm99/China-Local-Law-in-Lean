import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第二十六条（节选）　市、县（区）人民政府应当逐步推进长期护理保障工作，
办理程度核对
-/
def check_0e62bd00764a_26 : Rule := ⟨"市、县（区）人民政府", .quality, "逐步", "推进长期护理保障工作"⟩
theorem rule_0e62bd00764a_26 (e : Evidence) :
    review check_0e62bd00764a_26 e = .met ↔ fulfilled check_0e62bd00764a_26 e :=
  met_iff check_0e62bd00764a_26 e
example : tests check_0e62bd00764a_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
原文节选
第五条（节选）　各级河长应当按照规定履行职责，
行动与明示依据核对
-/
def check_c0f3b68a7826_5 : Rule := ⟨"各级河长", .reference, "按照规定", "履行职责"⟩
theorem rule_c0f3b68a7826_5 (e : Evidence) :
    review check_c0f3b68a7826_5 e = .met ↔ fulfilled check_c0f3b68a7826_5 e :=
  met_iff check_c0f3b68a7826_5 e
example : tests check_c0f3b68a7826_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
