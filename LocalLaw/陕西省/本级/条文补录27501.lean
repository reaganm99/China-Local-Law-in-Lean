import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第四十条（节选）　由有关专门委员会或者常务委员会工作委员会审议、审查
原句承办机关与指定办理环节
-/
def check_52d9ef2a5f71_40 : Rule :=
  ⟨"", false, .committee, "有关专门委员会或者常务委员会工作委员会", .approval, "审议、审查"⟩
theorem rule_52d9ef2a5f71_40 (e : Evidence) :
    review check_52d9ef2a5f71_40 e = .matched ↔ confirmed check_52d9ef2a5f71_40 e :=
  matched_iff check_52d9ef2a5f71_40 e
example : tests check_52d9ef2a5f71_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第四十五条（节选）　由本级人民代表大会常务委员会或者乡级人民代表大会主席团通知代表本人
原句承办机关与指定办理环节
-/
def check_b2b4f1052571_45 : Rule :=
  ⟨"", false, .presidium, "本级人民代表大会常务委员会或者乡级人民代表大会主席团", .publication, "通知代表本人"⟩
theorem rule_b2b4f1052571_45 (e : Evidence) :
    review check_b2b4f1052571_45 e = .matched ↔ confirmed check_b2b4f1052571_45 e :=
  matched_iff check_b2b4f1052571_45 e
example : tests check_b2b4f1052571_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第五十九条（节选）　由省人民政府制定
原句承办机关与指定办理环节
-/
def check_ea4629deffd2_59 : Rule :=
  ⟨"", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_ea4629deffd2_59 (e : Evidence) :
    review check_ea4629deffd2_59 e = .matched ↔ confirmed check_ea4629deffd2_59 e :=
  matched_iff check_ea4629deffd2_59 e
example : tests check_ea4629deffd2_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第四十三条（节选）　由乡镇或者县级人民政府负责调查并依法处理
原句承办机关与指定办理环节
-/
def check_9aa1d2537adf_43 : Rule :=
  ⟨"", false, .government, "乡镇或者县级人民政府", .supervision, "负责调查并依法处理"⟩
theorem rule_9aa1d2537adf_43 (e : Evidence) :
    review check_9aa1d2537adf_43 e = .matched ↔ confirmed check_9aa1d2537adf_43 e :=
  matched_iff check_9aa1d2537adf_43 e
example : tests check_9aa1d2537adf_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第十条（节选）　由省林业行政主管部门编制并组织实施
原句承办机关与指定办理环节
-/
def check_c71534bd0c83_10 : Rule :=
  ⟨"", false, .department, "省林业行政主管部门", .drafting, "编制并组织实施"⟩
theorem rule_c71534bd0c83_10 (e : Evidence) :
    review check_c71534bd0c83_10 e = .matched ↔ confirmed check_c71534bd0c83_10 e :=
  matched_iff check_c71534bd0c83_10 e
example : tests check_c71534bd0c83_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第三十条（节选）　由县级人民政府批准设立
原句承办机关与指定办理环节
-/
def check_c71534bd0c83_30 : Rule :=
  ⟨"", false, .government, "县级人民政府", .approval, "批准设立"⟩
theorem rule_c71534bd0c83_30 (e : Evidence) :
    review check_c71534bd0c83_30 e = .matched ↔ confirmed check_c71534bd0c83_30 e :=
  matched_iff check_c71534bd0c83_30 e
example : tests check_c71534bd0c83_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第十八条（节选）　由省人民政府批准
原句承办机关与指定办理环节
-/
def check_b8971c3d0208_18 : Rule :=
  ⟨"", false, .government, "省人民政府", .approval, "批准"⟩
theorem rule_b8971c3d0208_18 (e : Evidence) :
    review check_b8971c3d0208_18 e = .matched ↔ confirmed check_b8971c3d0208_18 e :=
  matched_iff check_b8971c3d0208_18 e
example : tests check_b8971c3d0208_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
