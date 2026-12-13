import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第四条（节选）　县级以上人民政府应当结合本地实际，制定种业发展扶持措施，
结合特定情况办理
-/
def check_4d2536d2ddb1_4 : Rule := ⟨"县级以上人民政府", .consider, "结合本地实际", "制定种业发展扶持措施"⟩
theorem rule_4d2536d2ddb1_4 (e : Evidence) :
    review check_4d2536d2ddb1_4 e = .missing ↔ gap check_4d2536d2ddb1_4 e :=
  gap_iff check_4d2536d2ddb1_4 e
example : tests check_4d2536d2ddb1_4 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第四十三条（节选）　社区矫正机构应当根据未成年社区矫正对象的年龄、心理特点、发育需要、成长经历、犯罪原因、家庭监护教育条件等情况，采取针对性的矫正措施。
根据实际情况办理
-/
def check_6ebf0ceac28a_43 : Rule := ⟨"社区矫正机构", .circumstance, "根据未成年社区矫正对象的年龄、心理特点、发育需要、成长经历、犯罪原因、家庭监护教育条件等情况", "采取针对性的矫正措施"⟩
theorem rule_6ebf0ceac28a_43 (e : Evidence) :
    review check_6ebf0ceac28a_43 e = .missing ↔ gap check_6ebf0ceac28a_43 e :=
  gap_iff check_6ebf0ceac28a_43 e
example : tests check_6ebf0ceac28a_43 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
