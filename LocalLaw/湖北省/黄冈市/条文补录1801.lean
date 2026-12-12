import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第十五条（节选）　市、县（市）人民政府应当根据经济社会发展需要，同步加强自行车、步行等城市慢行系统规划和建设，
根据实际情况办理
-/
def check_828faf43a59b_15 : Rule := ⟨"市、县（市）人民政府", .circumstance, "根据经济社会发展需要", "同步加强自行车、步行等城市慢行系统规划和建设"⟩
theorem rule_828faf43a59b_15 (e : Evidence) :
    review check_828faf43a59b_15 e = .missing ↔ gap check_828faf43a59b_15 e :=
  gap_iff check_828faf43a59b_15 e
example : tests check_828faf43a59b_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第十六条（节选）　畜禽养殖者应当根据养殖规模和污染防治要求，设置卫生防护距离，
依明示要求办理
-/
def check_6d3924ce6023_16 : Rule := ⟨"畜禽养殖者", .instruction, "根据养殖规模和污染防治要求", "设置卫生防护距离"⟩
theorem rule_6d3924ce6023_16 (e : Evidence) :
    review check_6d3924ce6023_16 e = .missing ↔ gap check_6d3924ce6023_16 e :=
  gap_iff check_6d3924ce6023_16 e
example : tests check_6d3924ce6023_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
