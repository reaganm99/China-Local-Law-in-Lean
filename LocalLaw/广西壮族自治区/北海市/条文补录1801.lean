import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第五条（节选）　市、县人民政府应当依据北海市历史文化名城保护规划，组织单独编制重点历史文化街区保护规划。
依明示要求办理
-/
def check_8ac48433caf4_5 : Rule := ⟨"市、县人民政府", .instruction, "依据北海市历史文化名城保护规划", "组织单独编制重点历史文化街区保护规划"⟩
theorem rule_8ac48433caf4_5 (e : Evidence) :
    review check_8ac48433caf4_5 e = .missing ↔ gap check_8ac48433caf4_5 e :=
  gap_iff check_8ac48433caf4_5 e
example : tests check_8ac48433caf4_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第十四条（节选）　市、县（区）人民政府应当根据生产性项目现状、市场状况，制定扶持政策，
根据实际情况办理
-/
def check_167d3175d0d2_14 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据生产性项目现状、市场状况", "制定扶持政策"⟩
theorem rule_167d3175d0d2_14 (e : Evidence) :
    review check_167d3175d0d2_14 e = .missing ↔ gap check_167d3175d0d2_14 e :=
  gap_iff check_167d3175d0d2_14 e
example : tests check_167d3175d0d2_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
