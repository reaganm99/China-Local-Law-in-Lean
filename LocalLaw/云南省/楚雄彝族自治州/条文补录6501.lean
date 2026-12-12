import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第四十二条（节选）　经一次常务委员会会议审议即交付表决的地方性法规案，全体会议听取提案人的说明，有关委员会作审议意见的报告并提交地方性法规草案建议修改稿，经分组会议审议后，由法制委员会提出审议结果报告和地方性法规草案表决稿，
明示承办与办理环节
-/
def check_8758a9f61eb9_42 : Rule :=
  ⟨"经一次常务委员会会议审议即交付表决的地方性法规案，全体会议听取提案人的说明，有关委员会作审议意见的报告并提交地方性法规草案建议修改稿，经分组会议审议后，", false, .committee, "法制委员会", .drafting, "提出审议结果报告和地方性法规草案表决稿"⟩
theorem rule_8758a9f61eb9_42 (e : Evidence) :
    review check_8758a9f61eb9_42 e = .matched ↔ confirmed check_8758a9f61eb9_42 e :=
  matched_iff check_8758a9f61eb9_42 e
example : tests check_8758a9f61eb9_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
