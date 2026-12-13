import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第五十九条（节选）　由本级人民代表大会常务委员会予以公告
原句承办机关与指定办理环节
-/
def check_2b47bed82cb9_59 : Rule :=
  ⟨"", false, .standing, "本级人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_2b47bed82cb9_59 (e : Evidence) :
    review check_2b47bed82cb9_59 e = .matched ↔ confirmed check_2b47bed82cb9_59 e :=
  matched_iff check_2b47bed82cb9_59 e
example : tests check_2b47bed82cb9_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第十九条（节选）　由相关责任单位负责收集、清理
原句承办机关与指定办理环节
-/
def check_971ca9ff90e5_19 : Rule :=
  ⟨"", false, .unit, "相关责任单位", .operation, "负责收集、清理"⟩
theorem rule_971ca9ff90e5_19 (e : Evidence) :
    review check_971ca9ff90e5_19 e = .matched ↔ confirmed check_971ca9ff90e5_19 e :=
  matched_iff check_971ca9ff90e5_19 e
example : tests check_971ca9ff90e5_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第四十条（节选）　由原登记机关收回
原句承办机关与指定办理环节
-/
def check_971ca9ff90e5_40 : Rule :=
  ⟨"", false, .body, "原登记机关", .response, "收回"⟩
theorem rule_971ca9ff90e5_40 (e : Evidence) :
    review check_971ca9ff90e5_40 e = .matched ↔ confirmed check_971ca9ff90e5_40 e :=
  matched_iff check_971ca9ff90e5_40 e
example : tests check_971ca9ff90e5_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第四十四条（节选）　由受质询机关答复
原句承办机关与指定办理环节
-/
def check_ccd1be703674_44 : Rule :=
  ⟨"", false, .body, "受质询机关", .response, "答复"⟩
theorem rule_ccd1be703674_44 (e : Evidence) :
    review check_ccd1be703674_44 e = .matched ↔ confirmed check_ccd1be703674_44 e :=
  matched_iff check_ccd1be703674_44 e
example : tests check_ccd1be703674_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第三十八条（节选）　由大会全体会议作出相应的决议
原句承办机关与指定办理环节
-/
def check_9e9f764b8b56_38 : Rule :=
  ⟨"", false, .meeting, "大会全体会议", .decision, "作出相应的决议"⟩
theorem rule_9e9f764b8b56_38 (e : Evidence) :
    review check_9e9f764b8b56_38 e = .matched ↔ confirmed check_9e9f764b8b56_38 e :=
  matched_iff check_9e9f764b8b56_38 e
example : tests check_9e9f764b8b56_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第二十三条（节选）　由县级人民政府批准授予
原句承办机关与指定办理环节
-/
def check_4596a561c399_23 : Rule :=
  ⟨"", false, .government, "县级人民政府", .approval, "批准授予"⟩
theorem rule_4596a561c399_23 (e : Evidence) :
    review check_4596a561c399_23 e = .matched ↔ confirmed check_4596a561c399_23 e :=
  matched_iff check_4596a561c399_23 e
example : tests check_4596a561c399_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第九条（节选）　由省人民政府决定
原句承办机关与指定办理环节
-/
def check_e3255757ff90_9 : Rule :=
  ⟨"", false, .government, "省人民政府", .decision, "决定"⟩
theorem rule_e3255757ff90_9 (e : Evidence) :
    review check_e3255757ff90_9 e = .matched ↔ confirmed check_e3255757ff90_9 e :=
  matched_iff check_e3255757ff90_9 e
example : tests check_e3255757ff90_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第十九条（节选）　由所在地县级以上地方人民政府负责组织有关部门处理
原句承办机关与指定办理环节
-/
def check_a693e8884dc3_19 : Rule :=
  ⟨"", false, .government, "所在地县级以上地方人民政府", .operation, "负责组织有关部门处理"⟩
theorem rule_a693e8884dc3_19 (e : Evidence) :
    review check_a693e8884dc3_19 e = .matched ↔ confirmed check_a693e8884dc3_19 e :=
  matched_iff check_a693e8884dc3_19 e
example : tests check_a693e8884dc3_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
