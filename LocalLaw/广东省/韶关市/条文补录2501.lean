import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第十五条（节选）　农村住房建设应当优先利用原有宅基地和空闲地、荒山、荒坡等未利用地。
行动优先性核对
-/
def check_3b9c2e28eaf3_15 : Rule := ⟨"农村住房建设", .priority, "优先", "利用原有宅基地和空闲地、荒山、荒坡等未利用地"⟩
theorem rule_3b9c2e28eaf3_15 (e : Evidence) :
    review check_3b9c2e28eaf3_15 e = .met ↔ fulfilled check_3b9c2e28eaf3_15 e :=
  met_iff check_3b9c2e28eaf3_15 e
example : tests check_3b9c2e28eaf3_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
