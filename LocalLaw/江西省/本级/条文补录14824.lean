import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第四十条（节选）　鄱阳湖湿地区域内的湿地自然保护区和湿地公园管理机构，以及省人民政府林业主管部门设立的湿地保护监测站，应当依法履行职责，
行动合法性核对
-/
def check_017f367cf7cb_40 : Rule := ⟨"鄱阳湖湿地区域内的湿地自然保护区和湿地公园管理机构，以及省人民政府林业主管部门设立的湿地保护监测站，", .lawful, "依法", "履行职责"⟩
theorem rule_017f367cf7cb_40 (e : Evidence) :
    review check_017f367cf7cb_40 e = .met ↔ fulfilled check_017f367cf7cb_40 e :=
  met_iff check_017f367cf7cb_40 e
example : tests check_017f367cf7cb_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
