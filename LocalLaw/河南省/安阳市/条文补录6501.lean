import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第八条（节选）　市、县（市）人民政府教育行政部门应当会同发展改革、自然资源和规划、住房城乡建设等部门，共同组织编制中小学校、幼儿园布局专项规划，在提请本级人民代表大会常务委员会审议后，由本级人民政府批准公布实施。
明示承办与办理环节
-/
def check_1854fdbb75aa_8 : Rule :=
  ⟨"市、县（市）人民政府教育行政部门应当会同发展改革、自然资源和规划、住房城乡建设等部门，共同组织编制中小学校、幼儿园布局专项规划，在提请本级人民代表大会常务委员会审议后，", false, .government, "本级人民政府", .approval, "批准公布实施"⟩
theorem rule_1854fdbb75aa_8 (e : Evidence) :
    review check_1854fdbb75aa_8 e = .matched ↔ confirmed check_1854fdbb75aa_8 e :=
  matched_iff check_1854fdbb75aa_8 e
example : tests check_1854fdbb75aa_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第三十六条（节选）　违反本条例第二十九条第一款规定，在竣工验收合格后三个月内，未按照协议移交配套建设的中小学校、幼儿园项目和相关资料，并协助办理不动产登记的，由住房城乡建设部门作出限期移交决定；
明示承办与办理环节
-/
def check_1854fdbb75aa_36 : Rule :=
  ⟨"违反本条例第二十九条第一款规定，在竣工验收合格后三个月内，未按照协议移交配套建设的中小学校、幼儿园项目和相关资料，并协助办理不动产登记的，", false, .department, "住房城乡建设部门", .decision, "作出限期移交决定"⟩
theorem rule_1854fdbb75aa_36 (e : Evidence) :
    review check_1854fdbb75aa_36 e = .matched ↔ confirmed check_1854fdbb75aa_36 e :=
  matched_iff check_1854fdbb75aa_36 e
example : tests check_1854fdbb75aa_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
