import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第三十六条（节选）　由本级人民代表大会予以公告
原句承办机关与指定办理环节
-/
def check_337714c0de42_36 : Rule :=
  ⟨"", false, .assembly, "本级人民代表大会", .publication, "予以公告"⟩
theorem rule_337714c0de42_36 (e : Evidence) :
    review check_337714c0de42_36 e = .matched ↔ confirmed check_337714c0de42_36 e :=
  matched_iff check_337714c0de42_36 e
example : tests check_337714c0de42_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第十五条（节选）　由省人民政府发布
原句承办机关与指定办理环节
-/
def check_788e56ce49a4_15 : Rule :=
  ⟨"", false, .government, "省人民政府", .publication, "发布"⟩
theorem rule_788e56ce49a4_15 (e : Evidence) :
    review check_788e56ce49a4_15 e = .matched ↔ confirmed check_788e56ce49a4_15 e :=
  matched_iff check_788e56ce49a4_15 e
example : tests check_788e56ce49a4_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第七十一条（节选）　由其主管部门责令改正
原句承办机关与指定办理环节
-/
def check_788e56ce49a4_71 : Rule :=
  ⟨"", false, .department, "其主管部门", .order, "责令改正"⟩
theorem rule_788e56ce49a4_71 (e : Evidence) :
    review check_788e56ce49a4_71 e = .matched ↔ confirmed check_788e56ce49a4_71 e :=
  matched_iff check_788e56ce49a4_71 e
example : tests check_788e56ce49a4_71 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第五十二条（节选）　由县级以上人民政府林业主管部门责令限期改正
原句承办机关与指定办理环节
-/
def check_49e360636412_52 : Rule :=
  ⟨"", false, .department, "县级以上人民政府林业主管部门", .order, "责令限期改正"⟩
theorem rule_49e360636412_52 (e : Evidence) :
    review check_49e360636412_52 e = .matched ↔ confirmed check_49e360636412_52 e :=
  matched_iff check_49e360636412_52 e
example : tests check_49e360636412_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第七条（节选）　由建设单位提出场址选择方案
原句承办机关与指定办理环节
-/
def check_91b31d7a41ce_7 : Rule :=
  ⟨"", false, .unit, "建设单位", .drafting, "提出场址选择方案"⟩
theorem rule_91b31d7a41ce_7 (e : Evidence) :
    review check_91b31d7a41ce_7 e = .matched ↔ confirmed check_91b31d7a41ce_7 e :=
  matched_iff check_91b31d7a41ce_7 e
example : tests check_91b31d7a41ce_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第十四条（节选）　由省人民政府制定
原句承办机关与指定办理环节
-/
def check_cd30c5ab4628_14 : Rule :=
  ⟨"", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_cd30c5ab4628_14 (e : Evidence) :
    review check_cd30c5ab4628_14 e = .matched ↔ confirmed check_cd30c5ab4628_14 e :=
  matched_iff check_cd30c5ab4628_14 e
example : tests check_cd30c5ab4628_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第十一条（节选）　由省人民政府批准授予
原句承办机关与指定办理环节
-/
def check_3fee857051a3_11 : Rule :=
  ⟨"", false, .government, "省人民政府", .approval, "批准授予"⟩
theorem rule_3fee857051a3_11 (e : Evidence) :
    review check_3fee857051a3_11 e = .matched ↔ confirmed check_3fee857051a3_11 e :=
  matched_iff check_3fee857051a3_11 e
example : tests check_3fee857051a3_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
