import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第五条（节选）　自治州人民代表大会会议由自治州人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_e565cc57b887_5 : Rule :=
  ⟨"自治州人民代表大会会议", false, .standing, "自治州人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_e565cc57b887_5 (e : Evidence) :
    review check_e565cc57b887_5 e = .matched ↔ confirmed check_e565cc57b887_5 e :=
  matched_iff check_e565cc57b887_5 e
example : tests check_e565cc57b887_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第三十九条（节选）　每次会议选举的具体办法，由主席团提出草案，
明示承办与办理环节
-/
def check_e565cc57b887_39 : Rule :=
  ⟨"每次会议选举的具体办法，", false, .presidium, "主席团", .drafting, "提出草案"⟩
theorem rule_e565cc57b887_39 (e : Evidence) :
    review check_e565cc57b887_39 e = .matched ↔ confirmed check_e565cc57b887_39 e :=
  matched_iff check_e565cc57b887_39 e
example : tests check_e565cc57b887_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第四十一条（节选）　选举或者表决结果由会议主持人当场宣布。
明示承办与办理环节
-/
def check_e565cc57b887_41 : Rule :=
  ⟨"选举或者表决结果", false, .meeting, "会议", .operation, "主持人当场宣布"⟩
theorem rule_e565cc57b887_41 (e : Evidence) :
    review check_e565cc57b887_41 e = .matched ↔ confirmed check_e565cc57b887_41 e :=
  matched_iff check_e565cc57b887_41 e
example : tests check_e565cc57b887_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
