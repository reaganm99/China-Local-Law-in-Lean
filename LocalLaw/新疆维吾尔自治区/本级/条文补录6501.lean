import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第十七条（节选）　法律规定应当由自治区人民代表大会制定地方性法规的事项，
明示承办与办理环节
-/
def check_a43a4efdddf9_17 : Rule :=
  ⟨"法律规定应当", false, .assembly, "自治区人民代表大会", .drafting, "制定地方性法规的事项"⟩
theorem rule_a43a4efdddf9_17 (e : Evidence) :
    review check_a43a4efdddf9_17 e = .matched ↔ confirmed check_a43a4efdddf9_17 e :=
  matched_iff check_a43a4efdddf9_17 e
example : tests check_a43a4efdddf9_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第五条（节选）　自治区人民代表大会会议由自治区人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_f8fbae7d799a_5 : Rule :=
  ⟨"自治区人民代表大会会议", false, .standing, "自治区人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_f8fbae7d799a_5 (e : Evidence) :
    review check_f8fbae7d799a_5 e = .matched ↔ confirmed check_f8fbae7d799a_5 e :=
  matched_iff check_f8fbae7d799a_5 e
example : tests check_f8fbae7d799a_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第三十九条（节选）　每次会议选举的具体办法，由主席团提出草案，
明示承办与办理环节
-/
def check_f8fbae7d799a_39 : Rule :=
  ⟨"每次会议选举的具体办法，", false, .presidium, "主席团", .drafting, "提出草案"⟩
theorem rule_f8fbae7d799a_39 (e : Evidence) :
    review check_f8fbae7d799a_39 e = .matched ↔ confirmed check_f8fbae7d799a_39 e :=
  matched_iff check_f8fbae7d799a_39 e
example : tests check_f8fbae7d799a_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
