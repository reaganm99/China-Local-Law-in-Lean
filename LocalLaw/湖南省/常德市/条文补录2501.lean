import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第二十六条（节选）　农村村民住房建设竣工后，乡镇人民政府应当依法对农村宅基地批准书和乡村建设规划许可证实施情况进行现场核实，
行动合法性核对
-/
def check_b4cd5f3e43f3_26 : Rule := ⟨"农村村民住房建设竣工后，乡镇人民政府", .lawful, "依法", "对农村宅基地批准书和乡村建设规划许可证实施情况进行现场核实"⟩
theorem rule_b4cd5f3e43f3_26 (e : Evidence) :
    review check_b4cd5f3e43f3_26 e = .met ↔ fulfilled check_b4cd5f3e43f3_26 e :=
  met_iff check_b4cd5f3e43f3_26 e
example : tests check_b4cd5f3e43f3_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
