import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第五条（节选）　保护区的具体范围由昌宁县人民政府划定并公布，
明示承办与办理环节
-/
def check_d7ca7bd1ef78_5 : Rule :=
  ⟨"保护区的具体范围", false, .government, "昌宁县人民政府", .decision, "划定并公布"⟩
theorem rule_d7ca7bd1ef78_5 (e : Evidence) :
    review check_d7ca7bd1ef78_5 e = .matched ↔ confirmed check_d7ca7bd1ef78_5 e :=
  matched_iff check_d7ca7bd1ef78_5 e
example : tests check_d7ca7bd1ef78_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第二十五条（节选）　违反本条例规定，属于昌宁县城市管理综合执法机构权限范围内的，由昌宁县城市管理综合执法机构实施行政处罚；
明示承办与办理环节
-/
def check_d7ca7bd1ef78_25 : Rule :=
  ⟨"违反本条例规定，属于昌宁县城市管理综合执法机构权限范围内的，", false, .agency, "昌宁县城市管理综合执法机构", .operation, "实施行政处罚"⟩
theorem rule_d7ca7bd1ef78_25 (e : Evidence) :
    review check_d7ca7bd1ef78_25 e = .matched ↔ confirmed check_d7ca7bd1ef78_25 e :=
  matched_iff check_d7ca7bd1ef78_25 e
example : tests check_d7ca7bd1ef78_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
