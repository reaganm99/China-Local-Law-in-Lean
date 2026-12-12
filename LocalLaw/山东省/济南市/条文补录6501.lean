import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文节选
第十一条（节选）　市人大常委会主任会议提出的议案或者报告，由市人大常委会会议审议。
明示承办与办理环节
-/
def check_a7862a613140_11 : Rule :=
  ⟨"市人大常委会主任会议提出的议案或者报告，", false, .meeting, "市人大常委会会议", .approval, "审议"⟩
theorem rule_a7862a613140_11 (e : Evidence) :
    review check_a7862a613140_11 e = .matched ↔ confirmed check_a7862a613140_11 e :=
  matched_iff check_a7862a613140_11 e
example : tests check_a7862a613140_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第十六条（节选）　纳入保护名录、预先保护名录的保护对象的保护层级和类型发生变化，或者严重损毁、灭失，确已失去保护意义，需要调整、撤销的，由相关保护主管部门及时提出保护名录调整方案。
明示承办与办理环节
-/
def check_bf198918c95b_16 : Rule :=
  ⟨"纳入保护名录、预先保护名录的保护对象的保护层级和类型发生变化，或者严重损毁、灭失，确已失去保护意义，需要调整、撤销的，", false, .department, "相关保护主管部门", .drafting, "及时提出保护名录调整方案"⟩
theorem rule_bf198918c95b_16 (e : Evidence) :
    review check_bf198918c95b_16 e = .matched ↔ confirmed check_bf198918c95b_16 e :=
  matched_iff check_bf198918c95b_16 e
example : tests check_bf198918c95b_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第五十五条（节选）　市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_c6e29f0666d5_55 : Rule :=
  ⟨"市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_c6e29f0666d5_55 (e : Evidence) :
    review check_c6e29f0666d5_55 e = .matched ↔ confirmed check_c6e29f0666d5_55 e :=
  matched_iff check_c6e29f0666d5_55 e
example : tests check_c6e29f0666d5_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第八条（节选）　中小学校原有校舍的改建、扩建或者部分拆除，由教育行政部门提出意见，
明示承办与办理环节
-/
def check_321077a1d650_8 : Rule :=
  ⟨"中小学校原有校舍的改建、扩建或者部分拆除，", false, .department, "教育行政部门", .drafting, "提出意见"⟩
theorem rule_321077a1d650_8 (e : Evidence) :
    review check_321077a1d650_8 e = .matched ↔ confirmed check_321077a1d650_8 e :=
  matched_iff check_321077a1d650_8 e
example : tests check_321077a1d650_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第十九条（节选）　违反本办法第九条规定，开发建设单位未按照规划标准配套建设或者虽按规划标准配套建设，但未与住宅区开发或者旧城区改造工程同时设计、同时施工、优先交付使用中小学校的，由规划管理部门责令其限期完成学校配套建设或者缴纳相应费用，
明示承办与办理环节
-/
def check_321077a1d650_19 : Rule :=
  ⟨"违反本办法第九条规定，开发建设单位未按照规划标准配套建设或者虽按规划标准配套建设，但未与住宅区开发或者旧城区改造工程同时设计、同时施工、优先交付使用中小学校的，", false, .department, "规划管理部门", .order, "责令其限期完成学校配套建设或者缴纳相应费用"⟩
theorem rule_321077a1d650_19 (e : Evidence) :
    review check_321077a1d650_19 e = .matched ↔ confirmed check_321077a1d650_19 e :=
  matched_iff check_321077a1d650_19 e
example : tests check_321077a1d650_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第四十六条（节选）　违反本条例规定，不执行核定的票价标准的，由价格主管部门依法处理。
明示承办与办理环节
-/
def check_480ef3e46de0_46 : Rule :=
  ⟨"违反本条例规定，不执行核定的票价标准的，", false, .department, "价格主管部门", .response, "依法处理"⟩
theorem rule_480ef3e46de0_46 (e : Evidence) :
    review check_480ef3e46de0_46 e = .matched ↔ confirmed check_480ef3e46de0_46 e :=
  matched_iff check_480ef3e46de0_46 e
example : tests check_480ef3e46de0_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第四十七条（节选）　违反本条例规定，不使用统一印制的票证的，由税务部门依法处理。
明示承办与办理环节
-/
def check_480ef3e46de0_47 : Rule :=
  ⟨"违反本条例规定，不使用统一印制的票证的，", false, .department, "税务部门", .response, "依法处理"⟩
theorem rule_480ef3e46de0_47 (e : Evidence) :
    review check_480ef3e46de0_47 e = .matched ↔ confirmed check_480ef3e46de0_47 e :=
  matched_iff check_480ef3e46de0_47 e
example : tests check_480ef3e46de0_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第十条（节选）　新建、扩建、改建城市道路应当依据城市集中供热规划同时设计和敷设供热管网，其建设资金由市人民政府负责筹集。
明示承办与办理环节
-/
def check_85792f03d51e_10 : Rule :=
  ⟨"新建、扩建、改建城市道路应当依据城市集中供热规划同时设计和敷设供热管网，其建设资金", false, .government, "市人民政府", .operation, "负责筹集"⟩
theorem rule_85792f03d51e_10 (e : Evidence) :
    review check_85792f03d51e_10 e = .matched ↔ confirmed check_85792f03d51e_10 e :=
  matched_iff check_85792f03d51e_10 e
example : tests check_85792f03d51e_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第十二条（节选）　确需修改的，由原编制机关提出修改方案，
明示承办与办理环节
-/
def check_f1add642c296_12 : Rule :=
  ⟨"确需修改的，", false, .body, "原编制机关", .drafting, "提出修改方案"⟩
theorem rule_f1add642c296_12 (e : Evidence) :
    review check_f1add642c296_12 e = .matched ↔ confirmed check_f1add642c296_12 e :=
  matched_iff check_f1add642c296_12 e
example : tests check_f1add642c296_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第三十八条（节选）　因特殊情况确需挖掘的，由市政设施主管部门报请同级人民政府批准。
明示承办与办理环节
-/
def check_1d68ba7b3e30_38 : Rule :=
  ⟨"因特殊情况确需挖掘的，", false, .department, "市政设施主管部门", .submission, "报请同级人民政府批准"⟩
theorem rule_1d68ba7b3e30_38 (e : Evidence) :
    review check_1d68ba7b3e30_38 e = .matched ↔ confirmed check_1d68ba7b3e30_38 e :=
  matched_iff check_1d68ba7b3e30_38 e
example : tests check_1d68ba7b3e30_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第七十四条（节选）　对应当给予行政处罚的，由城市管理行政执法部门实施。
明示承办与办理环节
-/
def check_1d68ba7b3e30_74 : Rule :=
  ⟨"对应当给予行政处罚的，", false, .department, "城市管理行政执法部门", .operation, "实施"⟩
theorem rule_1d68ba7b3e30_74 (e : Evidence) :
    review check_1d68ba7b3e30_74 e = .matched ↔ confirmed check_1d68ba7b3e30_74 e :=
  matched_iff check_1d68ba7b3e30_74 e
example : tests check_1d68ba7b3e30_74 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第八十五条（节选）　房屋登记机构及其工作人员违反本条例规定办理房屋登记，给他人造成损害的，由房屋登记机构承担相应的法律责任。
明示承办与办理环节
-/
def check_94a182d77e32_85 : Rule :=
  ⟨"房屋登记机构及其工作人员违反本条例规定办理房屋登记，给他人造成损害的，", false, .agency, "房屋登记机构", .operation, "承担相应的法律责任"⟩
theorem rule_94a182d77e32_85 (e : Evidence) :
    review check_94a182d77e32_85 e = .matched ↔ confirmed check_94a182d77e32_85 e :=
  matched_iff check_94a182d77e32_85 e
example : tests check_94a182d77e32_85 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第十三条（节选）　无使用人的，由所在地县级文物行政管理部门负责组织修缮、保养。
明示承办与办理环节
-/
def check_6c4074b13540_13 : Rule :=
  ⟨"无使用人的，", false, .department, "所在地县级文物行政管理部门", .operation, "负责组织修缮、保养"⟩
theorem rule_6c4074b13540_13 (e : Evidence) :
    review check_6c4074b13540_13 e = .matched ↔ confirmed check_6c4074b13540_13 e :=
  matched_iff check_6c4074b13540_13 e
example : tests check_6c4074b13540_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第二十四条（节选）　违反本办法第十四条第二款规定的，由水行政主管部门责令其限期改正，
明示承办与办理环节
-/
def check_6dd2040e348e_24 : Rule :=
  ⟨"违反本办法第十四条第二款规定的，", false, .department, "水行政主管部门", .order, "责令其限期改正"⟩
theorem rule_6dd2040e348e_24 (e : Evidence) :
    review check_6dd2040e348e_24 e = .matched ↔ confirmed check_6dd2040e348e_24 e :=
  matched_iff check_6dd2040e348e_24 e
example : tests check_6dd2040e348e_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第四十条（节选）　违反本条例规定的行为，由综合行政执法部门实施处罚。
明示承办与办理环节
-/
def check_6699a2a37f4b_40 : Rule :=
  ⟨"违反本条例规定的行为，", false, .department, "综合行政执法部门", .operation, "实施处罚"⟩
theorem rule_6699a2a37f4b_40 (e : Evidence) :
    review check_6699a2a37f4b_40 e = .matched ↔ confirmed check_6699a2a37f4b_40 e :=
  matched_iff check_6699a2a37f4b_40 e
example : tests check_6699a2a37f4b_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第八十六条（节选）　本条例规定的行政处罚，由综合行政执法部门实施。
明示承办与办理环节
-/
def check_6a0924ef5b6d_86 : Rule :=
  ⟨"本条例规定的行政处罚，", false, .department, "综合行政执法部门", .operation, "实施"⟩
theorem rule_6a0924ef5b6d_86 (e : Evidence) :
    review check_6a0924ef5b6d_86 e = .matched ↔ confirmed check_6a0924ef5b6d_86 e :=
  matched_iff check_6a0924ef5b6d_86 e
example : tests check_6a0924ef5b6d_86 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第五十三条（节选）　在矛盾纠纷化解过程中当事人扰乱工作秩序，侮辱工作人员和对方当事人的，由有权机关依法处理。
明示承办与办理环节
-/
def check_dab875d950e5_53 : Rule :=
  ⟨"在矛盾纠纷化解过程中当事人扰乱工作秩序，侮辱工作人员和对方当事人的，", false, .body, "有权机关", .response, "依法处理"⟩
theorem rule_dab875d950e5_53 (e : Evidence) :
    review check_dab875d950e5_53 e = .matched ↔ confirmed check_dab875d950e5_53 e :=
  matched_iff check_dab875d950e5_53 e
example : tests check_dab875d950e5_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第三十四条（节选）　再生水利用应当给予财政补贴或者减免污水处理费，具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_284707f7a9b2_34 : Rule :=
  ⟨"再生水利用应当给予财政补贴或者减免污水处理费，具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_284707f7a9b2_34 (e : Evidence) :
    review check_284707f7a9b2_34 e = .matched ↔ confirmed check_284707f7a9b2_34 e :=
  matched_iff check_284707f7a9b2_34 e
example : tests check_284707f7a9b2_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第二十一条（节选）　本办法由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_3e43724c290b_21 : Rule :=
  ⟨"本办法", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_3e43724c290b_21 (e : Evidence) :
    review check_3e43724c290b_21 e = .matched ↔ confirmed check_3e43724c290b_21 e :=
  matched_iff check_3e43724c290b_21 e
example : tests check_3e43724c290b_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
