import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《沈阳市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805c5a0476d
原文节选
第二十一条（节选）　其他社会公共文化体育设施应当由政府相关部门协调定时免费或者优惠向学生开放。
明示承办与办理环节
-/
def check_2f77d31f0e78_21 : Rule :=
  ⟨"其他社会公共文化体育设施应当", false, .department, "政府相关部门", .response, "协调定时免费或者优惠向学生开放"⟩
theorem rule_2f77d31f0e78_21 (e : Evidence) :
    review check_2f77d31f0e78_21 e = .matched ↔ confirmed check_2f77d31f0e78_21 e :=
  matched_iff check_2f77d31f0e78_21 e
example : tests check_2f77d31f0e78_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第十一条（节选）　规定本行政区域特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_cbc36c1f145c_11 : Rule :=
  ⟨"规定本行政区域特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_cbc36c1f145c_11 (e : Evidence) :
    review check_cbc36c1f145c_11 e = .matched ↔ confirmed check_cbc36c1f145c_11 e :=
  matched_iff check_cbc36c1f145c_11 e
example : tests check_cbc36c1f145c_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释的地方性法规，由常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_cbc36c1f145c_54 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定、修改、废止和解释的地方性法规，", false, .standing, "常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_cbc36c1f145c_54 (e : Evidence) :
    review check_cbc36c1f145c_54 e = .matched ↔ confirmed check_cbc36c1f145c_54 e :=
  matched_iff check_cbc36c1f145c_54 e
example : tests check_cbc36c1f145c_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第四条（节选）　不可移动文物确定为文物保护单位的，由本级人民政府划定保护范围。
明示承办与办理环节
-/
def check_37542dca459f_4 : Rule :=
  ⟨"不可移动文物确定为文物保护单位的，", false, .government, "本级人民政府", .decision, "划定保护范围"⟩
theorem rule_37542dca459f_4 (e : Evidence) :
    review check_37542dca459f_4 e = .matched ↔ confirmed check_37542dca459f_4 e :=
  matched_iff check_37542dca459f_4 e
example : tests check_37542dca459f_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第四十条（节选）　环境卫生设施应当与主体工程同时规划、设计、施工、验收，所需费用纳入建设工程概算，由主体工程建设单位承担。
明示承办与办理环节
-/
def check_2f130a0cf90e_40 : Rule :=
  ⟨"环境卫生设施应当与主体工程同时规划、设计、施工、验收，所需费用纳入建设工程概算，", false, .unit, "主体工程建设单位", .operation, "承担"⟩
theorem rule_2f130a0cf90e_40 (e : Evidence) :
    review check_2f130a0cf90e_40 e = .matched ↔ confirmed check_2f130a0cf90e_40 e :=
  matched_iff check_2f130a0cf90e_40 e
example : tests check_2f130a0cf90e_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第二十三条（节选）　违反本条例第八条、第九条规定，当事人不按规定办理登记备案手续的，由城市房屋租赁行政主管部门责令限期补办。
明示承办与办理环节
-/
def check_60221131462e_23 : Rule :=
  ⟨"违反本条例第八条、第九条规定，当事人不按规定办理登记备案手续的，", false, .department, "城市房屋租赁行政主管部门", .order, "责令限期补办"⟩
theorem rule_60221131462e_23 (e : Evidence) :
    review check_60221131462e_23 e = .matched ↔ confirmed check_60221131462e_23 e :=
  matched_iff check_60221131462e_23 e
example : tests check_60221131462e_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第二十五条（节选）　在建和尚未办理移交手续的排水设施，由其工程建设单位负责维护。
明示承办与办理环节
-/
def check_e391dbe112de_25 : Rule :=
  ⟨"在建和尚未办理移交手续的排水设施，", false, .unit, "其工程建设单位", .operation, "负责维护"⟩
theorem rule_e391dbe112de_25 (e : Evidence) :
    review check_e391dbe112de_25 e = .matched ↔ confirmed check_e391dbe112de_25 e :=
  matched_iff check_e391dbe112de_25 e
example : tests check_e391dbe112de_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第三十六条（节选）　违反本条例第三十二条第二款规定，向幼儿园收取费用的，由当地人民政府责令退还所收费用；
明示承办与办理环节
-/
def check_7cc8d1f1f843_36 : Rule :=
  ⟨"违反本条例第三十二条第二款规定，向幼儿园收取费用的，", false, .government, "当地人民政府", .order, "责令退还所收费用"⟩
theorem rule_7cc8d1f1f843_36 (e : Evidence) :
    review check_7cc8d1f1f843_36 e = .matched ↔ confirmed check_7cc8d1f1f843_36 e :=
  matched_iff check_7cc8d1f1f843_36 e
example : tests check_7cc8d1f1f843_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第四十九条（节选）　事故调查的有关资料由事故调查组组长单位负责归档保存。
明示承办与办理环节
-/
def check_0d54bd2d8dd6_49 : Rule :=
  ⟨"事故调查的有关资料", false, .unit, "事故调查组组长单位", .operation, "负责归档保存"⟩
theorem rule_0d54bd2d8dd6_49 (e : Evidence) :
    review check_0d54bd2d8dd6_49 e = .matched ↔ confirmed check_0d54bd2d8dd6_49 e :=
  matched_iff check_0d54bd2d8dd6_49 e
example : tests check_0d54bd2d8dd6_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第二十九条（节选）　享受政府补助或者政策优惠的居家养老服务机构没有履行相应义务的，由民政部门收回补贴，
明示承办与办理环节
-/
def check_cc39fc899056_29 : Rule :=
  ⟨"享受政府补助或者政策优惠的居家养老服务机构没有履行相应义务的，", false, .department, "民政部门", .response, "收回补贴"⟩
theorem rule_cc39fc899056_29 (e : Evidence) :
    review check_cc39fc899056_29 e = .matched ↔ confirmed check_cc39fc899056_29 e :=
  matched_iff check_cc39fc899056_29 e
example : tests check_cc39fc899056_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第十一条（节选）　因施工需要，确需对工业热力设施进行迁移、改造的，施工单位应当事先与工业热力设施管理单位协商，达成协议后方可施工，所需工程费用由施工单位承担。
明示承办与办理环节
-/
def check_e37fe7aefd50_11 : Rule :=
  ⟨"因施工需要，确需对工业热力设施进行迁移、改造的，施工单位应当事先与工业热力设施管理单位协商，达成协议后方可施工，所需工程费用", false, .unit, "施工单位", .operation, "承担"⟩
theorem rule_e37fe7aefd50_11 (e : Evidence) :
    review check_e37fe7aefd50_11 e = .matched ↔ confirmed check_e37fe7aefd50_11 e :=
  matched_iff check_e37fe7aefd50_11 e
example : tests check_e37fe7aefd50_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第二十二条（节选）　工会劳动法律监督员不履行职责或者违反本条例规定的，经上级工会调查核实后，由所在单位责令改正；
明示承办与办理环节
-/
def check_fe5935cf430c_22 : Rule :=
  ⟨"工会劳动法律监督员不履行职责或者违反本条例规定的，经上级工会调查核实后，", false, .unit, "所在单位", .order, "责令改正"⟩
theorem rule_fe5935cf430c_22 (e : Evidence) :
    review check_fe5935cf430c_22 e = .matched ↔ confirmed check_fe5935cf430c_22 e :=
  matched_iff check_fe5935cf430c_22 e
example : tests check_fe5935cf430c_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第十四条（节选）　控制吸烟标识的制作标准以及设置规范由市卫生健康主管部门统一规定。
明示承办与办理环节
-/
def check_2b3a1814a6e5_14 : Rule :=
  ⟨"控制吸烟标识的制作标准以及设置规范", false, .department, "市卫生健康主管部门", .decision, "统一规定"⟩
theorem rule_2b3a1814a6e5_14 (e : Evidence) :
    review check_2b3a1814a6e5_14 e = .matched ↔ confirmed check_2b3a1814a6e5_14 e :=
  matched_iff check_2b3a1814a6e5_14 e
example : tests check_2b3a1814a6e5_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第二十一条（节选）　提供部门与需求部门就共享事项存在争议的，由市大数据主管部门予以协调处理。
明示承办与办理环节
-/
def check_b0fc2a046ba2_21 : Rule :=
  ⟨"提供部门与需求部门就共享事项存在争议的，", false, .department, "市大数据主管部门", .response, "予以协调处理"⟩
theorem rule_b0fc2a046ba2_21 (e : Evidence) :
    review check_b0fc2a046ba2_21 e = .matched ↔ confirmed check_b0fc2a046ba2_21 e :=
  matched_iff check_b0fc2a046ba2_21 e
example : tests check_b0fc2a046ba2_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第四十六条（节选）　本条例所称旧住宅区是指2000年6月底以前交付使用，房屋产权单位或者售房单位因客观原因无法履行房屋修缮责任的住宅区，由政府组织建设的安居、解困、回迁住宅区，
明示承办与办理环节
-/
def check_81d0ef21968e_46 : Rule :=
  ⟨"本条例所称旧住宅区是指2000年6月底以前交付使用，房屋产权单位或者售房单位因客观原因无法履行房屋修缮责任的住宅区，", false, .government, "政府", .operation, "组织建设的安居、解困、回迁住宅区"⟩
theorem rule_81d0ef21968e_46 (e : Evidence) :
    review check_81d0ef21968e_46 e = .matched ↔ confirmed check_81d0ef21968e_46 e :=
  matched_iff check_81d0ef21968e_46 e
example : tests check_81d0ef21968e_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
