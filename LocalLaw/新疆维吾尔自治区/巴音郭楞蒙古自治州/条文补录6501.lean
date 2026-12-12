import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第五十五条（节选）　自治州人民代表大会通过的自治条例、单行条例和地方性法规，常务委员会通过的地方性法规均由常务委员会解释。
明示承办与办理环节
-/
def check_995ca5643240_55 : Rule :=
  ⟨"自治州人民代表大会通过的自治条例、单行条例和地方性法规，常务委员会通过的地方性法规均", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_995ca5643240_55 (e : Evidence) :
    review check_995ca5643240_55 e = .matched ↔ confirmed check_995ca5643240_55 e :=
  matched_iff check_995ca5643240_55 e
example : tests check_995ca5643240_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第五条（节选）　自治州人民代表大会会议由自治州人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_ff1f610a09ca_5 : Rule :=
  ⟨"自治州人民代表大会会议", false, .standing, "自治州人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_ff1f610a09ca_5 (e : Evidence) :
    review check_ff1f610a09ca_5 e = .matched ↔ confirmed check_ff1f610a09ca_5 e :=
  matched_iff check_ff1f610a09ca_5 e
example : tests check_ff1f610a09ca_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第三十九条（节选）　每次会议选举的具体办法，由主席团提出草案，
明示承办与办理环节
-/
def check_ff1f610a09ca_39 : Rule :=
  ⟨"每次会议选举的具体办法，", false, .presidium, "主席团", .drafting, "提出草案"⟩
theorem rule_ff1f610a09ca_39 (e : Evidence) :
    review check_ff1f610a09ca_39 e = .matched ↔ confirmed check_ff1f610a09ca_39 e :=
  matched_iff check_ff1f610a09ca_39 e
example : tests check_ff1f610a09ca_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
