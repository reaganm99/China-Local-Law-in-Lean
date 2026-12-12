import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第五条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会制定。
明示承办与办理环节
-/
def check_97552dd6ac9a_5 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .drafting, "制定"⟩
theorem rule_97552dd6ac9a_5 (e : Evidence) :
    review check_97552dd6ac9a_5 e = .matched ↔ confirmed check_97552dd6ac9a_5 e :=
  matched_iff check_97552dd6ac9a_5 e
example : tests check_97552dd6ac9a_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第三十一条（节选）　地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议决定，
明示承办与办理环节
-/
def check_97552dd6ac9a_31 : Rule :=
  ⟨"地方性法规案经三次市人民代表大会常务委员会会议审议后，仍有重大问题需要进一步研究的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_97552dd6ac9a_31 (e : Evidence) :
    review check_97552dd6ac9a_31 e = .matched ↔ confirmed check_97552dd6ac9a_31 e :=
  matched_iff check_97552dd6ac9a_31 e
example : tests check_97552dd6ac9a_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
