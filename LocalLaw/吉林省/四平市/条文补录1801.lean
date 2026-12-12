import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第五条（节选）　市、县（市）人民政府应当依据城市总体规划，组织编制、实施停车场建设专项规划。
依明示要求办理
-/
def check_c5f4d9d4e108_5 : Rule := ⟨"市、县（市）人民政府", .instruction, "依据城市总体规划", "组织编制、实施停车场建设专项规划"⟩
theorem rule_c5f4d9d4e108_5 (e : Evidence) :
    review check_c5f4d9d4e108_5 e = .missing ↔ gap check_c5f4d9d4e108_5 e :=
  gap_iff check_c5f4d9d4e108_5 e
example : tests check_c5f4d9d4e108_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第二十六条（节选）　市、县（市）区人民政府应当根据当地老鼠、苍蝇、蚊子、蟑螂等病媒生物活动规律和预防控制工作的需要，采取综合防治措施，
根据实际情况办理
-/
def check_c2289e226f3f_26 : Rule := ⟨"市、县（市）区人民政府", .circumstance, "根据当地老鼠、苍蝇、蚊子、蟑螂等病媒生物活动规律和预防控制工作的需要", "采取综合防治措施"⟩
theorem rule_c2289e226f3f_26 (e : Evidence) :
    review check_c2289e226f3f_26 e = .missing ↔ gap check_c2289e226f3f_26 e :=
  gap_iff check_c2289e226f3f_26 e
example : tests check_c2289e226f3f_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
