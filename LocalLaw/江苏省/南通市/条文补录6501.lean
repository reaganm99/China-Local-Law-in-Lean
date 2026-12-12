import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第十四条（节选）　列入大会会议议程的代表议案在审议中有重大问题需要进一步研究的，经大会主席团提出，由大会全体会议决定，
明示承办与办理环节
-/
def check_c2046ba81427_14 : Rule :=
  ⟨"列入大会会议议程的代表议案在审议中有重大问题需要进一步研究的，经大会主席团提出，", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_c2046ba81427_14 (e : Evidence) :
    review check_c2046ba81427_14 e = .matched ↔ confirmed check_c2046ba81427_14 e :=
  matched_iff check_c2046ba81427_14 e
example : tests check_c2046ba81427_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第二十二条（节选）　承办单位在办理代表议案过程中推诿拖延、敷衍塞责或者不如实报告办理情况的，由常务委员会责令其限期改正。
明示承办与办理环节
-/
def check_c2046ba81427_22 : Rule :=
  ⟨"承办单位在办理代表议案过程中推诿拖延、敷衍塞责或者不如实报告办理情况的，", false, .standing, "常务委员会", .order, "责令其限期改正"⟩
theorem rule_c2046ba81427_22 (e : Evidence) :
    review check_c2046ba81427_22 e = .matched ↔ confirmed check_c2046ba81427_22 e :=
  matched_iff check_c2046ba81427_22 e
example : tests check_c2046ba81427_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第二十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，
明示承办与办理环节
-/
def check_87603b381bc0_28 : Rule :=
  ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_87603b381bc0_28 (e : Evidence) :
    review check_87603b381bc0_28 e = .matched ↔ confirmed check_87603b381bc0_28 e :=
  matched_iff check_87603b381bc0_28 e
example : tests check_87603b381bc0_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第五十一条（节选）　地方性法规由市人民代表大会常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_87603b381bc0_51 : Rule :=
  ⟨"地方性法规", false, .standing, "市人民代表大会常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_87603b381bc0_51 (e : Evidence) :
    review check_87603b381bc0_51 e = .matched ↔ confirmed check_87603b381bc0_51 e :=
  matched_iff check_87603b381bc0_51 e
example : tests check_87603b381bc0_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
