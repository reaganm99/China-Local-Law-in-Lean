import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第五十三条（节选）　由相关部门依法实施信用惩戒
原句承办机关与指定办理环节
-/
def check_3caa8f7fb4e6_53 : Rule :=
  ⟨"", false, .department, "相关部门", .operation, "依法实施信用惩戒"⟩
theorem rule_3caa8f7fb4e6_53 (e : Evidence) :
    review check_3caa8f7fb4e6_53 e = .matched ↔ confirmed check_3caa8f7fb4e6_53 e :=
  matched_iff check_3caa8f7fb4e6_53 e
example : tests check_3caa8f7fb4e6_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第十四条（节选）　由驻地各该级人民代表大会常务委员会决定
原句承办机关与指定办理环节
-/
def check_d618a471594d_14 : Rule :=
  ⟨"", false, .standing, "驻地各该级人民代表大会常务委员会", .decision, "决定"⟩
theorem rule_d618a471594d_14 (e : Evidence) :
    review check_d618a471594d_14 e = .matched ↔ confirmed check_d618a471594d_14 e :=
  matched_iff check_d618a471594d_14 e
example : tests check_d618a471594d_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第二十九条（节选）　由乡级人民政府或者县级人民政府负责调查并依法处理
原句承办机关与指定办理环节
-/
def check_94fa0fd9c1e6_29 : Rule :=
  ⟨"", false, .government, "乡级人民政府或者县级人民政府", .supervision, "负责调查并依法处理"⟩
theorem rule_94fa0fd9c1e6_29 (e : Evidence) :
    review check_94fa0fd9c1e6_29 e = .matched ↔ confirmed check_94fa0fd9c1e6_29 e :=
  matched_iff check_94fa0fd9c1e6_29 e
example : tests check_94fa0fd9c1e6_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第四十六条（节选）　由县级以上人民政府市场监督管理部门责令限期改正
原句承办机关与指定办理环节
-/
def check_a1748d8fa2ae_46 : Rule :=
  ⟨"", false, .department, "县级以上人民政府市场监督管理部门", .order, "责令限期改正"⟩
theorem rule_a1748d8fa2ae_46 (e : Evidence) :
    review check_a1748d8fa2ae_46 e = .matched ↔ confirmed check_a1748d8fa2ae_46 e :=
  matched_iff check_a1748d8fa2ae_46 e
example : tests check_a1748d8fa2ae_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第二十三条（节选）　由自治区气象主管机构认定
原句承办机关与指定办理环节
-/
def check_9444dac13ef7_23 : Rule :=
  ⟨"", false, .agency, "自治区气象主管机构", .decision, "认定"⟩
theorem rule_9444dac13ef7_23 (e : Evidence) :
    review check_9444dac13ef7_23 e = .matched ↔ confirmed check_9444dac13ef7_23 e :=
  matched_iff check_9444dac13ef7_23 e
example : tests check_9444dac13ef7_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
