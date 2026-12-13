import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第十七条（节选）　由自治区渔业行政主管部门提出方案
原句承办机关与指定办理环节
-/
def check_671a464ead47_17 : Rule :=
  ⟨"", false, .department, "自治区渔业行政主管部门", .drafting, "提出方案"⟩
theorem rule_671a464ead47_17 (e : Evidence) :
    review check_671a464ead47_17 e = .matched ↔ confirmed check_671a464ead47_17 e :=
  matched_iff check_671a464ead47_17 e
example : tests check_671a464ead47_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第六十条（节选）　由自治区交通运输综合行政执法机构责令改正
原句承办机关与指定办理环节
-/
def check_da3c012ad40b_60 : Rule :=
  ⟨"", false, .agency, "自治区交通运输综合行政执法机构", .order, "责令改正"⟩
theorem rule_da3c012ad40b_60 (e : Evidence) :
    review check_da3c012ad40b_60 e = .matched ↔ confirmed check_da3c012ad40b_60 e :=
  matched_iff check_da3c012ad40b_60 e
example : tests check_da3c012ad40b_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
