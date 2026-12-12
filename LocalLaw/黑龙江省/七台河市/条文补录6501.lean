import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第六十二条（节选）　地方性法规案经两次常务委员会会议审议后仍有重大问题需要进一步研究的，由主任会议决定，
明示承办与办理环节
-/
def check_d623301e6458_62 : Rule :=
  ⟨"地方性法规案经两次常务委员会会议审议后仍有重大问题需要进一步研究的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_d623301e6458_62 (e : Evidence) :
    review check_d623301e6458_62 e = .matched ↔ confirmed check_d623301e6458_62 e :=
  matched_iff check_d623301e6458_62 e
example : tests check_d623301e6458_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第三十一条（节选）　违反本条例第十七条规定，逾期未完成建设项目附属绿化工程建设的，由城市绿化行政主管部门责令限期完成，
明示承办与办理环节
-/
def check_3394170469fc_31 : Rule :=
  ⟨"违反本条例第十七条规定，逾期未完成建设项目附属绿化工程建设的，", false, .department, "城市绿化行政主管部门", .order, "责令限期完成"⟩
theorem rule_3394170469fc_31 (e : Evidence) :
    review check_3394170469fc_31 e = .matched ↔ confirmed check_3394170469fc_31 e :=
  matched_iff check_3394170469fc_31 e
example : tests check_3394170469fc_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第二十一条（节选）　具体办法由价格主管部门另行制定，
明示承办与办理环节
-/
def check_db33760e3529_21 : Rule :=
  ⟨"具体办法", false, .department, "价格主管部门", .drafting, "另行制定"⟩
theorem rule_db33760e3529_21 (e : Evidence) :
    review check_db33760e3529_21 e = .matched ↔ confirmed check_db33760e3529_21 e :=
  matched_iff check_db33760e3529_21 e
example : tests check_db33760e3529_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第三十七条（节选）　本条例的实施细则由市人民政府制定。
明示承办与办理环节
-/
def check_e0e6eb9a73f8_37 : Rule :=
  ⟨"本条例的实施细则", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_e0e6eb9a73f8_37 (e : Evidence) :
    review check_e0e6eb9a73f8_37 e = .matched ↔ confirmed check_e0e6eb9a73f8_37 e :=
  matched_iff check_e0e6eb9a73f8_37 e
example : tests check_e0e6eb9a73f8_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
