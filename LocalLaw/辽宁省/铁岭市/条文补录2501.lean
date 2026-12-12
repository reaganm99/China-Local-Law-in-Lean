import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第六条（节选）　企业事业单位、社会团体和其他组织应当积极参与文明行为促进工作。
办理程度核对
-/
def check_e609d94b809c_6 : Rule := ⟨"企业事业单位、社会团体和其他组织", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_e609d94b809c_6 (e : Evidence) :
    review check_e609d94b809c_6 e = .met ↔ fulfilled check_e609d94b809c_6 e :=
  met_iff check_e609d94b809c_6 e
example : tests check_e609d94b809c_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第十一条（节选）　气象主管机构应当依法组织对国土空间规划、国家和省、市重大建设工程、重大区域性经济开发项目，
行动合法性核对
-/
def check_fb081004fcea_11 : Rule := ⟨"气象主管机构", .lawful, "依法", "组织对国土空间规划、国家和省、市重大建设工程、重大区域性经济开发项目"⟩
theorem rule_fb081004fcea_11 (e : Evidence) :
    review check_fb081004fcea_11 e = .met ↔ fulfilled check_fb081004fcea_11 e :=
  met_iff check_fb081004fcea_11 e
example : tests check_fb081004fcea_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
