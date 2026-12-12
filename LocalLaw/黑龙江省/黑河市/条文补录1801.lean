import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当根据城市总体规划，制定环境卫生专项规划，
依明示要求办理
-/
def check_0667f4dd3dec_36 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据城市总体规划", "制定环境卫生专项规划"⟩
theorem rule_0667f4dd3dec_36 (e : Evidence) :
    review check_0667f4dd3dec_36 e = .missing ↔ gap check_0667f4dd3dec_36 e :=
  gap_iff check_0667f4dd3dec_36 e
example : tests check_0667f4dd3dec_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
