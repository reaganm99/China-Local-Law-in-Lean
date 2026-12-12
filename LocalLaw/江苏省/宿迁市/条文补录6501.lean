import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第三十二条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，
明示承办与办理环节
-/
def check_293e5007a7be_32 : Rule :=
  ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_293e5007a7be_32 (e : Evidence) :
    review check_293e5007a7be_32 e = .matched ↔ confirmed check_293e5007a7be_32 e :=
  matched_iff check_293e5007a7be_32 e
example : tests check_293e5007a7be_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
