import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第十三条（节选）　市、区县（自治县）人力资源和社会保障部门以及有关行业主管部门应当加强对专业技术人员继续教育工作的监督检查，
加强工作
-/
def check_a0da3fb73045_13 : Rule := ⟨"市、区县（自治县）人力资源和社会保障部门以及有关行业主管部门", .strengthen, "对专业技术人员继续教育工作的监督检查"⟩
theorem rule_a0da3fb73045_13 (e : Evidence) :
    review check_a0da3fb73045_13 e = .missing ↔ gap check_a0da3fb73045_13 e :=
  gap_iff check_a0da3fb73045_13 e
example : tests check_a0da3fb73045_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对专利工作的领导，
加强工作
-/
def check_c490ba76abd3_4 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对专利工作的领导"⟩
theorem rule_c490ba76abd3_4 (e : Evidence) :
    review check_c490ba76abd3_4 e = .missing ↔ gap check_c490ba76abd3_4 e :=
  gap_iff check_c490ba76abd3_4 e
example : tests check_c490ba76abd3_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第三十九条（节选）　市、区县（自治县）人民政府应当加强传统医药类非物质文化遗产的保护与传承，
加强工作
-/
def check_d630eb2dfddc_39 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "传统医药类非物质文化遗产的保护与传承"⟩
theorem rule_d630eb2dfddc_39 (e : Evidence) :
    review check_d630eb2dfddc_39 e = .missing ↔ gap check_d630eb2dfddc_39 e :=
  gap_iff check_d630eb2dfddc_39 e
example : tests check_d630eb2dfddc_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第五条（节选）　市、区县（自治县）人民政府应当加强对中小企业促进工作的领导，
加强工作
-/
def check_01a011b1d5d0_5 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对中小企业促进工作的领导"⟩
theorem rule_01a011b1d5d0_5 (e : Evidence) :
    review check_01a011b1d5d0_5 e = .missing ↔ gap check_01a011b1d5d0_5 e :=
  gap_iff check_01a011b1d5d0_5 e
example : tests check_01a011b1d5d0_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第二十四条（节选）　市、区县（自治县）人民政府及有关部门应当加强对中小企业创业的指导，
加强工作
-/
def check_01a011b1d5d0_24 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", .strengthen, "对中小企业创业的指导"⟩
theorem rule_01a011b1d5d0_24 (e : Evidence) :
    review check_01a011b1d5d0_24 e = .missing ↔ gap check_01a011b1d5d0_24 e :=
  gap_iff check_01a011b1d5d0_24 e
example : tests check_01a011b1d5d0_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第十五条（节选）　市人民政府应当加强农业科技创新引领，
加强工作
-/
def check_50f12768379e_15 : Rule := ⟨"市人民政府", .strengthen, "农业科技创新引领"⟩
theorem rule_50f12768379e_15 (e : Evidence) :
    review check_50f12768379e_15 e = .missing ↔ gap check_50f12768379e_15 e :=
  gap_iff check_50f12768379e_15 e
example : tests check_50f12768379e_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第十六条（节选）　市、区县（自治县）人民政府应当加强农技服务体系建设，
加强工作
-/
def check_50f12768379e_16 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "农技服务体系建设"⟩
theorem rule_50f12768379e_16 (e : Evidence) :
    review check_50f12768379e_16 e = .missing ↔ gap check_50f12768379e_16 e :=
  gap_iff check_50f12768379e_16 e
example : tests check_50f12768379e_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第三十二条（节选）　各级人民政府应当加强乡村生态保护和环境治理，
加强工作
-/
def check_50f12768379e_32 : Rule := ⟨"各级人民政府", .strengthen, "乡村生态保护和环境治理"⟩
theorem rule_50f12768379e_32 (e : Evidence) :
    review check_50f12768379e_32 e = .missing ↔ gap check_50f12768379e_32 e :=
  gap_iff check_50f12768379e_32 e
example : tests check_50f12768379e_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第十九条（节选）　市、区县（自治县）人民政府应当加强公共人力资源服务机构和基层公共人力资源服务平台建设，
加强工作
-/
def check_36aa6ed1d30c_19 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "公共人力资源服务机构和基层公共人力资源服务平台建设"⟩
theorem rule_36aa6ed1d30c_19 (e : Evidence) :
    review check_36aa6ed1d30c_19 e = .missing ↔ gap check_36aa6ed1d30c_19 e :=
  gap_iff check_36aa6ed1d30c_19 e
example : tests check_36aa6ed1d30c_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第四十一条（节选）　市、区县（自治县）人力资源社会保障行政部门应当加强人力资源市场诚信建设，
加强工作
-/
def check_36aa6ed1d30c_41 : Rule := ⟨"市、区县（自治县）人力资源社会保障行政部门", .strengthen, "人力资源市场诚信建设"⟩
theorem rule_36aa6ed1d30c_41 (e : Evidence) :
    review check_36aa6ed1d30c_41 e = .missing ↔ gap check_36aa6ed1d30c_41 e :=
  gap_iff check_36aa6ed1d30c_41 e
example : tests check_36aa6ed1d30c_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第四条（节选）　市人民代表大会常务委员会应当加强对代表建议、批评和意见工作的领导，
加强工作
-/
def check_4dde4c1cf394_4 : Rule := ⟨"市人民代表大会常务委员会", .strengthen, "对代表建议、批评和意见工作的领导"⟩
theorem rule_4dde4c1cf394_4 (e : Evidence) :
    review check_4dde4c1cf394_4 e = .missing ↔ gap check_4dde4c1cf394_4 e :=
  gap_iff check_4dde4c1cf394_4 e
example : tests check_4dde4c1cf394_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第二十七条（节选）　市人大常委会应当加强对代表议案审议结果报告落实情况的督促检查。
加强工作
-/
def check_60e5784da9e6_27 : Rule := ⟨"市人大常委会", .strengthen, "对代表议案审议结果报告落实情况的督促检查"⟩
theorem rule_60e5784da9e6_27 (e : Evidence) :
    review check_60e5784da9e6_27 e = .missing ↔ gap check_60e5784da9e6_27 e :=
  gap_iff check_60e5784da9e6_27 e
example : tests check_60e5784da9e6_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第五条（节选）　市、区县（自治县）人民政府应当加强对优化营商环境工作的组织领导，
加强工作
-/
def check_f5a18c8da102_5 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对优化营商环境工作的组织领导"⟩
theorem rule_f5a18c8da102_5 (e : Evidence) :
    review check_f5a18c8da102_5 e = .missing ↔ gap check_f5a18c8da102_5 e :=
  gap_iff check_f5a18c8da102_5 e
example : tests check_f5a18c8da102_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第四十七条（节选）　发展改革、规划自然资源、住房城乡建设等有关部门应当加强对重大工程建设项目跨前服务，
加强工作
-/
def check_f5a18c8da102_47 : Rule := ⟨"发展改革、规划自然资源、住房城乡建设等有关部门", .strengthen, "对重大工程建设项目跨前服务"⟩
theorem rule_f5a18c8da102_47 (e : Evidence) :
    review check_f5a18c8da102_47 e = .missing ↔ gap check_f5a18c8da102_47 e :=
  gap_iff check_f5a18c8da102_47 e
example : tests check_f5a18c8da102_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第三条（节选）　市、区县（自治县）人民政府应当加强对电力工作的领导，
加强工作
-/
def check_9b38fdc929af_3 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对电力工作的领导"⟩
theorem rule_9b38fdc929af_3 (e : Evidence) :
    review check_9b38fdc929af_3 e = .missing ↔ gap check_9b38fdc929af_3 e :=
  gap_iff check_9b38fdc929af_3 e
example : tests check_9b38fdc929af_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第六条（节选）　电力行政主管部门、新闻媒体、电力企业应当加强安全用电、节约用电、科学用电的宣传和教育。
加强工作
-/
def check_9b38fdc929af_6 : Rule := ⟨"电力行政主管部门、新闻媒体、电力企业", .strengthen, "安全用电、节约用电、科学用电的宣传和教育"⟩
theorem rule_9b38fdc929af_6 (e : Evidence) :
    review check_9b38fdc929af_6 e = .missing ↔ gap check_9b38fdc929af_6 e :=
  gap_iff check_9b38fdc929af_6 e
example : tests check_9b38fdc929af_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第三十七条（节选）　市、区县（自治县）人民政府应当开展国际通行规则和现代文明礼仪宣传和普及工作。
开展活动
-/
def check_6021afe05ab6_37 : Rule := ⟨"市、区县（自治县）人民政府", .conduct, "国际通行规则和现代文明礼仪宣传和普及工作"⟩
theorem rule_6021afe05ab6_37 (e : Evidence) :
    review check_6021afe05ab6_37 e = .missing ↔ gap check_6021afe05ab6_37 e :=
  gap_iff check_6021afe05ab6_37 e
example : tests check_6021afe05ab6_37 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第七条（节选）　国家机关、企业事业单位和其他组织应当组织本单位人员开展全民健身活动，
组织活动
-/
def check_324ff434fc20_7 : Rule := ⟨"国家机关、企业事业单位和其他组织", .organize, "本单位人员开展全民健身活动"⟩
theorem rule_324ff434fc20_7 (e : Evidence) :
    review check_324ff434fc20_7 e = .missing ↔ gap check_324ff434fc20_7 e :=
  gap_iff check_324ff434fc20_7 e
example : tests check_324ff434fc20_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第十四条（节选）　国家机关、企业事业单位和其他组织应当组织本单位人员开展工间（前）操和业余健身活动。
组织活动
-/
def check_324ff434fc20_14 : Rule := ⟨"国家机关、企业事业单位和其他组织", .organize, "本单位人员开展工间（前）操和业余健身活动"⟩
theorem rule_324ff434fc20_14 (e : Evidence) :
    review check_324ff434fc20_14 e = .missing ↔ gap check_324ff434fc20_14 e :=
  gap_iff check_324ff434fc20_14 e
example : tests check_324ff434fc20_14 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第三十条（节选）　市、区县（自治县）人民政府应当加强组织和协调，
加强工作
-/
def check_324ff434fc20_30 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "组织和协调"⟩
theorem rule_324ff434fc20_30 (e : Evidence) :
    review check_324ff434fc20_30 e = .missing ↔ gap check_324ff434fc20_30 e :=
  gap_iff check_324ff434fc20_30 e
example : tests check_324ff434fc20_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第三十六条（节选）　市、区县（自治县）人民政府应当组织建设全民健身公共服务信息平台，
组织活动
-/
def check_324ff434fc20_36 : Rule := ⟨"市、区县（自治县）人民政府", .organize, "建设全民健身公共服务信息平台"⟩
theorem rule_324ff434fc20_36 (e : Evidence) :
    review check_324ff434fc20_36 e = .missing ↔ gap check_324ff434fc20_36 e :=
  gap_iff check_324ff434fc20_36 e
example : tests check_324ff434fc20_36 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对公共场所控制吸烟工作的领导，
加强工作
-/
def check_7f803890da3c_4 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对公共场所控制吸烟工作的领导"⟩
theorem rule_7f803890da3c_4 (e : Evidence) :
    review check_7f803890da3c_4 e = .missing ↔ gap check_7f803890da3c_4 e :=
  gap_iff check_7f803890da3c_4 e
example : tests check_7f803890da3c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对公路管理工作的组织领导，
加强工作
-/
def check_bd6e978d743a_4 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对公路管理工作的组织领导"⟩
theorem rule_bd6e978d743a_4 (e : Evidence) :
    review check_bd6e978d743a_4 e = .missing ↔ gap check_bd6e978d743a_4 e :=
  gap_iff check_bd6e978d743a_4 e
example : tests check_bd6e978d743a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第二十条（节选）　市、区县（自治县）交通运输主管部门应当加强公路养护质量管理，
加强工作
-/
def check_bd6e978d743a_20 : Rule := ⟨"市、区县（自治县）交通运输主管部门", .strengthen, "公路养护质量管理"⟩
theorem rule_bd6e978d743a_20 (e : Evidence) :
    review check_bd6e978d743a_20 e = .missing ↔ gap check_bd6e978d743a_20 e :=
  gap_iff check_bd6e978d743a_20 e
example : tests check_bd6e978d743a_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第三条（节选）　市、区县（自治县）人民政府应当加强对农村公路工作的组织领导，
加强工作
-/
def check_ad3359e67892_3 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对农村公路工作的组织领导"⟩
theorem rule_ad3359e67892_3 (e : Evidence) :
    review check_ad3359e67892_3 e = .missing ↔ gap check_ad3359e67892_3 e :=
  gap_iff check_ad3359e67892_3 e
example : tests check_ad3359e67892_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第十七条（节选）　区县（自治县）交通运输主管部门应当加强对农村公路建设质量和安全的监督管理。
加强工作
-/
def check_ad3359e67892_17 : Rule := ⟨"区县（自治县）交通运输主管部门", .strengthen, "对农村公路建设质量和安全的监督管理"⟩
theorem rule_ad3359e67892_17 (e : Evidence) :
    review check_ad3359e67892_17 e = .missing ↔ gap check_ad3359e67892_17 e :=
  gap_iff check_ad3359e67892_17 e
example : tests check_ad3359e67892_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第五条（节选）　市、区县（自治县）人民政府应当加强对劳动保障监察工作的领导，
加强工作
-/
def check_4a656ddb1a62_5 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对劳动保障监察工作的领导"⟩
theorem rule_4a656ddb1a62_5 (e : Evidence) :
    review check_4a656ddb1a62_5 e = .missing ↔ gap check_4a656ddb1a62_5 e :=
  gap_iff check_4a656ddb1a62_5 e
example : tests check_4a656ddb1a62_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第四十九条（节选）　市、区县（自治县）卫生健康主管部门应当加强监督管理工作的信息化建设，
加强工作
-/
def check_7f757487f8e1_49 : Rule := ⟨"市、区县（自治县）卫生健康主管部门", .strengthen, "监督管理工作的信息化建设"⟩
theorem rule_7f757487f8e1_49 (e : Evidence) :
    review check_7f757487f8e1_49 e = .missing ↔ gap check_7f757487f8e1_49 e :=
  gap_iff check_7f757487f8e1_49 e
example : tests check_7f757487f8e1_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第四十七条（节选）　城乡建设、国土房管、城乡规划、文物、环境保护、消防等部门应当加强应急处置、许可审批和执法查处等方面的联动协作。
加强工作
-/
def check_ddf2fb5a196c_47 : Rule := ⟨"城乡建设、国土房管、城乡规划、文物、环境保护、消防等部门", .strengthen, "应急处置、许可审批和执法查处等方面的联动协作"⟩
theorem rule_ddf2fb5a196c_47 (e : Evidence) :
    review check_ddf2fb5a196c_47 e = .missing ↔ gap check_ddf2fb5a196c_47 e :=
  gap_iff check_ddf2fb5a196c_47 e
example : tests check_ddf2fb5a196c_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第十八条（节选）　人大常委会应当加强对备案登记的规范性文件的主动审查工作，
加强工作
-/
def check_db50c4654fe3_18 : Rule := ⟨"人大常委会", .strengthen, "对备案登记的规范性文件的主动审查工作"⟩
theorem rule_db50c4654fe3_18 (e : Evidence) :
    review check_db50c4654fe3_18 e = .missing ↔ gap check_db50c4654fe3_18 e :=
  gap_iff check_db50c4654fe3_18 e
example : tests check_db50c4654fe3_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第四十八条（节选）　人大常委会应当加强规范性文件备案审查工作机构和队伍建设，
加强工作
-/
def check_db50c4654fe3_48 : Rule := ⟨"人大常委会", .strengthen, "规范性文件备案审查工作机构和队伍建设"⟩
theorem rule_db50c4654fe3_48 (e : Evidence) :
    review check_db50c4654fe3_48 e = .missing ↔ gap check_db50c4654fe3_48 e :=
  gap_iff check_db50c4654fe3_48 e
example : tests check_db50c4654fe3_48 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第二十一条（节选）　市、区县（自治县）人民政府及有关部门应当加强哲学社会科学场馆和普及基地建设。
加强工作
-/
def check_c7dc6621b01a_21 : Rule := ⟨"市、区县（自治县）人民政府及有关部门", .strengthen, "哲学社会科学场馆和普及基地建设"⟩
theorem rule_c7dc6621b01a_21 (e : Evidence) :
    review check_c7dc6621b01a_21 e = .missing ↔ gap check_c7dc6621b01a_21 e :=
  gap_iff check_c7dc6621b01a_21 e
example : tests check_c7dc6621b01a_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第二十七条（节选）　市教育考试机构应当加强对试卷评判工作管理，
加强工作
-/
def check_dcc49163d979_27 : Rule := ⟨"市教育考试机构", .strengthen, "对试卷评判工作管理"⟩
theorem rule_dcc49163d979_27 (e : Evidence) :
    review check_dcc49163d979_27 e = .missing ↔ gap check_dcc49163d979_27 e :=
  gap_iff check_dcc49163d979_27 e
example : tests check_dcc49163d979_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第七条（节选）　市住房城乡建设主管部门、区县（自治县）房屋征收部门应当加强对从业人员的培训。
加强工作
-/
def check_5ece454ddfa6_7 : Rule := ⟨"市住房城乡建设主管部门、区县（自治县）房屋征收部门", .strengthen, "对从业人员的培训"⟩
theorem rule_5ece454ddfa6_7 (e : Evidence) :
    review check_5ece454ddfa6_7 e = .missing ↔ gap check_5ece454ddfa6_7 e :=
  gap_iff check_5ece454ddfa6_7 e
example : tests check_5ece454ddfa6_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第九条（节选）　市、区县（自治县）国防动员委员会应当加强对国防动员工作落实情况的监督检查。
加强工作
-/
def check_b2f111a027c4_9 : Rule := ⟨"市、区县（自治县）国防动员委员会", .strengthen, "对国防动员工作落实情况的监督检查"⟩
theorem rule_b2f111a027c4_9 (e : Evidence) :
    review check_b2f111a027c4_9 e = .missing ↔ gap check_b2f111a027c4_9 e :=
  gap_iff check_b2f111a027c4_9 e
example : tests check_b2f111a027c4_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第二十八条（节选）　市、区县（自治县）人民政府应当加强本行政区域内地名文化遗产的保护工作。
加强工作
-/
def check_57ba35863e8a_28 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "本行政区域内地名文化遗产的保护工作"⟩
theorem rule_57ba35863e8a_28 (e : Evidence) :
    review check_57ba35863e8a_28 e = .missing ↔ gap check_57ba35863e8a_28 e :=
  gap_iff check_57ba35863e8a_28 e
example : tests check_57ba35863e8a_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第六条（节选）　市、区县（自治县）人民政府应当加强地质灾害防治工作的领导，
加强工作
-/
def check_f7dc296989df_6 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "地质灾害防治工作的领导"⟩
theorem rule_f7dc296989df_6 (e : Evidence) :
    review check_f7dc296989df_6 e = .missing ↔ gap check_f7dc296989df_6 e :=
  gap_iff check_f7dc296989df_6 e
example : tests check_f7dc296989df_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第十二条（节选）　规划自然资源、应急及相关部门应当加强地质灾害防治工作的监督检查，
加强工作
-/
def check_f7dc296989df_12 : Rule := ⟨"规划自然资源、应急及相关部门", .strengthen, "地质灾害防治工作的监督检查"⟩
theorem rule_f7dc296989df_12 (e : Evidence) :
    review check_f7dc296989df_12 e = .missing ↔ gap check_f7dc296989df_12 e :=
  gap_iff check_f7dc296989df_12 e
example : tests check_f7dc296989df_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第三十二条（节选）　市、区县（自治县）应急主管部门应当组织本级教育、公安、财政、规划自然资源、住房城乡建设、城市管理、交通、水利、文化旅游、卫生健康、气象等部门，
组织活动
-/
def check_f7dc296989df_32 : Rule := ⟨"市、区县（自治县）应急主管部门", .organize, "本级教育、公安、财政、规划自然资源、住房城乡建设、城市管理、交通、水利、文化旅游、卫生健康、气象等部门"⟩
theorem rule_f7dc296989df_32 (e : Evidence) :
    review check_f7dc296989df_32 e = .missing ↔ gap check_f7dc296989df_32 e :=
  gap_iff check_f7dc296989df_32 e
example : tests check_f7dc296989df_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第五十七条（节选）　城乡规划主管部门应当加强对临时建（构）筑物的跟踪管理，
加强工作
-/
def check_be7bfb6ca5d0_57 : Rule := ⟨"城乡规划主管部门", .strengthen, "对临时建（构）筑物的跟踪管理"⟩
theorem rule_be7bfb6ca5d0_57 (e : Evidence) :
    review check_be7bfb6ca5d0_57 e = .missing ↔ gap check_be7bfb6ca5d0_57 e :=
  gap_iff check_be7bfb6ca5d0_57 e
example : tests check_be7bfb6ca5d0_57 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对城市园林绿化工作的领导，
加强工作
-/
def check_11d468cecb90_4 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对城市园林绿化工作的领导"⟩
theorem rule_11d468cecb90_4 (e : Evidence) :
    review check_11d468cecb90_4 e = .missing ↔ gap check_11d468cecb90_4 e :=
  gap_iff check_11d468cecb90_4 e
example : tests check_11d468cecb90_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第二十六条（节选）　市、区县（自治县）人民政府应当组织住房城乡建设、城市管理和管线行业主管部门等，
组织活动
-/
def check_7b5d1b11c9b6_26 : Rule := ⟨"市、区县（自治县）人民政府", .organize, "住房城乡建设、城市管理和管线行业主管部门等"⟩
theorem rule_7b5d1b11c9b6_26 (e : Evidence) :
    review check_7b5d1b11c9b6_26 e = .missing ↔ gap check_7b5d1b11c9b6_26 e :=
  gap_iff check_7b5d1b11c9b6_26 e
example : tests check_7b5d1b11c9b6_26 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第二十二条（节选）　市、区县（自治县）人民政府应当加强重污染天气动态监测系统建设，
加强工作
-/
def check_01c5111672d9_22 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "重污染天气动态监测系统建设"⟩
theorem rule_01c5111672d9_22 (e : Evidence) :
    review check_01c5111672d9_22 e = .missing ↔ gap check_01c5111672d9_22 e :=
  gap_iff check_01c5111672d9_22 e
example : tests check_01c5111672d9_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第十一条（节选）　国家机关、国有企业事业单位、社会团体应当加强对妇女干部的培养和选拔，
加强工作
-/
def check_9d665c54bbbc_11 : Rule := ⟨"国家机关、国有企业事业单位、社会团体", .strengthen, "对妇女干部的培养和选拔"⟩
theorem rule_9d665c54bbbc_11 (e : Evidence) :
    review check_9d665c54bbbc_11 e = .missing ↔ gap check_9d665c54bbbc_11 e :=
  gap_iff check_9d665c54bbbc_11 e
example : tests check_9d665c54bbbc_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第五条（节选）　市、区县（自治县）人民政府应当加强对安全生产工作的领导，
加强工作
-/
def check_a76a38920ba6_5 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对安全生产工作的领导"⟩
theorem rule_a76a38920ba6_5 (e : Evidence) :
    review check_a76a38920ba6_5 e = .missing ↔ gap check_a76a38920ba6_5 e :=
  gap_iff check_a76a38920ba6_5 e
example : tests check_a76a38920ba6_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第四十四条（节选）　市、区县（自治县）人民政府应当加强安全生产监督管理执法力量建设，
加强工作
-/
def check_a76a38920ba6_44 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "安全生产监督管理执法力量建设"⟩
theorem rule_a76a38920ba6_44 (e : Evidence) :
    review check_a76a38920ba6_44 e = .missing ↔ gap check_a76a38920ba6_44 e :=
  gap_iff check_a76a38920ba6_44 e
example : tests check_a76a38920ba6_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第五十二条（节选）　市、区县（自治县）人民代表大会常务委员会应当加强同本行政区域内的代表的联系，
加强工作
-/
def check_a75e051f3c19_52 : Rule := ⟨"市、区县（自治县）人民代表大会常务委员会", .strengthen, "同本行政区域内的代表的联系"⟩
theorem rule_a75e051f3c19_52 (e : Evidence) :
    review check_a75e051f3c19_52 e = .missing ↔ gap check_a75e051f3c19_52 e :=
  gap_iff check_a75e051f3c19_52 e
example : tests check_a75e051f3c19_52 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第三条（节选）　市、区县（自治县）人民政府应当加强对本行政区域内公共文化服务工作的领导，
加强工作
-/
def check_e5e70d0fa486_3 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对本行政区域内公共文化服务工作的领导"⟩
theorem rule_e5e70d0fa486_3 (e : Evidence) :
    review check_e5e70d0fa486_3 e = .missing ↔ gap check_e5e70d0fa486_3 e :=
  gap_iff check_e5e70d0fa486_3 e
example : tests check_e5e70d0fa486_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第十五条（节选）　市、区县（自治县）人民政府应当加强农村新能源建设，
加强工作
-/
def check_8216a44c56b8_15 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "农村新能源建设"⟩
theorem rule_8216a44c56b8_15 (e : Evidence) :
    review check_8216a44c56b8_15 e = .missing ↔ gap check_8216a44c56b8_15 e :=
  gap_iff check_8216a44c56b8_15 e
example : tests check_8216a44c56b8_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第三十五条（节选）　市、区县（自治县）水行政主管部门应当加强水土保持监测工作，
加强工作
-/
def check_8216a44c56b8_35 : Rule := ⟨"市、区县（自治县）水行政主管部门", .strengthen, "水土保持监测工作"⟩
theorem rule_8216a44c56b8_35 (e : Evidence) :
    review check_8216a44c56b8_35 e = .missing ↔ gap check_8216a44c56b8_35 e :=
  gap_iff check_8216a44c56b8_35 e
example : tests check_8216a44c56b8_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第三十一条（节选）　市、区县（自治县）人民政府有关部门、社会团体、行业组织应当加强职业教育宣传，
加强工作
-/
def check_7886f47ea6fe_31 : Rule := ⟨"市、区县（自治县）人民政府有关部门、社会团体、行业组织", .strengthen, "职业教育宣传"⟩
theorem rule_7886f47ea6fe_31 (e : Evidence) :
    review check_7886f47ea6fe_31 e = .missing ↔ gap check_7886f47ea6fe_31 e :=
  gap_iff check_7886f47ea6fe_31 e
example : tests check_7886f47ea6fe_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第七条（节选）　市人民政府及其移民行政部门应当加强对移民安置规划实施情况的监督。
加强工作
-/
def check_540e00300e52_7 : Rule := ⟨"市人民政府及其移民行政部门", .strengthen, "对移民安置规划实施情况的监督"⟩
theorem rule_540e00300e52_7 (e : Evidence) :
    review check_540e00300e52_7 e = .missing ↔ gap check_540e00300e52_7 e :=
  gap_iff check_540e00300e52_7 e
example : tests check_540e00300e52_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第三十四条（节选）　各级公安机关应当加强对淹没区的移民户口管理，
加强工作
-/
def check_540e00300e52_34 : Rule := ⟨"各级公安机关", .strengthen, "对淹没区的移民户口管理"⟩
theorem rule_540e00300e52_34 (e : Evidence) :
    review check_540e00300e52_34 e = .missing ↔ gap check_540e00300e52_34 e :=
  gap_iff check_540e00300e52_34 e
example : tests check_540e00300e52_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第二十六条（节选）　妇幼保健院等医疗服务机构应当组织开展家庭教育宣传指导。
组织开展活动
-/
def check_c88e19429304_26 : Rule := ⟨"妇幼保健院等医疗服务机构", .organizeConduct, "家庭教育宣传指导"⟩
theorem rule_c88e19429304_26 (e : Evidence) :
    review check_c88e19429304_26 e = .missing ↔ gap check_c88e19429304_26 e :=
  gap_iff check_c88e19429304_26 e
example : tests check_c88e19429304_26 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第十一条（节选）　市、区县（自治县）人民政府应当加强对川剧艺术表演团体的扶持和指导，
加强工作
-/
def check_4efb20da22f9_11 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对川剧艺术表演团体的扶持和指导"⟩
theorem rule_4efb20da22f9_11 (e : Evidence) :
    review check_4efb20da22f9_11 e = .missing ↔ gap check_4efb20da22f9_11 e :=
  gap_iff check_4efb20da22f9_11 e
example : tests check_4efb20da22f9_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第五条（节选）　市、区县（自治县）人民政府应当加强对工业设计促进工作的领导，
加强工作
-/
def check_0603ba94536e_5 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对工业设计促进工作的领导"⟩
theorem rule_0603ba94536e_5 (e : Evidence) :
    review check_0603ba94536e_5 e = .missing ↔ gap check_0603ba94536e_5 e :=
  gap_iff check_0603ba94536e_5 e
example : tests check_0603ba94536e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第七十条（节选）　环境卫生监测单位应当加强对生活垃圾、粪便处理质量及设施运行安全的监测，
加强工作
-/
def check_2d3be3925d68_70 : Rule := ⟨"环境卫生监测单位", .strengthen, "对生活垃圾、粪便处理质量及设施运行安全的监测"⟩
theorem rule_2d3be3925d68_70 (e : Evidence) :
    review check_2d3be3925d68_70 e = .missing ↔ gap check_2d3be3925d68_70 e :=
  gap_iff check_2d3be3925d68_70 e
example : tests check_2d3be3925d68_70 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第三十三条（节选）　市场监管部门应当加强食品安全监督管理，
加强工作
-/
def check_0efdf1de99bd_33 : Rule := ⟨"市场监管部门", .strengthen, "食品安全监督管理"⟩
theorem rule_0efdf1de99bd_33 (e : Evidence) :
    review check_0efdf1de99bd_33 e = .missing ↔ gap check_0efdf1de99bd_33 e :=
  gap_iff check_0efdf1de99bd_33 e
example : tests check_0efdf1de99bd_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第三十七条（节选）　公安机关应当加强对大型群众性活动安全管理工作的指导、监督和检查，
加强工作
-/
def check_0efdf1de99bd_37 : Rule := ⟨"公安机关", .strengthen, "对大型群众性活动安全管理工作的指导、监督和检查"⟩
theorem rule_0efdf1de99bd_37 (e : Evidence) :
    review check_0efdf1de99bd_37 e = .missing ↔ gap check_0efdf1de99bd_37 e :=
  gap_iff check_0efdf1de99bd_37 e
example : tests check_0efdf1de99bd_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第四十五条（节选）　建筑企业应当加强文明施工管理，
加强工作
-/
def check_9502480e74c6_45 : Rule := ⟨"建筑企业", .strengthen, "文明施工管理"⟩
theorem rule_9502480e74c6_45 (e : Evidence) :
    review check_9502480e74c6_45 e = .missing ↔ gap check_9502480e74c6_45 e :=
  gap_iff check_9502480e74c6_45 e
example : tests check_9502480e74c6_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第五十条（节选）　建设单位、建筑企业应当加强建筑工地容貌管理，
加强工作
-/
def check_9502480e74c6_50 : Rule := ⟨"建设单位、建筑企业", .strengthen, "建筑工地容貌管理"⟩
theorem rule_9502480e74c6_50 (e : Evidence) :
    review check_9502480e74c6_50 e = .missing ↔ gap check_9502480e74c6_50 e :=
  gap_iff check_9502480e74c6_50 e
example : tests check_9502480e74c6_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对开发区工作的领导，
加强工作
-/
def check_319d75fe0530_4 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对开发区工作的领导"⟩
theorem rule_319d75fe0530_4 (e : Evidence) :
    review check_319d75fe0530_4 e = .missing ↔ gap check_319d75fe0530_4 e :=
  gap_iff check_319d75fe0530_4 e
example : tests check_319d75fe0530_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第三十一条（节选）　市、区县（自治县）人民政府应当加强对开发区产业发展的统筹指导，
加强工作
-/
def check_319d75fe0530_31 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对开发区产业发展的统筹指导"⟩
theorem rule_319d75fe0530_31 (e : Evidence) :
    review check_319d75fe0530_31 e = .missing ↔ gap check_319d75fe0530_31 e :=
  gap_iff check_319d75fe0530_31 e
example : tests check_319d75fe0530_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第八条（节选）　市、区县（自治县）民政部门应当加强慈善信托备案和相关监督管理工作。
加强工作
-/
def check_ebebb7db639a_8 : Rule := ⟨"市、区县（自治县）民政部门", .strengthen, "慈善信托备案和相关监督管理工作"⟩
theorem rule_ebebb7db639a_8 (e : Evidence) :
    review check_ebebb7db639a_8 e = .missing ↔ gap check_ebebb7db639a_8 e :=
  gap_iff check_ebebb7db639a_8 e
example : tests check_ebebb7db639a_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第二十九条（节选）　市、区县（自治县）有关部门和单位应当加强慈善领域信用体系建设，
加强工作
-/
def check_ebebb7db639a_29 : Rule := ⟨"市、区县（自治县）有关部门和单位", .strengthen, "慈善领域信用体系建设"⟩
theorem rule_ebebb7db639a_29 (e : Evidence) :
    review check_ebebb7db639a_29 e = .missing ↔ gap check_ebebb7db639a_29 e :=
  gap_iff check_ebebb7db639a_29 e
example : tests check_ebebb7db639a_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第三十条（节选）　财政、民政、公安、人力社保、文化旅游、网信、审计、税务等部门应当加强协同监管和信息共享。
加强工作
-/
def check_ebebb7db639a_30 : Rule := ⟨"财政、民政、公安、人力社保、文化旅游、网信、审计、税务等部门", .strengthen, "协同监管和信息共享"⟩
theorem rule_ebebb7db639a_30 (e : Evidence) :
    review check_ebebb7db639a_30 e = .missing ↔ gap check_ebebb7db639a_30 e :=
  gap_iff check_ebebb7db639a_30 e
example : tests check_ebebb7db639a_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对数字经济发展工作的领导，
加强工作
-/
def check_99ba332f51f2_4 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对数字经济发展工作的领导"⟩
theorem rule_99ba332f51f2_4 (e : Evidence) :
    review check_99ba332f51f2_4 e = .missing ↔ gap check_99ba332f51f2_4 e :=
  gap_iff check_99ba332f51f2_4 e
example : tests check_99ba332f51f2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第六条（节选）　市发展改革、经济信息、大数据发展、市场监管等部门应当加强数字经济标准化工作。
加强工作
-/
def check_99ba332f51f2_6 : Rule := ⟨"市发展改革、经济信息、大数据发展、市场监管等部门", .strengthen, "数字经济标准化工作"⟩
theorem rule_99ba332f51f2_6 (e : Evidence) :
    review check_99ba332f51f2_6 e = .missing ↔ gap check_99ba332f51f2_6 e :=
  gap_iff check_99ba332f51f2_6 e
example : tests check_99ba332f51f2_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第三十六条（节选）　市财政、市大数据发展等有关部门应当加强数据资产管理，
加强工作
-/
def check_99ba332f51f2_36 : Rule := ⟨"市财政、市大数据发展等有关部门", .strengthen, "数据资产管理"⟩
theorem rule_99ba332f51f2_36 (e : Evidence) :
    review check_99ba332f51f2_36 e = .missing ↔ gap check_99ba332f51f2_36 e :=
  gap_iff check_99ba332f51f2_36 e
example : tests check_99ba332f51f2_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第四十五条（节选）　知识产权、市场监管、版权、司法行政等部门应当加强数字经济领域知识产权保护，
加强工作
-/
def check_99ba332f51f2_45 : Rule := ⟨"知识产权、市场监管、版权、司法行政等部门", .strengthen, "数字经济领域知识产权保护"⟩
theorem rule_99ba332f51f2_45 (e : Evidence) :
    review check_99ba332f51f2_45 e = .missing ↔ gap check_99ba332f51f2_45 e :=
  gap_iff check_99ba332f51f2_45 e
example : tests check_99ba332f51f2_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第六条（节选）　市、区县（自治县）人民政府应当加强数据安全工作经费保障，
加强工作
-/
def check_6bd4072b5580_6 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "数据安全工作经费保障"⟩
theorem rule_6bd4072b5580_6 (e : Evidence) :
    review check_6bd4072b5580_6 e = .missing ↔ gap check_6bd4072b5580_6 e :=
  gap_iff check_6bd4072b5580_6 e
example : tests check_6bd4072b5580_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第三十三条（节选）　市、区县（自治县）城市管理、生态环境、市场监管、交通、卫生健康、文化旅游、农业农村等部门应当加强对重点领域不文明现象的治理。
加强工作
-/
def check_5d1e7e210deb_33 : Rule := ⟨"市、区县（自治县）城市管理、生态环境、市场监管、交通、卫生健康、文化旅游、农业农村等部门", .strengthen, "对重点领域不文明现象的治理"⟩
theorem rule_5d1e7e210deb_33 (e : Evidence) :
    review check_5d1e7e210deb_33 e = .missing ↔ gap check_5d1e7e210deb_33 e :=
  gap_iff check_5d1e7e210deb_33 e
example : tests check_5d1e7e210deb_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对旅游工作的组织和领导，
加强工作
-/
def check_f9de6045d20c_4 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对旅游工作的组织和领导"⟩
theorem rule_f9de6045d20c_4 (e : Evidence) :
    review check_f9de6045d20c_4 e = .missing ↔ gap check_f9de6045d20c_4 e :=
  gap_iff check_f9de6045d20c_4 e
example : tests check_f9de6045d20c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第五十九条（节选）　旅游经营者应当加强对旅游设施设备的日常维护保养，
加强工作
-/
def check_f9de6045d20c_59 : Rule := ⟨"旅游经营者", .strengthen, "对旅游设施设备的日常维护保养"⟩
theorem rule_f9de6045d20c_59 (e : Evidence) :
    review check_f9de6045d20c_59 e = .missing ↔ gap check_f9de6045d20c_59 e :=
  gap_iff check_f9de6045d20c_59 e
example : tests check_f9de6045d20c_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第二十八条（节选）　市、区县（自治县）人民政府应当开展标准化公益宣传活动，
开展活动
-/
def check_3439c55e06f6_28 : Rule := ⟨"市、区县（自治县）人民政府", .conduct, "标准化公益宣传活动"⟩
theorem rule_3439c55e06f6_28 (e : Evidence) :
    review check_3439c55e06f6_28 e = .missing ↔ gap check_3439c55e06f6_28 e :=
  gap_iff check_3439c55e06f6_28 e
example : tests check_3439c55e06f6_28 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第三十四条（节选）　档案主管部门应当加强对档案信息化建设工作的监督和指导。
加强工作
-/
def check_c2fc4ef72123_34 : Rule := ⟨"档案主管部门", .strengthen, "对档案信息化建设工作的监督和指导"⟩
theorem rule_c2fc4ef72123_34 (e : Evidence) :
    review check_c2fc4ef72123_34 e = .missing ↔ gap check_c2fc4ef72123_34 e :=
  gap_iff check_c2fc4ef72123_34 e
example : tests check_c2fc4ef72123_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第三十六条（节选）　机关、群团组织、国有企业事业单位应当加强对履行职责过程中形成的电子文件的管理，
加强工作
-/
def check_c2fc4ef72123_36 : Rule := ⟨"机关、群团组织、国有企业事业单位", .strengthen, "对履行职责过程中形成的电子文件的管理"⟩
theorem rule_c2fc4ef72123_36 (e : Evidence) :
    review check_c2fc4ef72123_36 e = .missing ↔ gap check_c2fc4ef72123_36 e :=
  gap_iff check_c2fc4ef72123_36 e
example : tests check_c2fc4ef72123_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第十二条（节选）　市、区县（自治县）人民政府应当加强公益性残疾人康复机构建设。
加强工作
-/
def check_f2bf49c1e2d0_12 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "公益性残疾人康复机构建设"⟩
theorem rule_f2bf49c1e2d0_12 (e : Evidence) :
    review check_f2bf49c1e2d0_12 e = .missing ↔ gap check_f2bf49c1e2d0_12 e :=
  gap_iff check_f2bf49c1e2d0_12 e
example : tests check_f2bf49c1e2d0_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第三十一条（节选）　市、区县（自治县）人民政府应当加强公益性残疾人托养机构建设。
加强工作
-/
def check_f2bf49c1e2d0_31 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "公益性残疾人托养机构建设"⟩
theorem rule_f2bf49c1e2d0_31 (e : Evidence) :
    review check_f2bf49c1e2d0_31 e = .missing ↔ gap check_f2bf49c1e2d0_31 e :=
  gap_iff check_f2bf49c1e2d0_31 e
example : tests check_f2bf49c1e2d0_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第十七条（节选）　土葬区域所在地的区县（自治县）和乡、镇人民政府应当加强殡葬管理，
加强工作
-/
def check_30103694f75a_17 : Rule := ⟨"土葬区域所在地的区县（自治县）和乡、镇人民政府", .strengthen, "殡葬管理"⟩
theorem rule_30103694f75a_17 (e : Evidence) :
    review check_30103694f75a_17 e = .missing ↔ gap check_30103694f75a_17 e :=
  gap_iff check_30103694f75a_17 e
example : tests check_30103694f75a_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第五条（节选）　市、区县（自治县）人民政府应当加强对促进民营经济发展工作的领导，
加强工作
-/
def check_b9136bcbbbc2_5 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对促进民营经济发展工作的领导"⟩
theorem rule_b9136bcbbbc2_5 (e : Evidence) :
    review check_b9136bcbbbc2_5 e = .missing ↔ gap check_b9136bcbbbc2_5 e :=
  gap_iff check_b9136bcbbbc2_5 e
example : tests check_b9136bcbbbc2_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第三十九条（节选）　市、区县（自治县）人民政府应当加强新时代渝商培养，
加强工作
-/
def check_b9136bcbbbc2_39 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "新时代渝商培养"⟩
theorem rule_b9136bcbbbc2_39 (e : Evidence) :
    review check_b9136bcbbbc2_39 e = .missing ↔ gap check_b9136bcbbbc2_39 e :=
  gap_iff check_b9136bcbbbc2_39 e
example : tests check_b9136bcbbbc2_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第二十五条（节选）　市、区县（自治县）人民政府应当加强对人工影响天气工作的领导和协调。
加强工作
-/
def check_655ed2704514_25 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对人工影响天气工作的领导和协调"⟩
theorem rule_655ed2704514_25 (e : Evidence) :
    review check_655ed2704514_25 e = .missing ↔ gap check_655ed2704514_25 e :=
  gap_iff check_655ed2704514_25 e
example : tests check_655ed2704514_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第六条（节选）　船舶、浮动设施的所有人、经营人应当加强对船舶、浮动设施的安全管理，
加强工作
-/
def check_9ab1719119f5_6 : Rule := ⟨"船舶、浮动设施的所有人、经营人", .strengthen, "对船舶、浮动设施的安全管理"⟩
theorem rule_9ab1719119f5_6 (e : Evidence) :
    review check_9ab1719119f5_6 e = .missing ↔ gap check_9ab1719119f5_6 e :=
  gap_iff check_9ab1719119f5_6 e
example : tests check_9ab1719119f5_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第七条（节选）　管理机构应当加强对其所辖水域的交通安全监督管理；
加强工作
-/
def check_9ab1719119f5_7 : Rule := ⟨"管理机构", .strengthen, "对其所辖水域的交通安全监督管理"⟩
theorem rule_9ab1719119f5_7 (e : Evidence) :
    review check_9ab1719119f5_7 e = .missing ↔ gap check_9ab1719119f5_7 e :=
  gap_iff check_9ab1719119f5_7 e
example : tests check_9ab1719119f5_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第八条（节选）　市、区县（自治县）人民政府及公安、生态环境、交通、水利、农业农村、文化旅游、应急、体育等部门应当加强水域安全隐患排查整治，
加强工作
-/
def check_52985f94780a_8 : Rule := ⟨"市、区县（自治县）人民政府及公安、生态环境、交通、水利、农业农村、文化旅游、应急、体育等部门", .strengthen, "水域安全隐患排查整治"⟩
theorem rule_52985f94780a_8 (e : Evidence) :
    review check_52985f94780a_8 e = .missing ↔ gap check_52985f94780a_8 e :=
  gap_iff check_52985f94780a_8 e
example : tests check_52985f94780a_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第八条（节选）　市、区县（自治县）人民政府和有关部门应当加强长江干支流沿线地区区域协作，
加强工作
-/
def check_fe14586dbbc0_8 : Rule := ⟨"市、区县（自治县）人民政府和有关部门", .strengthen, "长江干支流沿线地区区域协作"⟩
theorem rule_fe14586dbbc0_8 (e : Evidence) :
    review check_fe14586dbbc0_8 e = .missing ↔ gap check_fe14586dbbc0_8 e :=
  gap_iff check_fe14586dbbc0_8 e
example : tests check_fe14586dbbc0_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第二十六条（节选）　市、区县（自治县）水行政主管部门应当加强对涉河建设项目施工过程的监督。
加强工作
-/
def check_d67616795869_26 : Rule := ⟨"市、区县（自治县）水行政主管部门", .strengthen, "对涉河建设项目施工过程的监督"⟩
theorem rule_d67616795869_26 (e : Evidence) :
    review check_d67616795869_26 e = .missing ↔ gap check_d67616795869_26 e :=
  gap_iff check_d67616795869_26 e
example : tests check_d67616795869_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第三条（节选）　市、区县（自治县）人民政府应当加强对测绘地理信息工作的领导，
加强工作
-/
def check_df27ece25c7e_3 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对测绘地理信息工作的领导"⟩
theorem rule_df27ece25c7e_3 (e : Evidence) :
    review check_df27ece25c7e_3 e = .missing ↔ gap check_df27ece25c7e_3 e :=
  gap_iff check_df27ece25c7e_3 e
example : tests check_df27ece25c7e_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第三十九条（节选）　市、区县（自治县）人民政府应当加强高层建筑消防安全管理，
加强工作
-/
def check_e044c29a15fc_39 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "高层建筑消防安全管理"⟩
theorem rule_e044c29a15fc_39 (e : Evidence) :
    review check_e044c29a15fc_39 e = .missing ↔ gap check_e044c29a15fc_39 e :=
  gap_iff check_e044c29a15fc_39 e
example : tests check_e044c29a15fc_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第六十一条（节选）　市、区县（自治县）人民政府应当加强对消防安全监督检查的统筹协调，
加强工作
-/
def check_e044c29a15fc_61 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对消防安全监督检查的统筹协调"⟩
theorem rule_e044c29a15fc_61 (e : Evidence) :
    review check_e044c29a15fc_61 e = .missing ↔ gap check_e044c29a15fc_61 e :=
  gap_iff check_e044c29a15fc_61 e
example : tests check_e044c29a15fc_61 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对特种设备安全工作的领导，
加强工作
-/
def check_27101f8a98b3_4 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对特种设备安全工作的领导"⟩
theorem rule_27101f8a98b3_4 (e : Evidence) :
    review check_27101f8a98b3_4 e = .missing ↔ gap check_27101f8a98b3_4 e :=
  gap_iff check_27101f8a98b3_4 e
example : tests check_27101f8a98b3_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第七条（节选）　特种设备安全监督管理部门、特种设备行业协会和特种设备生产、经营、使用单位应当加强特种设备安全知识普及和宣传教育，
加强工作
-/
def check_27101f8a98b3_7 : Rule := ⟨"特种设备安全监督管理部门、特种设备行业协会和特种设备生产、经营、使用单位", .strengthen, "特种设备安全知识普及和宣传教育"⟩
theorem rule_27101f8a98b3_7 (e : Evidence) :
    review check_27101f8a98b3_7 e = .missing ↔ gap check_27101f8a98b3_7 e :=
  gap_iff check_27101f8a98b3_7 e
example : tests check_27101f8a98b3_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强生态文明宣传教育工作，
加强工作
-/
def check_37dd5b3ab33a_4 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "生态文明宣传教育工作"⟩
theorem rule_37dd5b3ab33a_4 (e : Evidence) :
    review check_37dd5b3ab33a_4 e = .missing ↔ gap check_37dd5b3ab33a_4 e :=
  gap_iff check_37dd5b3ab33a_4 e
example : tests check_37dd5b3ab33a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第六十八条（节选）　区县（自治县）城市管理主管部门应当加强组织协调、业务指导和执法监督。
加强工作
-/
def check_087a2ec4ec71_68 : Rule := ⟨"区县（自治县）城市管理主管部门", .strengthen, "组织协调、业务指导和执法监督"⟩
theorem rule_087a2ec4ec71_68 (e : Evidence) :
    review check_087a2ec4ec71_68 e = .missing ↔ gap check_087a2ec4ec71_68 e :=
  gap_iff check_087a2ec4ec71_68 e
example : tests check_087a2ec4ec71_68 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第四条（节选）　国家机关、人民团体、基层群众性自治组织、企业事业单位、社会组织和其他组织应当加强法治宣传教育，
加强工作
-/
def check_1200e13e8daf_4 : Rule := ⟨"国家机关、人民团体、基层群众性自治组织、企业事业单位、社会组织和其他组织", .strengthen, "法治宣传教育"⟩
theorem rule_1200e13e8daf_4 (e : Evidence) :
    review check_1200e13e8daf_4 e = .missing ↔ gap check_1200e13e8daf_4 e :=
  gap_iff check_1200e13e8daf_4 e
example : tests check_1200e13e8daf_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对知识产权保护和促进工作的领导，
加强工作
-/
def check_cadb0a146849_4 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对知识产权保护和促进工作的领导"⟩
theorem rule_cadb0a146849_4 (e : Evidence) :
    review check_cadb0a146849_4 e = .missing ↔ gap check_cadb0a146849_4 e :=
  gap_iff check_cadb0a146849_4 e
example : tests check_cadb0a146849_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第三十一条（节选）　人民法院、人民检察院应当加强知识产权司法保护，
加强工作
-/
def check_cadb0a146849_31 : Rule := ⟨"人民法院、人民检察院", .strengthen, "知识产权司法保护"⟩
theorem rule_cadb0a146849_31 (e : Evidence) :
    review check_cadb0a146849_31 e = .missing ↔ gap check_cadb0a146849_31 e :=
  gap_iff check_cadb0a146849_31 e
example : tests check_cadb0a146849_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第四十一条（节选）　仲裁机构应当加强知识产权仲裁专业化建设，
加强工作
-/
def check_cadb0a146849_41 : Rule := ⟨"仲裁机构", .strengthen, "知识产权仲裁专业化建设"⟩
theorem rule_cadb0a146849_41 (e : Evidence) :
    review check_cadb0a146849_41 e = .missing ↔ gap check_cadb0a146849_41 e :=
  gap_iff check_cadb0a146849_41 e
example : tests check_cadb0a146849_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第十七条（节选）　区县（自治县）林业主管部门应当加强造林项目种苗质量监管。
加强工作
-/
def check_a6e075c21a58_17 : Rule := ⟨"区县（自治县）林业主管部门", .strengthen, "造林项目种苗质量监管"⟩
theorem rule_a6e075c21a58_17 (e : Evidence) :
    review check_a6e075c21a58_17 e = .missing ↔ gap check_a6e075c21a58_17 e :=
  gap_iff check_a6e075c21a58_17 e
example : tests check_a6e075c21a58_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第十五条（节选）　各级国家机关应当组织公务员参与科普活动，
组织活动
-/
def check_2d5068a3b091_15 : Rule := ⟨"各级国家机关", .organize, "公务员参与科普活动"⟩
theorem rule_2d5068a3b091_15 (e : Evidence) :
    review check_2d5068a3b091_15 e = .missing ↔ gap check_2d5068a3b091_15 e :=
  gap_iff check_2d5068a3b091_15 e
example : tests check_2d5068a3b091_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第十六条（节选）　影视生产、发行、放映机构应当加强科普影视作品的制作、发行和放映。
加强工作
-/
def check_2d5068a3b091_16 : Rule := ⟨"影视生产、发行、放映机构", .strengthen, "科普影视作品的制作、发行和放映"⟩
theorem rule_2d5068a3b091_16 (e : Evidence) :
    review check_2d5068a3b091_16 e = .missing ↔ gap check_2d5068a3b091_16 e :=
  gap_iff check_2d5068a3b091_16 e
example : tests check_2d5068a3b091_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第十四条（节选）　公安、司法行政等部门应当组织开展对羁押人员、社区矫正对象、戒毒人员等的心理疏导和干预。
组织开展活动
-/
def check_a2c7177e9fd0_14 : Rule := ⟨"公安、司法行政等部门", .organizeConduct, "对羁押人员、社区矫正对象、戒毒人员等的心理疏导和干预"⟩
theorem rule_a2c7177e9fd0_14 (e : Evidence) :
    review check_a2c7177e9fd0_14 e = .missing ↔ gap check_a2c7177e9fd0_14 e :=
  gap_iff check_a2c7177e9fd0_14 e
example : tests check_a2c7177e9fd0_14 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第十五条（节选）　红色资源工作部门应当加强对红色资源展陈规范化建设的指导，
加强工作
-/
def check_460a103c8bc2_15 : Rule := ⟨"红色资源工作部门", .strengthen, "对红色资源展陈规范化建设的指导"⟩
theorem rule_460a103c8bc2_15 (e : Evidence) :
    review check_460a103c8bc2_15 e = .missing ↔ gap check_460a103c8bc2_15 e :=
  gap_iff check_460a103c8bc2_15 e
example : tests check_460a103c8bc2_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第八条（节选）　市、区县（自治县）人民政府应当加强统计信息化建设，
加强工作
-/
def check_842985b7e795_8 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "统计信息化建设"⟩
theorem rule_842985b7e795_8 (e : Evidence) :
    review check_842985b7e795_8 e = .missing ↔ gap check_842985b7e795_8 e :=
  gap_iff check_842985b7e795_8 e
example : tests check_842985b7e795_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第十一条（节选）　市、区县（自治县）人民政府应当加强应对人口老龄化战略研究，
加强工作
-/
def check_829fc067c267_11 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "应对人口老龄化战略研究"⟩
theorem rule_829fc067c267_11 (e : Evidence) :
    review check_829fc067c267_11 e = .missing ↔ gap check_829fc067c267_11 e :=
  gap_iff check_829fc067c267_11 e
example : tests check_829fc067c267_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第六十四条（节选）　城市管理等部门应当加强公园、广场的建设和管理，
加强工作
-/
def check_829fc067c267_64 : Rule := ⟨"城市管理等部门", .strengthen, "公园、广场的建设和管理"⟩
theorem rule_829fc067c267_64 (e : Evidence) :
    review check_829fc067c267_64 e = .missing ↔ gap check_829fc067c267_64 e :=
  gap_iff check_829fc067c267_64 e
example : tests check_829fc067c267_64 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第八条（节选）　区县（自治县）人民政府应当组织水利、规划自然资源、住房城乡建设、林业、地震、应急管理等有关部门和乡镇人民政府、街道办事处，
组织活动
-/
def check_7204e72cd1df_8 : Rule := ⟨"区县（自治县）人民政府", .organize, "水利、规划自然资源、住房城乡建设、林业、地震、应急管理等有关部门和乡镇人民政府、街道办事处"⟩
theorem rule_7204e72cd1df_8 (e : Evidence) :
    review check_7204e72cd1df_8 e = .missing ↔ gap check_7204e72cd1df_8 e :=
  gap_iff check_7204e72cd1df_8 e
example : tests check_7204e72cd1df_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第四条（节选）　市、区县（自治县）人民政府应当加强对艾滋病防治工作的领导，
加强工作
-/
def check_bf2be12d91e4_4 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对艾滋病防治工作的领导"⟩
theorem rule_bf2be12d91e4_4 (e : Evidence) :
    review check_bf2be12d91e4_4 e = .missing ↔ gap check_bf2be12d91e4_4 e :=
  gap_iff check_bf2be12d91e4_4 e
example : tests check_bf2be12d91e4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第八条（节选）　市、区县（自治县）人民政府及其有关部门应当开展形式多样的节能宣传和教育，
开展活动
-/
def check_e23e4cd68bef_8 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", .conduct, "形式多样的节能宣传和教育"⟩
theorem rule_e23e4cd68bef_8 (e : Evidence) :
    review check_e23e4cd68bef_8 e = .missing ↔ gap check_e23e4cd68bef_8 e :=
  gap_iff check_e23e4cd68bef_8 e
example : tests check_e23e4cd68bef_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第二十二条（节选）　建筑工程的建设、设计、施工和监理单位应当加强节能管理，
加强工作
-/
def check_e23e4cd68bef_22 : Rule := ⟨"建筑工程的建设、设计、施工和监理单位", .strengthen, "节能管理"⟩
theorem rule_e23e4cd68bef_22 (e : Evidence) :
    review check_e23e4cd68bef_22 e = .missing ↔ gap check_e23e4cd68bef_22 e :=
  gap_iff check_e23e4cd68bef_22 e
example : tests check_e23e4cd68bef_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第二十七条（节选）　市、区县（自治县）城市照明等有关部门应当加强城市节约用电监督管理，
加强工作
-/
def check_e23e4cd68bef_27 : Rule := ⟨"市、区县（自治县）城市照明等有关部门", .strengthen, "城市节约用电监督管理"⟩
theorem rule_e23e4cd68bef_27 (e : Evidence) :
    review check_e23e4cd68bef_27 e = .missing ↔ gap check_e23e4cd68bef_27 e :=
  gap_iff check_e23e4cd68bef_27 e
example : tests check_e23e4cd68bef_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第三十三条（节选）　市、区县（自治县）人民政府和铁路运输企业应当加强铁路线路沿线巡查，
加强工作
-/
def check_a86ce9b2de09_33 : Rule := ⟨"市、区县（自治县）人民政府和铁路运输企业", .strengthen, "铁路线路沿线巡查"⟩
theorem rule_a86ce9b2de09_33 (e : Evidence) :
    review check_a86ce9b2de09_33 e = .missing ↔ gap check_a86ce9b2de09_33 e :=
  gap_iff check_a86ce9b2de09_33 e
example : tests check_a86ce9b2de09_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第二十条（节选）　市、区县（自治县）人民政府防汛抗旱指挥机构应当加强雨情、水情、墒情、工情等防汛抗旱信息的收集、分析，
加强工作
-/
def check_fc6ab9ce9327_20 : Rule := ⟨"市、区县（自治县）人民政府防汛抗旱指挥机构", .strengthen, "雨情、水情、墒情、工情等防汛抗旱信息的收集、分析"⟩
theorem rule_fc6ab9ce9327_20 (e : Evidence) :
    review check_fc6ab9ce9327_20 e = .missing ↔ gap check_fc6ab9ce9327_20 e :=
  gap_iff check_fc6ab9ce9327_20 e
example : tests check_fc6ab9ce9327_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第三十八条（节选）　相关管理部门应当加强对捐赠款物的管理。
加强工作
-/
def check_fc6ab9ce9327_38 : Rule := ⟨"相关管理部门", .strengthen, "对捐赠款物的管理"⟩
theorem rule_fc6ab9ce9327_38 (e : Evidence) :
    review check_fc6ab9ce9327_38 e = .missing ↔ gap check_fc6ab9ce9327_38 e :=
  gap_iff check_fc6ab9ce9327_38 e
example : tests check_fc6ab9ce9327_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第四十九条（节选）　市、区县（自治县）人民政府应当组织开展对洪旱灾害的预测、预警技术和发生规律以及应急处置等科学技术的研究，
组织开展活动
-/
def check_fc6ab9ce9327_49 : Rule := ⟨"市、区县（自治县）人民政府", .organizeConduct, "对洪旱灾害的预测、预警技术和发生规律以及应急处置等科学技术的研究"⟩
theorem rule_fc6ab9ce9327_49 (e : Evidence) :
    review check_fc6ab9ce9327_49 e = .missing ↔ gap check_fc6ab9ce9327_49 e :=
  gap_iff check_fc6ab9ce9327_49 e
example : tests check_fc6ab9ce9327_49 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第六条（节选）　市、区县（自治县）人民政府应当加强对青年创业促进工作的领导，
加强工作
-/
def check_ea51b41c1ea1_6 : Rule := ⟨"市、区县（自治县）人民政府", .strengthen, "对青年创业促进工作的领导"⟩
theorem rule_ea51b41c1ea1_6 (e : Evidence) :
    review check_ea51b41c1ea1_6 e = .missing ↔ gap check_ea51b41c1ea1_6 e :=
  gap_iff check_ea51b41c1ea1_6 e
example : tests check_ea51b41c1ea1_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第八条（节选）　市、区县（自治县）人民政府及其有关部门应当开展青年创业相关法律法规和政策宣传解读，
开展活动
-/
def check_ea51b41c1ea1_8 : Rule := ⟨"市、区县（自治县）人民政府及其有关部门", .conduct, "青年创业相关法律法规和政策宣传解读"⟩
theorem rule_ea51b41c1ea1_8 (e : Evidence) :
    review check_ea51b41c1ea1_8 e = .missing ↔ gap check_ea51b41c1ea1_8 e :=
  gap_iff check_ea51b41c1ea1_8 e
example : tests check_ea51b41c1ea1_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第二十六条（节选）　人力社保、商务等部门应当加强火锅产业从业人员的就业创业扶持，
加强工作
-/
def check_e17ec1af8ed5_26 : Rule := ⟨"人力社保、商务等部门", .strengthen, "火锅产业从业人员的就业创业扶持"⟩
theorem rule_e17ec1af8ed5_26 (e : Evidence) :
    review check_e17ec1af8ed5_26 e = .missing ↔ gap check_e17ec1af8ed5_26 e :=
  gap_iff check_e17ec1af8ed5_26 e
example : tests check_e17ec1af8ed5_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
