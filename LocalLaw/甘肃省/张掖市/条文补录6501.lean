import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第三十七条（节选）　代征绿地，是指由城市规划行政部门确定范围，
明示承办与办理环节
-/
def check_5a6c76bd6ca1_37 : Rule :=
  ⟨"代征绿地，是指", false, .department, "城市规划行政部门", .decision, "确定范围"⟩
theorem rule_5a6c76bd6ca1_37 (e : Evidence) :
    review check_5a6c76bd6ca1_37 e = .matched ↔ confirmed check_5a6c76bd6ca1_37 e :=
  matched_iff check_5a6c76bd6ca1_37 e
example : tests check_5a6c76bd6ca1_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第二十条（节选）　违法停放的，由城市管理综合执法部门责令经营单位限期改正。
明示承办与办理环节
-/
def check_36941edfa4e5_20 : Rule :=
  ⟨"违法停放的，", false, .department, "城市管理综合执法部门", .order, "责令经营单位限期改正"⟩
theorem rule_36941edfa4e5_20 (e : Evidence) :
    review check_36941edfa4e5_20 e = .matched ↔ confirmed check_36941edfa4e5_20 e :=
  matched_iff check_36941edfa4e5_20 e
example : tests check_36941edfa4e5_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会制定的法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，由常务委员会负责解释。
明示承办与办理环节
-/
def check_0c81645cd16c_48 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，", false, .standing, "常务委员会", .response, "负责解释"⟩
theorem rule_0c81645cd16c_48 (e : Evidence) :
    review check_0c81645cd16c_48 e = .matched ↔ confirmed check_0c81645cd16c_48 e :=
  matched_iff check_0c81645cd16c_48 e
example : tests check_0c81645cd16c_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第五十九条（节选）　其中，未获得市人民代表大会通过的法规案，应当由主席团提请市人民代表大会审议决定。
明示承办与办理环节
-/
def check_0c81645cd16c_59 : Rule :=
  ⟨"其中，未获得市人民代表大会通过的法规案，应当", false, .presidium, "主席团", .submission, "提请市人民代表大会审议决定"⟩
theorem rule_0c81645cd16c_59 (e : Evidence) :
    review check_0c81645cd16c_59 e = .matched ↔ confirmed check_0c81645cd16c_59 e :=
  matched_iff check_0c81645cd16c_59 e
example : tests check_0c81645cd16c_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
