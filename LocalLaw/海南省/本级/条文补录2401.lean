import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第七条（节选）　受质询机关必须在主席团、主任会议决定的时间内答复。
通知告知要求
-/
def check_f3291d371061_7 : Rule := ⟨"受质询机关", none, "在主席团、主任会议决定的时间内", none, .notify, "答复", ""⟩
theorem rule_f3291d371061_7 (e : Evidence) :
    review check_f3291d371061_7 e = .missing ↔ gap check_f3291d371061_7 e :=
  gap_iff check_f3291d371061_7 e
example : tests check_f3291d371061_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第十七条（节选）　有关机关和组织应当将处理情况向省人大代表和省人大常委会反馈。
通知告知要求
-/
def check_fcd7e591397f_17 : Rule := ⟨"有关机关和组织", none, "将处理情况向省人大代表和省人大常委会", none, .notify, "反馈", ""⟩
theorem rule_fcd7e591397f_17 (e : Evidence) :
    review check_fcd7e591397f_17 e = .missing ↔ gap check_fcd7e591397f_17 e :=
  gap_iff check_fcd7e591397f_17 e
example : tests check_fcd7e591397f_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第三十一条（节选）　有关机关应当在收到审议意见之日起三个月内向常务委员会提交研究处理情况的报告。
报告报送要求
-/
def check_03894ebd38e9_31 : Rule := ⟨"有关机关", none, "在收到审议意见之日起三个月内向常务委员会提交研究处理情况的", none, .report, "报告", ""⟩
theorem rule_03894ebd38e9_31 (e : Evidence) :
    review check_03894ebd38e9_31 e = .missing ↔ gap check_03894ebd38e9_31 e :=
  gap_iff check_03894ebd38e9_31 e
example : tests check_03894ebd38e9_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第十四条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_0b5ffb63b6d9_14 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_0b5ffb63b6d9_14 (e : Evidence) :
    review check_0b5ffb63b6d9_14 e = .missing ↔ gap check_0b5ffb63b6d9_14 e :=
  gap_iff check_0b5ffb63b6d9_14 e
example : tests check_0b5ffb63b6d9_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第三十二条（节选）　财政经济委员会提出的初步审查意见和省人民政府有关主管部门的处理情况报告应当印发省人民代表大会代表。
文件送达要求
-/
def check_0b5ffb63b6d9_32 : Rule := ⟨"财政经济委员会提出的初步审查意见和省人民政府有关主管部门的处理情况报告", none, "", none, .deliver, "印发", "省人民代表大会代表"⟩
theorem rule_0b5ffb63b6d9_32 (e : Evidence) :
    review check_0b5ffb63b6d9_32 e = .missing ↔ gap check_0b5ffb63b6d9_32 e :=
  gap_iff check_0b5ffb63b6d9_32 e
example : tests check_0b5ffb63b6d9_32 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第四十六条（节选）　代表在会议期间提出的询问，有关机关应当在会议期间作出答复。
通知告知要求
-/
def check_0b5ffb63b6d9_46 : Rule := ⟨"代表在会议期间提出的询问，有关机关", none, "在会议期间作出", none, .notify, "答复", ""⟩
theorem rule_0b5ffb63b6d9_46 (e : Evidence) :
    review check_0b5ffb63b6d9_46 e = .missing ↔ gap check_0b5ffb63b6d9_46 e :=
  gap_iff check_0b5ffb63b6d9_46 e
example : tests check_0b5ffb63b6d9_46 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第十三条（节选）　政府有关监督管理部门应当将行政许可、行政处罚、行政强制措施的决定以及执法监督检查的有关情况向相关监督管理部门通报，
通知告知要求
-/
def check_a1b660aa61e4_13 : Rule := ⟨"政府有关监督管理部门", none, "将行政许可、行政处罚、行政强制措施的决定以及执法监督检查的有关情况向相关监督管理部门", none, .notify, "通报", ""⟩
theorem rule_a1b660aa61e4_13 (e : Evidence) :
    review check_a1b660aa61e4_13 e = .missing ↔ gap check_a1b660aa61e4_13 e :=
  gap_iff check_a1b660aa61e4_13 e
example : tests check_a1b660aa61e4_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第十三条（节选）　向省外提供本省特有的农作物种质资源，应当向所在地的市、县、自治县人民政府农业农村主管部门备案。
登记备案要求
-/
def check_d9e6a14006ed_13 : Rule := ⟨"向省外提供本省特有的农作物种质资源，", none, "向所在地的市、县、自治县人民政府农业农村主管部门", none, .register, "备案", ""⟩
theorem rule_d9e6a14006ed_13 (e : Evidence) :
    review check_d9e6a14006ed_13 e = .missing ↔ gap check_d9e6a14006ed_13 e :=
  gap_iff check_d9e6a14006ed_13 e
example : tests check_d9e6a14006ed_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第三十五条（节选）　法制工作机构应当将审查落实情况向人大常委会主任会议报告。
报告报送要求
-/
def check_df5c3177541b_35 : Rule := ⟨"法制工作机构", none, "将审查落实情况向人大常委会主任会议", none, .report, "报告", ""⟩
theorem rule_df5c3177541b_35 (e : Evidence) :
    review check_df5c3177541b_35 e = .missing ↔ gap check_df5c3177541b_35 e :=
  gap_iff check_df5c3177541b_35 e
example : tests check_df5c3177541b_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第十五条（节选）　地方志书、地方综合年鉴出版后3个月内，编纂单位应当向上一级人民政府地方志工作机构报送样书和电子文本备案。
报告报送要求
-/
def check_2cb58eb95cb1_15 : Rule := ⟨"地方志书、地方综合年鉴出版后3个月内，编纂单位", none, "向上一级人民政府地方志工作机构", none, .report, "报送", "样书和电子文本备案"⟩
theorem rule_2cb58eb95cb1_15 (e : Evidence) :
    review check_2cb58eb95cb1_15 e = .missing ↔ gap check_2cb58eb95cb1_15 e :=
  gap_iff check_2cb58eb95cb1_15 e
example : tests check_2cb58eb95cb1_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第八条（节选）　地方大气环境质量标准和污染物排放标准应当报国务院生态环境主管部门备案。
登记备案要求
-/
def check_2d7c3fc23df0_8 : Rule := ⟨"地方大气环境质量标准和污染物排放标准", none, "报国务院生态环境主管部门", none, .register, "备案", ""⟩
theorem rule_2d7c3fc23df0_8 (e : Evidence) :
    review check_2d7c3fc23df0_8 e = .missing ↔ gap check_2d7c3fc23df0_8 e :=
  gap_iff check_2d7c3fc23df0_8 e
example : tests check_2d7c3fc23df0_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第十六条（节选）　家庭承包合同应当载明享有土地承包经营权的家庭成员姓名。
登记备案要求
-/
def check_12f4262db827_16 : Rule := ⟨"家庭承包合同", none, "", none, .register, "载明", "享有土地承包经营权的家庭成员姓名"⟩
theorem rule_12f4262db827_16 (e : Evidence) :
    review check_12f4262db827_16 e = .missing ↔ gap check_12f4262db827_16 e :=
  gap_iff check_12f4262db827_16 e
example : tests check_12f4262db827_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第二十一条（节选）　志愿服务活动的组织者应当对志愿者从事志愿服务活动的情况进行记录。
登记备案要求
-/
def check_6f1dcee04ca7_21 : Rule := ⟨"志愿服务活动的组织者", none, "对志愿者从事志愿服务活动的情况", some "进行", .register, "记录", ""⟩
theorem rule_6f1dcee04ca7_21 (e : Evidence) :
    review check_6f1dcee04ca7_21 e = .missing ↔ gap check_6f1dcee04ca7_21 e :=
  gap_iff check_6f1dcee04ca7_21 e
example : tests check_6f1dcee04ca7_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第十九条（节选）　住房和城乡建设部门应当将无障碍住房信息在保障性住房选房清单中标示注明。
登记备案要求
-/
def check_a5a87b670d7f_19 : Rule := ⟨"住房和城乡建设部门", none, "将无障碍住房信息在保障性住房选房清单中标示", none, .register, "注明", ""⟩
theorem rule_a5a87b670d7f_19 (e : Evidence) :
    review check_a5a87b670d7f_19 e = .missing ↔ gap check_a5a87b670d7f_19 e :=
  gap_iff check_a5a87b670d7f_19 e
example : tests check_a5a87b670d7f_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第七条（节选）　审计结果应当在选举日的五日前张榜公布。
公示公开要求
-/
def check_95be9d924bec_7 : Rule := ⟨"审计结果", none, "在选举日的五日前张榜", none, .publish, "公布", ""⟩
theorem rule_95be9d924bec_7 (e : Evidence) :
    review check_95be9d924bec_7 e = .missing ↔ gap check_95be9d924bec_7 e :=
  gap_iff check_95be9d924bec_7 e
example : tests check_95be9d924bec_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第十七条（节选）　从本省以外属于同一适宜生态区的地域引种林木良种的，引种者应当将引种的品种和区域报省人民政府林业主管部门备案。
登记备案要求
-/
def check_b74b4ce88ee8_17 : Rule := ⟨"从本省以外属于同一适宜生态区的地域引种林木良种的，引种者", none, "将引种的品种和区域报省人民政府林业主管部门", none, .register, "备案", ""⟩
theorem rule_b74b4ce88ee8_17 (e : Evidence) :
    review check_b74b4ce88ee8_17 e = .missing ↔ gap check_b74b4ce88ee8_17 e :=
  gap_iff check_b74b4ce88ee8_17 e
example : tests check_b74b4ce88ee8_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第七条（节选）　单位档案馆的设置，应当报所在地县级以上档案主管部门备案。
登记备案要求
-/
def check_68bc4ca3ed03_7 : Rule := ⟨"单位档案馆的设置，", none, "报所在地县级以上档案主管部门", none, .register, "备案", ""⟩
theorem rule_68bc4ca3ed03_7 (e : Evidence) :
    review check_68bc4ca3ed03_7 e = .missing ↔ gap check_68bc4ca3ed03_7 e :=
  gap_iff check_68bc4ca3ed03_7 e
example : tests check_68bc4ca3ed03_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第二十五条（节选）　农业承包经营合同应当载明承包方对永久基本农田的保护责任。
登记备案要求
-/
def check_64607af8c7d6_25 : Rule := ⟨"农业承包经营合同", none, "", none, .register, "载明", "承包方对永久基本农田的保护责任"⟩
theorem rule_64607af8c7d6_25 (e : Evidence) :
    review check_64607af8c7d6_25 e = .missing ↔ gap check_64607af8c7d6_25 e :=
  gap_iff check_64607af8c7d6_25 e
example : tests check_64607af8c7d6_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第十八条（节选）　采运管理单应当载明砂石来源、运输、过驳、堆存、审核等信息，
登记备案要求
-/
def check_b021d08ccdaf_18 : Rule := ⟨"采运管理单", none, "", none, .register, "载明", "砂石来源、运输、过驳、堆存、审核等信息"⟩
theorem rule_b021d08ccdaf_18 (e : Evidence) :
    review check_b021d08ccdaf_18 e = .missing ↔ gap check_b021d08ccdaf_18 e :=
  gap_iff check_b021d08ccdaf_18 e
example : tests check_b021d08ccdaf_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第九条（节选）　省级业务主管部门应当公布本领域同一行政检查主体对同一企业实施行政检查的年度频次上限。
公示公开要求
-/
def check_ea681ae97780_9 : Rule := ⟨"省级业务主管部门", none, "", none, .publish, "公布", "本领域同一行政检查主体对同一企业实施行政检查的年度频次上限"⟩
theorem rule_ea681ae97780_9 (e : Evidence) :
    review check_ea681ae97780_9 e = .missing ↔ gap check_ea681ae97780_9 e :=
  gap_iff check_ea681ae97780_9 e
example : tests check_ea681ae97780_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第二十五条（节选）　从事船舶甲醇、液化天然气、氢等清洁燃料以及油料供应作业的单位，应当按照规定向海事管理机构备案。
登记备案要求
-/
def check_3ea86ae5dc84_25 : Rule := ⟨"从事船舶甲醇、液化天然气、氢等清洁燃料以及油料供应作业的单位，", none, "按照规定向海事管理机构", none, .register, "备案", ""⟩
theorem rule_3ea86ae5dc84_25 (e : Evidence) :
    review check_3ea86ae5dc84_25 e = .missing ↔ gap check_3ea86ae5dc84_25 e :=
  gap_iff check_3ea86ae5dc84_25 e
example : tests check_3ea86ae5dc84_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第三十二条（节选）　联络机构应当向海南海事管理机构和省人民政府交通运输主管部门备案。
登记备案要求
-/
def check_b4a055744cc3_32 : Rule := ⟨"联络机构", none, "向海南海事管理机构和省人民政府交通运输主管部门", none, .register, "备案", ""⟩
theorem rule_b4a055744cc3_32 (e : Evidence) :
    review check_b4a055744cc3_32 e = .missing ↔ gap check_b4a055744cc3_32 e :=
  gap_iff check_b4a055744cc3_32 e
example : tests check_b4a055744cc3_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
