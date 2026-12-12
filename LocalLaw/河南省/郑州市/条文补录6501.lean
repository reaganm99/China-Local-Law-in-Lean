import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第二十八条（节选）　违反本条例的行为造成公路、公路用地及公路设施损坏的单位和个人，由公路路政管理机构责令其归还原物、恢复原状或者赔偿损失。
明示承办与办理环节
-/
def check_af0f8ff53a8a_28 : Rule :=
  ⟨"违反本条例的行为造成公路、公路用地及公路设施损坏的单位和个人，", false, .agency, "公路路政管理机构", .order, "责令其归还原物、恢复原状或者赔偿损失"⟩
theorem rule_af0f8ff53a8a_28 (e : Evidence) :
    review check_af0f8ff53a8a_28 e = .matched ↔ confirmed check_af0f8ff53a8a_28 e :=
  matched_iff check_af0f8ff53a8a_28 e
example : tests check_af0f8ff53a8a_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会通过的地方性法规、地方性法规解释，由常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_c00845561029_54 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规、地方性法规解释，", false, .standing, "常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_c00845561029_54 (e : Evidence) :
    review check_c00845561029_54 e = .matched ↔ confirmed check_c00845561029_54 e :=
  matched_iff check_c00845561029_54 e
example : tests check_c00845561029_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第七条（节选）　直管公房由房产管理部门的经营单位负责经营管理。
明示承办与办理环节
-/
def check_412aa4014a8c_7 : Rule :=
  ⟨"直管公房", false, .unit, "房产管理部门的经营单位", .operation, "负责经营管理"⟩
theorem rule_412aa4014a8c_7 (e : Evidence) :
    review check_412aa4014a8c_7 e = .matched ↔ confirmed check_412aa4014a8c_7 e :=
  matched_iff check_412aa4014a8c_7 e
example : tests check_412aa4014a8c_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第二十八条（节选）　违反本条例第二十二条规定，由城市管理行政执法部门责令改正，
明示承办与办理环节
-/
def check_09c82f26625d_28 : Rule :=
  ⟨"违反本条例第二十二条规定，", false, .department, "城市管理行政执法部门", .order, "责令改正"⟩
theorem rule_09c82f26625d_28 (e : Evidence) :
    review check_09c82f26625d_28 e = .matched ↔ confirmed check_09c82f26625d_28 e :=
  matched_iff check_09c82f26625d_28 e
example : tests check_09c82f26625d_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第十五条（节选）　城市园林绿化工程的设计、监理，应当由具有相应资质的单位承担。
明示承办与办理环节
-/
def check_69f5f8104f3f_15 : Rule :=
  ⟨"城市园林绿化工程的设计、监理，应当", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_69f5f8104f3f_15 (e : Evidence) :
    review check_69f5f8104f3f_15 e = .matched ↔ confirmed check_69f5f8104f3f_15 e :=
  matched_iff check_69f5f8104f3f_15 e
example : tests check_69f5f8104f3f_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第四十九条（节选）　本条例规定的行政处罚由市客运出租汽车管理机构实施。
明示承办与办理环节
-/
def check_ab3eb89e0c19_49 : Rule :=
  ⟨"本条例规定的行政处罚", false, .agency, "市客运出租汽车管理机构", .operation, "实施"⟩
theorem rule_ab3eb89e0c19_49 (e : Evidence) :
    review check_ab3eb89e0c19_49 e = .matched ↔ confirmed check_ab3eb89e0c19_49 e :=
  matched_iff check_ab3eb89e0c19_49 e
example : tests check_ab3eb89e0c19_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第二十九条（节选）　排水用户的排水管道应当实行雨污分流，现有未实行雨污分流的排水管道，由市市政行政主管部门责令限期改造。
明示承办与办理环节
-/
def check_dacd27a390c5_29 : Rule :=
  ⟨"排水用户的排水管道应当实行雨污分流，现有未实行雨污分流的排水管道，", false, .department, "市市政行政主管部门", .order, "责令限期改造"⟩
theorem rule_dacd27a390c5_29 (e : Evidence) :
    review check_dacd27a390c5_29 e = .matched ↔ confirmed check_dacd27a390c5_29 e :=
  matched_iff check_dacd27a390c5_29 e
example : tests check_dacd27a390c5_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第十六条（节选）　政府投资项目年度计划编制完毕，经市人民政府审核同意后，由市人民政府提请市人民代表大会常务委员会审查批准。
明示承办与办理环节
-/
def check_e6eb2030c465_16 : Rule :=
  ⟨"政府投资项目年度计划编制完毕，经市人民政府审核同意后，", false, .government, "市人民政府", .submission, "提请市人民代表大会常务委员会审查批准"⟩
theorem rule_e6eb2030c465_16 (e : Evidence) :
    review check_e6eb2030c465_16 e = .matched ↔ confirmed check_e6eb2030c465_16 e :=
  matched_iff check_e6eb2030c465_16 e
example : tests check_e6eb2030c465_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第三十条（节选）　对应当火葬的遗体进行土葬的，由民政部门责令限期火葬；
明示承办与办理环节
-/
def check_4793a41b5594_30 : Rule :=
  ⟨"对应当火葬的遗体进行土葬的，", false, .department, "民政部门", .order, "责令限期火葬"⟩
theorem rule_4793a41b5594_30 (e : Evidence) :
    review check_4793a41b5594_30 e = .matched ↔ confirmed check_4793a41b5594_30 e :=
  matched_iff check_4793a41b5594_30 e
example : tests check_4793a41b5594_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第五十七条（节选）　本条例具体应用问题由市人民政府土地管理部门负责解释。
明示承办与办理环节
-/
def check_3a24525bf72e_57 : Rule :=
  ⟨"本条例具体应用问题", false, .department, "市人民政府土地管理部门", .response, "负责解释"⟩
theorem rule_3a24525bf72e_57 (e : Evidence) :
    review check_3a24525bf72e_57 e = .matched ↔ confirmed check_3a24525bf72e_57 e :=
  matched_iff check_3a24525bf72e_57 e
example : tests check_3a24525bf72e_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第二十六条（节选）　有偿使用的科技三项费用，由财政部门监督科技行政部门负责回收。
明示承办与办理环节
-/
def check_f1bcee1d83e9_26 : Rule :=
  ⟨"有偿使用的科技三项费用，", false, .department, "财政部门", .supervision, "监督科技行政部门负责回收"⟩
theorem rule_f1bcee1d83e9_26 (e : Evidence) :
    review check_f1bcee1d83e9_26 e = .matched ↔ confirmed check_f1bcee1d83e9_26 e :=
  matched_iff check_f1bcee1d83e9_26 e
example : tests check_f1bcee1d83e9_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
