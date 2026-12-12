import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第十八条（节选）　大会主席团决定列入大会议程的代表议案，议案领衔代表应当向代表大会全体会议作关于议案的说明，议案提交各代表团审议后，再由大会主席团决定，
明示承办与办理环节
-/
def check_14f0b318237e_18 : Rule :=
  ⟨"大会主席团决定列入大会议程的代表议案，议案领衔代表应当向代表大会全体会议作关于议案的说明，议案提交各代表团审议后，再", false, .presidium, "大会主席团", .decision, "决定"⟩
theorem rule_14f0b318237e_18 (e : Evidence) :
    review check_14f0b318237e_18 e = .matched ↔ confirmed check_14f0b318237e_18 e :=
  matched_iff check_14f0b318237e_18 e
example : tests check_14f0b318237e_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第三十四条（节选）　常务委员会工作机构应建立督办机制，了解审议意见落实和决议执行情况，必要时向主任会议提出建议，由主任会议决定，
明示承办与办理环节
-/
def check_75b84e53d7f9_34 : Rule :=
  ⟨"常务委员会工作机构应建立督办机制，了解审议意见落实和决议执行情况，必要时向主任会议提出建议，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_75b84e53d7f9_34 (e : Evidence) :
    review check_75b84e53d7f9_34 e = .matched ↔ confirmed check_75b84e53d7f9_34 e :=
  matched_iff check_75b84e53d7f9_34 e
example : tests check_75b84e53d7f9_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第五条（节选）　市人民代表大会会议由常务委员会召集。
明示承办与办理环节
-/
def check_6dfd6f3d15ff_5 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "常务委员会", .operation, "召集"⟩
theorem rule_6dfd6f3d15ff_5 (e : Evidence) :
    review check_6dfd6f3d15ff_5 e = .matched ↔ confirmed check_6dfd6f3d15ff_5 e :=
  matched_iff check_6dfd6f3d15ff_5 e
example : tests check_6dfd6f3d15ff_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第四十六条（节选）　表决方式由主席团决定。
明示承办与办理环节
-/
def check_6dfd6f3d15ff_46 : Rule :=
  ⟨"表决方式", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_6dfd6f3d15ff_46 (e : Evidence) :
    review check_6dfd6f3d15ff_46 e = .matched ↔ confirmed check_6dfd6f3d15ff_46 e :=
  matched_iff check_6dfd6f3d15ff_46 e
example : tests check_6dfd6f3d15ff_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第七十五条（节选）　大会全体会议进行表决，由主席团决定采用无记名投票方式、电子表决器表决方式或者举手表决方式表决。
明示承办与办理环节
-/
def check_6dfd6f3d15ff_75 : Rule :=
  ⟨"大会全体会议进行表决，", false, .presidium, "主席团", .decision, "决定采用无记名投票方式、电子表决器表决方式或者举手表决方式表决"⟩
theorem rule_6dfd6f3d15ff_75 (e : Evidence) :
    review check_6dfd6f3d15ff_75 e = .matched ↔ confirmed check_6dfd6f3d15ff_75 e :=
  matched_iff check_6dfd6f3d15ff_75 e
example : tests check_6dfd6f3d15ff_75 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第五十一条（节选）　违反本条例规定，非法从事养犬经营活动的，由市场监督管理部门依法处理。
明示承办与办理环节
-/
def check_764cad82d8c7_51 : Rule :=
  ⟨"违反本条例规定，非法从事养犬经营活动的，", false, .department, "市场监督管理部门", .response, "依法处理"⟩
theorem rule_764cad82d8c7_51 (e : Evidence) :
    review check_764cad82d8c7_51 e = .matched ↔ confirmed check_764cad82d8c7_51 e :=
  matched_iff check_764cad82d8c7_51 e
example : tests check_764cad82d8c7_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第四十三条（节选）　拟经一次常务委员会会议审议即交付表决的法规案，由法制委员会提请常务委员会主任会议决定。
明示承办与办理环节
-/
def check_c616770fb9e7_43 : Rule :=
  ⟨"拟经一次常务委员会会议审议即交付表决的法规案，", false, .committee, "法制委员会", .submission, "提请常务委员会主任会议决定"⟩
theorem rule_c616770fb9e7_43 (e : Evidence) :
    review check_c616770fb9e7_43 e = .matched ↔ confirmed check_c616770fb9e7_43 e :=
  matched_iff check_c616770fb9e7_43 e
example : tests check_c616770fb9e7_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
