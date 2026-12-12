import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第三十四条（节选）　实行一次审议的法规案，在常务委员会全体会议上听取提案人的说明和有关专门委员会的审议意见，分组会议审议后，由法制委员会提出审议结果的报告和法规草案表决稿。
明示承办与办理环节
-/
def check_97292c2c5e99_34 : Rule :=
  ⟨"实行一次审议的法规案，在常务委员会全体会议上听取提案人的说明和有关专门委员会的审议意见，分组会议审议后，", false, .committee, "法制委员会", .drafting, "提出审议结果的报告和法规草案表决稿"⟩
theorem rule_97292c2c5e99_34 (e : Evidence) :
    review check_97292c2c5e99_34 e = .matched ↔ confirmed check_97292c2c5e99_34 e :=
  matched_iff check_97292c2c5e99_34 e
example : tests check_97292c2c5e99_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
