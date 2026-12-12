import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会等群团组织应当结合各自工作对象的特点，组织开展移风易俗主题实践、教育培训、志愿服务、爱心公益等活动，
结合特定情况办理
-/
def check_52b903b3ab1c_7 : Rule := ⟨"工会、共产主义青年团、妇女联合会等群团组织", .consider, "结合各自工作对象的特点", "组织开展移风易俗主题实践、教育培训、志愿服务、爱心公益等活动"⟩
theorem rule_52b903b3ab1c_7 (e : Evidence) :
    review check_52b903b3ab1c_7 e = .missing ↔ gap check_52b903b3ab1c_7 e :=
  gap_iff check_52b903b3ab1c_7 e
example : tests check_52b903b3ab1c_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
