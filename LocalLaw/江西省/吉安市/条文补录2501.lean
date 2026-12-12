import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第六条（节选）　安福县人民政府及有关部门和吉安武功山景区内的乡（镇）人民政府以及其他有关单位，应当依法配合、支持安福武功山管委会对吉安武功山景区的管理工作。
行动合法性核对
-/
def check_1c5f80e3536d_6 : Rule := ⟨"安福县人民政府及有关部门和吉安武功山景区内的乡（镇）人民政府以及其他有关单位，", .lawful, "依法", "配合、支持安福武功山管委会对吉安武功山景区的管理工作"⟩
theorem rule_1c5f80e3536d_6 (e : Evidence) :
    review check_1c5f80e3536d_6 e = .met ↔ fulfilled check_1c5f80e3536d_6 e :=
  met_iff check_1c5f80e3536d_6 e
example : tests check_1c5f80e3536d_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
