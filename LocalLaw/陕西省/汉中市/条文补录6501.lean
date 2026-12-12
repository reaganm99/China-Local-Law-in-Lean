import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第十一条（节选）　农村供水工程的设计、施工，应当由具备相应资质的单位承担。
明示承办与办理环节
-/
def check_30ee02ec2b22_11 : Rule :=
  ⟨"农村供水工程的设计、施工，应当", false, .unit, "具备相应资质的单位", .operation, "承担"⟩
theorem rule_30ee02ec2b22_11 (e : Evidence) :
    review check_30ee02ec2b22_11 e = .matched ↔ confirmed check_30ee02ec2b22_11 e :=
  matched_iff check_30ee02ec2b22_11 e
example : tests check_30ee02ec2b22_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第四十一条（节选）　法规的规定需要进一步明确具体含义的或者法规制定后出现新的情况需要明确适用法规规定的，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_38e1a8e9af7a_41 : Rule :=
  ⟨"法规的规定需要进一步明确具体含义的或者法规制定后出现新的情况需要明确适用法规规定的，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_38e1a8e9af7a_41 (e : Evidence) :
    review check_38e1a8e9af7a_41 e = .matched ↔ confirmed check_38e1a8e9af7a_41 e :=
  matched_iff check_38e1a8e9af7a_41 e
example : tests check_38e1a8e9af7a_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第十二条（节选）　限期退出过渡期内实行登记备案管理，具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_9a52990f049d_12 : Rule :=
  ⟨"限期退出过渡期内实行登记备案管理，具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_9a52990f049d_12 (e : Evidence) :
    review check_9a52990f049d_12 e = .matched ↔ confirmed check_9a52990f049d_12 e :=
  matched_iff check_9a52990f049d_12 e
example : tests check_9a52990f049d_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
