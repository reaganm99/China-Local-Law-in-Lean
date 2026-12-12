import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第六十八条（节选）　县（区）住房和城乡建设主管部门应当根据本地区情况，合理确定、公布每平方米建筑面积交存首期住宅专项维修资金的数额，
根据实际情况办理
-/
def check_e39cb1f0f207_68 : Rule := ⟨"县（区）住房和城乡建设主管部门", .circumstance, "根据本地区情况", "合理确定、公布每平方米建筑面积交存首期住宅专项维修资金的数额"⟩
theorem rule_e39cb1f0f207_68 (e : Evidence) :
    review check_e39cb1f0f207_68 e = .missing ↔ gap check_e39cb1f0f207_68 e :=
  gap_iff check_e39cb1f0f207_68 e
example : tests check_e39cb1f0f207_68 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第三十三条（节选）　市、县（区）人民政府及其相关部门应当按照以农促旅、以旅兴农、以文塑旅、以旅彰文的要求，加强政策支持引导，
依明示要求办理
-/
def check_56798317ad8d_33 : Rule := ⟨"市、县（区）人民政府及其相关部门", .instruction, "按照以农促旅、以旅兴农、以文塑旅、以旅彰文的要求", "加强政策支持引导"⟩
theorem rule_56798317ad8d_33 (e : Evidence) :
    review check_56798317ad8d_33 e = .missing ↔ gap check_56798317ad8d_33 e :=
  gap_iff check_56798317ad8d_33 e
example : tests check_56798317ad8d_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
