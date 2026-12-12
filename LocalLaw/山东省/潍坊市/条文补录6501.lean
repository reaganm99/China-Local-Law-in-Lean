import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第四十条（节选）　地方性法规案经常务委员会两次或者三次会议审议后，仍有重大问题需要进一步研究的，由主任会议决定，
明示承办与办理环节
-/
def check_644c50a64345_40 : Rule :=
  ⟨"地方性法规案经常务委员会两次或者三次会议审议后，仍有重大问题需要进一步研究的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_644c50a64345_40 (e : Evidence) :
    review check_644c50a64345_40 e = .matched ↔ confirmed check_644c50a64345_40 e :=
  matched_iff check_644c50a64345_40 e
example : tests check_644c50a64345_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第十四条（节选）　保护对象因不可抗力导致严重损毁、灭失，或者保护层级、保护类型发生变化，需要调整、撤销的，由保护对象主管部门及时提出保护名录调整方案，
明示承办与办理环节
-/
def check_25ca18dd5896_14 : Rule :=
  ⟨"保护对象因不可抗力导致严重损毁、灭失，或者保护层级、保护类型发生变化，需要调整、撤销的，", false, .department, "保护对象主管部门", .drafting, "及时提出保护名录调整方案"⟩
theorem rule_25ca18dd5896_14 (e : Evidence) :
    review check_25ca18dd5896_14 e = .matched ↔ confirmed check_25ca18dd5896_14 e :=
  matched_iff check_25ca18dd5896_14 e
example : tests check_25ca18dd5896_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第七十四条（节选）　对违反本条例的行为，相应的行政处罚已经按照综合执法的有关规定集中行使的，由集中行使行政处罚权的部门依法实施处罚。
明示承办与办理环节
-/
def check_979647aa11db_74 : Rule :=
  ⟨"对违反本条例的行为，相应的行政处罚已经按照综合执法的有关规定集中行使的，", false, .department, "集中行使行政处罚权的部门", .operation, "依法实施处罚"⟩
theorem rule_979647aa11db_74 (e : Evidence) :
    review check_979647aa11db_74 e = .matched ↔ confirmed check_979647aa11db_74 e :=
  matched_iff check_979647aa11db_74 e
example : tests check_979647aa11db_74 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
