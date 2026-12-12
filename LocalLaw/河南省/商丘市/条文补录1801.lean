import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第十七条（节选）　因公共利益需要征收中小学校、幼儿园土地的，应当按照中小学校、幼儿园布局专项规划要求，确定新校选址、建设规模、建设主体、建设周期、建设资金、搬迁时间等，
依明示要求办理
-/
def check_66a9bb86ca12_17 : Rule := ⟨"因公共利益需要征收中小学校、幼儿园土地的，", .instruction, "按照中小学校、幼儿园布局专项规划要求", "确定新校选址、建设规模、建设主体、建设周期、建设资金、搬迁时间等"⟩
theorem rule_66a9bb86ca12_17 (e : Evidence) :
    review check_66a9bb86ca12_17 e = .missing ↔ gap check_66a9bb86ca12_17 e :=
  gap_iff check_66a9bb86ca12_17 e
example : tests check_66a9bb86ca12_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第十六条（节选）　各级政府河长应当按照河长制职责，组织相关部门开展责任区域的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作。
依明示要求办理
-/
def check_da10778a139f_16 : Rule := ⟨"各级政府河长", .instruction, "按照河长制职责", "组织相关部门开展责任区域的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作"⟩
theorem rule_da10778a139f_16 (e : Evidence) :
    review check_da10778a139f_16 e = .missing ↔ gap check_da10778a139f_16 e :=
  gap_iff check_da10778a139f_16 e
example : tests check_da10778a139f_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第十条（节选）　市、县（市）、区人民政府应当结合本地气象灾害种类和特点，明确气象灾害隐患排查内容和标准，
结合特定情况办理
-/
def check_ee5e55183f5b_10 : Rule := ⟨"市、县（市）、区人民政府", .consider, "结合本地气象灾害种类和特点", "明确气象灾害隐患排查内容和标准"⟩
theorem rule_ee5e55183f5b_10 (e : Evidence) :
    review check_ee5e55183f5b_10 e = .missing ↔ gap check_ee5e55183f5b_10 e :=
  gap_iff check_ee5e55183f5b_10 e
example : tests check_ee5e55183f5b_10 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
