import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第三十五条（节选）　法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关的工作机构的审查意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，由主任会议提请常务委员会会议表决。
明示承办与办理环节
-/
def check_7ec086671e9d_35 : Rule :=
  ⟨"法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关的工作机构的审查意见和各方面提出的意见进行修改，提出审议结果报告和决定草案表决稿，", false, .meeting, "主任会议", .submission, "提请常务委员会会议表决"⟩
theorem rule_7ec086671e9d_35 (e : Evidence) :
    review check_7ec086671e9d_35 e = .matched ↔ confirmed check_7ec086671e9d_35 e :=
  matched_iff check_7ec086671e9d_35 e
example : tests check_7ec086671e9d_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由常务委员会解释。
明示承办与办理环节
-/
def check_7ec086671e9d_46 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_7ec086671e9d_46 (e : Evidence) :
    review check_7ec086671e9d_46 e = .matched ↔ confirmed check_7ec086671e9d_46 e :=
  matched_iff check_7ec086671e9d_46 e
example : tests check_7ec086671e9d_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第三十三条（节选）　违反本条例规定的其他行为，由有关主管部门依法处理。
明示承办与办理环节
-/
def check_ac2da1bd71ad_33 : Rule :=
  ⟨"违反本条例规定的其他行为，", false, .department, "有关主管部门", .response, "依法处理"⟩
theorem rule_ac2da1bd71ad_33 (e : Evidence) :
    review check_ac2da1bd71ad_33 e = .matched ↔ confirmed check_ac2da1bd71ad_33 e :=
  matched_iff check_ac2da1bd71ad_33 e
example : tests check_ac2da1bd71ad_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
