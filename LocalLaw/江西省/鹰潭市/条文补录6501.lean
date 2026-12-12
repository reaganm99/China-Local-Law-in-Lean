import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第四十四条（节选）　法制委员会根据常务委员会的审议意见进行统一审议后，提出审议结果报告和法规草案表决稿，再由主任会议提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_ac889c8e4b5b_44 : Rule :=
  ⟨"法制委员会根据常务委员会的审议意见进行统一审议后，提出审议结果报告和法规草案表决稿，再", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议表决"⟩
theorem rule_ac889c8e4b5b_44 (e : Evidence) :
    review check_ac889c8e4b5b_44 e = .matched ↔ confirmed check_ac889c8e4b5b_44 e :=
  matched_iff check_ac889c8e4b5b_44 e
example : tests check_ac889c8e4b5b_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
