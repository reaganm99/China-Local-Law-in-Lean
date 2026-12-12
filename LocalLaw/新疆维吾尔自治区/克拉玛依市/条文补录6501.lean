import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第六条（节选）　市人民代表大会会议由常务委员会召集。
明示承办与办理环节
-/
def check_7867c84ff0fc_6 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "常务委员会", .operation, "召集"⟩
theorem rule_7867c84ff0fc_6 (e : Evidence) :
    review check_7867c84ff0fc_6 e = .matched ↔ confirmed check_7867c84ff0fc_6 e :=
  matched_iff check_7867c84ff0fc_6 e
example : tests check_7867c84ff0fc_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第四十五条（节选）　罢免案提请全体会议表决前，被提出罢免的人员有权在主席团会议和大会全体会议上提出申辩意见，或者书面提出申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_7867c84ff0fc_45 : Rule :=
  ⟨"罢免案提请全体会议表决前，被提出罢免的人员有权在主席团会议和大会全体会议上提出申辩意见，或者书面提出申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_7867c84ff0fc_45 (e : Evidence) :
    review check_7867c84ff0fc_45 e = .matched ↔ confirmed check_7867c84ff0fc_45 e :=
  matched_iff check_7867c84ff0fc_45 e
example : tests check_7867c84ff0fc_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第六十条（节选）　具体表决方式由主席团决定。
明示承办与办理环节
-/
def check_7867c84ff0fc_60 : Rule :=
  ⟨"具体表决方式", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_7867c84ff0fc_60 (e : Evidence) :
    review check_7867c84ff0fc_60 e = .matched ↔ confirmed check_7867c84ff0fc_60 e :=
  matched_iff check_7867c84ff0fc_60 e
example : tests check_7867c84ff0fc_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第三十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规需要进一步明确具体含义，或者法规实施后出现新的情况需要明确适用法规依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_cfaec50ad22c_34 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规需要进一步明确具体含义，或者法规实施后出现新的情况需要明确适用法规依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_cfaec50ad22c_34 (e : Evidence) :
    review check_cfaec50ad22c_34 e = .matched ↔ confirmed check_cfaec50ad22c_34 e :=
  matched_iff check_cfaec50ad22c_34 e
example : tests check_cfaec50ad22c_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
