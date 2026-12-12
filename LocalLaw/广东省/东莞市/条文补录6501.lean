import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第四十八条（节选）　法制委员会根据常务委员会组成人员的审议意见进行修改，提出审议结果报告和法规草案表决稿或者决定草案，由主任会议决定提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_77da23ff9927_48 : Rule :=
  ⟨"法制委员会根据常务委员会组成人员的审议意见进行修改，提出审议结果报告和法规草案表决稿或者决定草案，", false, .meeting, "主任会议", .decision, "决定提请常务委员会全体会议表决"⟩
theorem rule_77da23ff9927_48 (e : Evidence) :
    review check_77da23ff9927_48 e = .matched ↔ confirmed check_77da23ff9927_48 e :=
  matched_iff check_77da23ff9927_48 e
example : tests check_77da23ff9927_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第四十九条（节选）　法制委员会根据常务委员会组成人员、有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，由主任会议提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_77da23ff9927_49 : Rule :=
  ⟨"法制委员会根据常务委员会组成人员、有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议表决"⟩
theorem rule_77da23ff9927_49 (e : Evidence) :
    review check_77da23ff9927_49 e = .matched ↔ confirmed check_77da23ff9927_49 e :=
  matched_iff check_77da23ff9927_49 e
example : tests check_77da23ff9927_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_77da23ff9927_65 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_77da23ff9927_65 (e : Evidence) :
    review check_77da23ff9927_65 e = .matched ↔ confirmed check_77da23ff9927_65 e :=
  matched_iff check_77da23ff9927_65 e
example : tests check_77da23ff9927_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第十一条（节选）　约定不成的，由市人民政府指定管辖。
明示承办与办理环节
-/
def check_ddb2befdfc25_11 : Rule :=
  ⟨"约定不成的，", false, .government, "市人民政府", .decision, "指定管辖"⟩
theorem rule_ddb2befdfc25_11 (e : Evidence) :
    review check_ddb2befdfc25_11 e = .matched ↔ confirmed check_ddb2befdfc25_11 e :=
  matched_iff check_ddb2befdfc25_11 e
example : tests check_ddb2befdfc25_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第十三条（节选）　城市管理综合执法应当实行行政执法公示制度、行政执法全过程记录制度、重大执法决定法制审核制度，具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_ddb2befdfc25_13 : Rule :=
  ⟨"城市管理综合执法应当实行行政执法公示制度、行政执法全过程记录制度、重大执法决定法制审核制度，具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_ddb2befdfc25_13 (e : Evidence) :
    review check_ddb2befdfc25_13 e = .matched ↔ confirmed check_ddb2befdfc25_13 e :=
  matched_iff check_ddb2befdfc25_13 e
example : tests check_ddb2befdfc25_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
