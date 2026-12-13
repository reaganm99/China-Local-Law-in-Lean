import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第二十三条（节选）　由省人民政府制定
原句承办机关与指定办理环节
-/
def check_7cfaf9c5b680_23 : Rule :=
  ⟨"", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_7cfaf9c5b680_23 (e : Evidence) :
    review check_7cfaf9c5b680_23 e = .matched ↔ confirmed check_7cfaf9c5b680_23 e :=
  matched_iff check_7cfaf9c5b680_23 e
example : tests check_7cfaf9c5b680_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第二十四条（节选）　由街道办事处或者不设区的市、市辖区的人民政府负责调查并依法处理
原句承办机关与指定办理环节
-/
def check_d2dd28b37cc8_24 : Rule :=
  ⟨"", false, .government, "街道办事处或者不设区的市、市辖区的人民政府", .supervision, "负责调查并依法处理"⟩
theorem rule_d2dd28b37cc8_24 (e : Evidence) :
    review check_d2dd28b37cc8_24 e = .matched ↔ confirmed check_d2dd28b37cc8_24 e :=
  matched_iff check_d2dd28b37cc8_24 e
example : tests check_d2dd28b37cc8_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第三十五条（节选）　由乡级或者县级人民政府负责调查并依法处理
原句承办机关与指定办理环节
-/
def check_d0c5150030bb_35 : Rule :=
  ⟨"", false, .government, "乡级或者县级人民政府", .supervision, "负责调查并依法处理"⟩
theorem rule_d0c5150030bb_35 (e : Evidence) :
    review check_d0c5150030bb_35 e = .matched ↔ confirmed check_d0c5150030bb_35 e :=
  matched_iff check_d0c5150030bb_35 e
example : tests check_d0c5150030bb_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第四十四条（节选）　由县级以上水行政主管部门责令停止违法行为
原句承办机关与指定办理环节
-/
def check_2b68b592b27e_44 : Rule :=
  ⟨"", false, .department, "县级以上水行政主管部门", .order, "责令停止违法行为"⟩
theorem rule_2b68b592b27e_44 (e : Evidence) :
    review check_2b68b592b27e_44 e = .matched ↔ confirmed check_2b68b592b27e_44 e :=
  matched_iff check_2b68b592b27e_44 e
example : tests check_2b68b592b27e_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第十二条（节选）　由上一级人民政府确定联防区域
原句承办机关与指定办理环节
-/
def check_af5eaa2da33e_12 : Rule :=
  ⟨"", false, .government, "上一级人民政府", .decision, "确定联防区域"⟩
theorem rule_af5eaa2da33e_12 (e : Evidence) :
    review check_af5eaa2da33e_12 e = .matched ↔ confirmed check_af5eaa2da33e_12 e :=
  matched_iff check_af5eaa2da33e_12 e
example : tests check_af5eaa2da33e_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第三十三条（节选）　由省人民政府卫生健康部门制定
原句承办机关与指定办理环节
-/
def check_0b11df94ac09_33 : Rule :=
  ⟨"", false, .department, "省人民政府卫生健康部门", .drafting, "制定"⟩
theorem rule_0b11df94ac09_33 (e : Evidence) :
    review check_0b11df94ac09_33 e = .matched ↔ confirmed check_0b11df94ac09_33 e :=
  matched_iff check_0b11df94ac09_33 e
example : tests check_0b11df94ac09_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
