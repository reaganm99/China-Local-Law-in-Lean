import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第四十六条（节选）　自治州人民代表大会及其常务委员会制定的地方性法规、自治条例和单行条例，需要进一步明确具体含义或者实施后出现新的情况需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_f8464127ec6a_46 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会制定的地方性法规、自治条例和单行条例，需要进一步明确具体含义或者实施后出现新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_f8464127ec6a_46 (e : Evidence) :
    review check_f8464127ec6a_46 e = .matched ↔ confirmed check_f8464127ec6a_46 e :=
  matched_iff check_f8464127ec6a_46 e
example : tests check_f8464127ec6a_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第三十七条（节选）　每次会议选举的具体办法，由主席团提出草案，
明示承办与办理环节
-/
def check_073362df1073_37 : Rule :=
  ⟨"每次会议选举的具体办法，", false, .presidium, "主席团", .drafting, "提出草案"⟩
theorem rule_073362df1073_37 (e : Evidence) :
    review check_073362df1073_37 e = .matched ↔ confirmed check_073362df1073_37 e :=
  matched_iff check_073362df1073_37 e
example : tests check_073362df1073_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第四十六条（节选）　自治州人民代表大会常务委员会组成人员、专门委员会组成人员，辞去自治州人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_073362df1073_46 : Rule :=
  ⟨"自治州人民代表大会常务委员会组成人员、专门委员会组成人员，辞去自治州人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_073362df1073_46 (e : Evidence) :
    review check_073362df1073_46 e = .matched ↔ confirmed check_073362df1073_46 e :=
  matched_iff check_073362df1073_46 e
example : tests check_073362df1073_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
