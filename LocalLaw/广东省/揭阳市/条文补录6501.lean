import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第五十条（节选）　市人民代表大会法制委员会根据常务委员会组成人员、有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见以及各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，由主任会议提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_7c8889f3aa24_50 : Rule :=
  ⟨"市人民代表大会法制委员会根据常务委员会组成人员、有关专门委员会的审议意见或者常务委员会有关工作机构的初步审查意见以及各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议表决"⟩
theorem rule_7c8889f3aa24_50 (e : Evidence) :
    review check_7c8889f3aa24_50 e = .matched ↔ confirmed check_7c8889f3aa24_50 e :=
  matched_iff check_7c8889f3aa24_50 e
example : tests check_7c8889f3aa24_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_7c8889f3aa24_68 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_7c8889f3aa24_68 (e : Evidence) :
    review check_7c8889f3aa24_68 e = .matched ↔ confirmed check_7c8889f3aa24_68 e :=
  matched_iff check_7c8889f3aa24_68 e
example : tests check_7c8889f3aa24_68 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第三十五条（节选）　招牌、标识设施设置人未履行对招牌、标识设施的安全监管和维护义务，影响市容的，由市容主管部门责令限期改正；
明示承办与办理环节
-/
def check_08d869833df1_35 : Rule :=
  ⟨"招牌、标识设施设置人未履行对招牌、标识设施的安全监管和维护义务，影响市容的，", false, .department, "市容主管部门", .order, "责令限期改正"⟩
theorem rule_08d869833df1_35 (e : Evidence) :
    review check_08d869833df1_35 e = .matched ↔ confirmed check_08d869833df1_35 e :=
  matched_iff check_08d869833df1_35 e
example : tests check_08d869833df1_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
