import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第三十七条（节选）　经常务委员会会议审议的法规案，暂不付表决两年内没有再次列入常务委员会会议议程的，或者因各方面对制定该法规的必要性、可行性等重大问题存在较大分歧意见搁置审议满两年的，由法制委员会提出建议，
明示承办与办理环节
-/
def check_00137d7bc0d4_37 : Rule :=
  ⟨"经常务委员会会议审议的法规案，暂不付表决两年内没有再次列入常务委员会会议议程的，或者因各方面对制定该法规的必要性、可行性等重大问题存在较大分歧意见搁置审议满两年的，", false, .committee, "法制委员会", .drafting, "提出建议"⟩
theorem rule_00137d7bc0d4_37 (e : Evidence) :
    review check_00137d7bc0d4_37 e = .matched ↔ confirmed check_00137d7bc0d4_37 e :=
  matched_iff check_00137d7bc0d4_37 e
example : tests check_00137d7bc0d4_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第三十九条（节选）　市人民代表大会及其常务委员会通过的法规，由常务委员会报请陕西省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_00137d7bc0d4_39 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的法规，", false, .standing, "常务委员会", .submission, "报请陕西省人民代表大会常务委员会批准"⟩
theorem rule_00137d7bc0d4_39 (e : Evidence) :
    review check_00137d7bc0d4_39 e = .matched ↔ confirmed check_00137d7bc0d4_39 e :=
  matched_iff check_00137d7bc0d4_39 e
example : tests check_00137d7bc0d4_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第四十三条（节选）　法规的规定需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用地方性法规规定的，由市人民代表大会常务委员会解释，
明示承办与办理环节
-/
def check_00137d7bc0d4_43 : Rule :=
  ⟨"法规的规定需要进一步明确具体含义或者法规制定后出现新的情况，需要明确适用地方性法规规定的，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_00137d7bc0d4_43 (e : Evidence) :
    review check_00137d7bc0d4_43 e = .matched ↔ confirmed check_00137d7bc0d4_43 e :=
  matched_iff check_00137d7bc0d4_43 e
example : tests check_00137d7bc0d4_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
