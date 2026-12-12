import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第四十二条（节选）　国有专利资产占有单位发生合并、分立、上市、改制、清算、投资、转让、置换、拍卖、偿还债务等经济行为，涉及专利资产作价的，应当按照国有资产管理的有关规定进行专利资产评估和备案。
依指定依据办理
-/
def check_51601a62dbff_42 : Rule := ⟨.basis, "国有专利资产占有单位发生合并、分立、上市、改制、清算、投资、转让、置换、拍卖、偿还债务等经济行为，涉及专利资产作价的，", "按照国有资产管理的有关规定", "进行专利资产评估和备案"⟩
theorem rule_51601a62dbff_42 (e : Evidence) :
    review check_51601a62dbff_42 e = .complete ↔ fulfilled check_51601a62dbff_42 e :=
  complete_iff check_51601a62dbff_42 e
example : tests check_51601a62dbff_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第二十二条（节选）　对在义务植树工作中成绩突出的单位和个人，应当按照国家有关规定予以表彰奖励；
依指定依据办理
-/
def check_2893ef6bba5b_22 : Rule := ⟨.basis, "对在义务植树工作中成绩突出的单位和个人，", "按照国家有关规定", "予以表彰奖励"⟩
theorem rule_2893ef6bba5b_22 (e : Evidence) :
    review check_2893ef6bba5b_22 e = .complete ↔ fulfilled check_2893ef6bba5b_22 e :=
  complete_iff check_2893ef6bba5b_22 e
example : tests check_2893ef6bba5b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第二十八条（节选）　乡、民族乡、镇人民代表大会代表应当定期向原选区选民报告履职情况，
周期办理
-/
def check_4e7888ee4e7a_28 : Rule := ⟨.period, "乡、民族乡、镇人民代表大会代表", "定期", "向原选区选民报告履职情况"⟩
theorem rule_4e7888ee4e7a_28 (e : Evidence) :
    review check_4e7888ee4e7a_28 e = .complete ↔ fulfilled check_4e7888ee4e7a_28 e :=
  complete_iff check_4e7888ee4e7a_28 e
example : tests check_4e7888ee4e7a_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第十八条（节选）　人力资源服务机构在职业介绍活动中，应当如实向用人单位和求职者介绍相关情况，
如实提供
-/
def check_2b19ec6605ac_18 : Rule := ⟨.truthful, "人力资源服务机构在职业介绍活动中，", "如实", "向用人单位和求职者介绍相关情况"⟩
theorem rule_2b19ec6605ac_18 (e : Evidence) :
    review check_2b19ec6605ac_18 e = .complete ↔ fulfilled check_2b19ec6605ac_18 e :=
  complete_iff check_2b19ec6605ac_18 e
example : tests check_2b19ec6605ac_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第二十一条（节选）　用人单位招聘人员，应当如实公布单位基本情况、拟招聘人员的条件、数量、岗位、薪酬及社会保障等信息。
如实提供
-/
def check_2b19ec6605ac_21 : Rule := ⟨.truthful, "用人单位招聘人员，", "如实", "公布单位基本情况、拟招聘人员的条件、数量、岗位、薪酬及社会保障等信息"⟩
theorem rule_2b19ec6605ac_21 (e : Evidence) :
    review check_2b19ec6605ac_21 e = .complete ↔ fulfilled check_2b19ec6605ac_21 e :=
  complete_iff check_2b19ec6605ac_21 e
example : tests check_2b19ec6605ac_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第三十一条（节选）　对能够及时解决的,应当及时予以解决；
及时办理
-/
def check_50fde4d989b9_31 : Rule := ⟨.time, "对能够及时解决的,", "及时", "予以解决"⟩
theorem rule_50fde4d989b9_31 (e : Evidence) :
    review check_50fde4d989b9_31 e = .complete ↔ fulfilled check_50fde4d989b9_31 e :=
  complete_iff check_50fde4d989b9_31 e
example : tests check_50fde4d989b9_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第十一条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，小组召集人应当及时向常务委员会秘书长报告。
及时办理
-/
def check_8e9648ee3ad4_11 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，小组召集人", "及时", "向常务委员会秘书长报告"⟩
theorem rule_8e9648ee3ad4_11 (e : Evidence) :
    review check_8e9648ee3ad4_11 e = .complete ↔ fulfilled check_8e9648ee3ad4_11 e :=
  complete_iff check_8e9648ee3ad4_11 e
example : tests check_8e9648ee3ad4_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第三十四条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_8e9648ee3ad4_34 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_8e9648ee3ad4_34 (e : Evidence) :
    review check_8e9648ee3ad4_34 e = .complete ↔ fulfilled check_8e9648ee3ad4_34 e :=
  complete_iff check_8e9648ee3ad4_34 e
example : tests check_8e9648ee3ad4_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第四十二条（节选）　常务委员会组成人员和列席常务委员会的人员在会议上的发言，常务委员会办事机构应当及时准确编印会议简报并整理归档，
及时办理
-/
def check_8e9648ee3ad4_42 : Rule := ⟨.time, "常务委员会组成人员和列席常务委员会的人员在会议上的发言，常务委员会办事机构", "及时", "准确编印会议简报并整理归档"⟩
theorem rule_8e9648ee3ad4_42 (e : Evidence) :
    review check_8e9648ee3ad4_42 e = .complete ↔ fulfilled check_8e9648ee3ad4_42 e :=
  complete_iff check_8e9648ee3ad4_42 e
example : tests check_8e9648ee3ad4_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第七十六条（节选）　省人民代表大会通过的地方性法规、决议、决定和发布的公告，以及法规草案的说明、审议结果报告等，应当及时在省人民代表大会常务委员会公报、省人民代表大会常务委员会网站以及本行政区域范围内发行的报纸上刊载。
及时办理
-/
def check_98c09cfc92aa_76 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、决议、决定和发布的公告，以及法规草案的说明、审议结果报告等，", "及时", "在省人民代表大会常务委员会公报、省人民代表大会常务委员会网站以及本行政区域范围内发行的报纸上刊载"⟩
theorem rule_98c09cfc92aa_76 (e : Evidence) :
    review check_98c09cfc92aa_76 e = .complete ↔ fulfilled check_98c09cfc92aa_76 e :=
  complete_iff check_98c09cfc92aa_76 e
example : tests check_98c09cfc92aa_76 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第十七条（节选）　建设人民防空工程和开发利用人民防空工程及设备、设施，有关部门应当按照国家和省的有关规定给予优惠。
依指定依据办理
-/
def check_73200ebca73d_17 : Rule := ⟨.basis, "建设人民防空工程和开发利用人民防空工程及设备、设施，有关部门", "按照国家和省的有关规定", "给予优惠"⟩
theorem rule_73200ebca73d_17 (e : Evidence) :
    review check_73200ebca73d_17 e = .complete ↔ fulfilled check_73200ebca73d_17 e :=
  complete_iff check_73200ebca73d_17 e
example : tests check_73200ebca73d_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第二十五条（节选）　企业法定代表人应当定期向职工代表大会或者全体职工报告集体合同的履行情况。
周期办理
-/
def check_6b718a41a3f5_25 : Rule := ⟨.period, "企业法定代表人", "定期", "向职工代表大会或者全体职工报告集体合同的履行情况"⟩
theorem rule_6b718a41a3f5_25 (e : Evidence) :
    review check_6b718a41a3f5_25 e = .complete ↔ fulfilled check_6b718a41a3f5_25 e :=
  complete_iff check_6b718a41a3f5_25 e
example : tests check_6b718a41a3f5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第四十三条（节选）　省政务服务中心应当定期对部门政务服务事项办理和系统融通的成效进行评估，
周期办理
-/
def check_dfdc5c01499e_43 : Rule := ⟨.period, "省政务服务中心", "定期", "对部门政务服务事项办理和系统融通的成效进行评估"⟩
theorem rule_dfdc5c01499e_43 (e : Evidence) :
    review check_dfdc5c01499e_43 e = .complete ↔ fulfilled check_dfdc5c01499e_43 e :=
  complete_iff check_dfdc5c01499e_43 e
example : tests check_dfdc5c01499e_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第四十九条（节选）　公共体育场地设施应当按照国家和省的有关规定向公众免费或者低收费开放，
依指定依据办理
-/
def check_c455b91e5b79_49 : Rule := ⟨.basis, "公共体育场地设施", "按照国家和省的有关规定", "向公众免费或者低收费开放"⟩
theorem rule_c455b91e5b79_49 (e : Evidence) :
    review check_c455b91e5b79_49 e = .complete ↔ fulfilled check_c455b91e5b79_49 e :=
  complete_iff check_c455b91e5b79_49 e
example : tests check_c455b91e5b79_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第二十七条（节选）　县级以上人民政府卫生行政部门接到有关保健用品的投诉、举报，应当及时依法处理。
及时办理
-/
def check_a61d605622df_27 : Rule := ⟨.time, "县级以上人民政府卫生行政部门接到有关保健用品的投诉、举报，", "及时", "依法处理"⟩
theorem rule_a61d605622df_27 (e : Evidence) :
    review check_a61d605622df_27 e = .complete ↔ fulfilled check_a61d605622df_27 e :=
  complete_iff check_a61d605622df_27 e
example : tests check_a61d605622df_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第二十条（节选）　信息基础设施运营者应当按照国家有关规定承担农村信息普遍服务义务，
依指定依据办理
-/
def check_ab2b47c563df_20 : Rule := ⟨.basis, "信息基础设施运营者", "按照国家有关规定", "承担农村信息普遍服务义务"⟩
theorem rule_ab2b47c563df_20 (e : Evidence) :
    review check_ab2b47c563df_20 e = .complete ↔ fulfilled check_ab2b47c563df_20 e :=
  complete_iff check_ab2b47c563df_20 e
example : tests check_ab2b47c563df_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第十九条（节选）　公共图书馆的设立、变更、终止应当按照有关法律、法规规定办理登记手续。
依指定依据办理
-/
def check_3b1abaed1961_19 : Rule := ⟨.basis, "公共图书馆的设立、变更、终止", "按照有关法律、法规规定", "办理登记手续"⟩
theorem rule_3b1abaed1961_19 (e : Evidence) :
    review check_3b1abaed1961_19 e = .complete ↔ fulfilled check_3b1abaed1961_19 e :=
  complete_iff check_3b1abaed1961_19 e
example : tests check_3b1abaed1961_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第二十八条（节选）　县级公共图书馆、文化馆应当按照有关规定建立总分馆制，
依指定依据办理
-/
def check_9e8339ab0789_28 : Rule := ⟨.basis, "县级公共图书馆、文化馆", "按照有关规定", "建立总分馆制"⟩
theorem rule_9e8339ab0789_28 (e : Evidence) :
    review check_9e8339ab0789_28 e = .complete ↔ fulfilled check_9e8339ab0789_28 e :=
  complete_iff check_9e8339ab0789_28 e
example : tests check_9e8339ab0789_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第十二条（节选）　辅警在人民警察的指挥或者带领下，协助开展与执法有关的辅助性工作时，应当按照国家规定进行全程录音录像。
依指定依据办理
-/
def check_0eed7c43ff5b_12 : Rule := ⟨.basis, "辅警在人民警察的指挥或者带领下，协助开展与执法有关的辅助性工作时，", "按照国家规定", "进行全程录音录像"⟩
theorem rule_0eed7c43ff5b_12 (e : Evidence) :
    review check_0eed7c43ff5b_12 e = .complete ↔ fulfilled check_0eed7c43ff5b_12 e :=
  complete_iff check_0eed7c43ff5b_12 e
example : tests check_0eed7c43ff5b_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第三十八条（节选）　省人民政府公安机关应当会同人力资源社会保障、财政等部门制定辅警薪酬待遇制度。
会同办理
-/
def check_0eed7c43ff5b_38 : Rule := ⟨.joint, "省人民政府公安机关", "会同人力资源社会保障、财政等部门", "制定辅警薪酬待遇制度"⟩
theorem rule_0eed7c43ff5b_38 (e : Evidence) :
    review check_0eed7c43ff5b_38 e = .complete ↔ fulfilled check_0eed7c43ff5b_38 e :=
  complete_iff check_0eed7c43ff5b_38 e
example : tests check_0eed7c43ff5b_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第三十四条（节选）　公证机构办理公证事务，应当按照司法部、财政部、国家物价局和本省规定的标准收取公证费。
依指定依据办理
-/
def check_a9b8c7ab3dbf_34 : Rule := ⟨.basis, "公证机构办理公证事务，", "按照司法部、财政部、国家物价局和本省规定的标准", "收取公证费"⟩
theorem rule_a9b8c7ab3dbf_34 (e : Evidence) :
    review check_a9b8c7ab3dbf_34 e = .complete ↔ fulfilled check_a9b8c7ab3dbf_34 e :=
  complete_iff check_a9b8c7ab3dbf_34 e
example : tests check_a9b8c7ab3dbf_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第四十条（节选）　公证机构出具错证、假证，给公民、法人或者其他组织造成直接经济损失的，应当依照国家有关规定进行赔偿。
依指定依据办理
-/
def check_a9b8c7ab3dbf_40 : Rule := ⟨.basis, "公证机构出具错证、假证，给公民、法人或者其他组织造成直接经济损失的，", "依照国家有关规定", "进行赔偿"⟩
theorem rule_a9b8c7ab3dbf_40 (e : Evidence) :
    review check_a9b8c7ab3dbf_40 e = .complete ↔ fulfilled check_a9b8c7ab3dbf_40 e :=
  complete_iff check_a9b8c7ab3dbf_40 e
example : tests check_a9b8c7ab3dbf_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第二十一条（节选）　公路管理机构、公路经营者应当向社会公示公路养护作业路段及养护作业期间的公路通行信息。
社会公开
-/
def check_fe13ece2359a_21 : Rule := ⟨.publicNotice, "公路管理机构、公路经营者", "向社会", "公示公路养护作业路段及养护作业期间的公路通行信息"⟩
theorem rule_fe13ece2359a_21 (e : Evidence) :
    review check_fe13ece2359a_21 e = .complete ↔ fulfilled check_fe13ece2359a_21 e :=
  complete_iff check_fe13ece2359a_21 e
example : tests check_fe13ece2359a_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第二十四条（节选）　公路管理机构、公路经营者应当定期对公路、公路桥梁、公路隧道进行检测和评定，
周期办理
-/
def check_fe13ece2359a_24 : Rule := ⟨.period, "公路管理机构、公路经营者", "定期", "对公路、公路桥梁、公路隧道进行检测和评定"⟩
theorem rule_fe13ece2359a_24 (e : Evidence) :
    review check_fe13ece2359a_24 e = .complete ↔ fulfilled check_fe13ece2359a_24 e :=
  complete_iff check_fe13ece2359a_24 e
example : tests check_fe13ece2359a_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第三十条（节选）　发生交通事故造成公路、公路附属设施损坏的，公安机关交通管理部门、公路管理机构巡查发现或者接到报告后应当及时赶到事故现场，
及时办理
-/
def check_fe13ece2359a_30 : Rule := ⟨.time, "发生交通事故造成公路、公路附属设施损坏的，公安机关交通管理部门、公路管理机构巡查发现或者接到报告后", "及时", "赶到事故现场"⟩
theorem rule_fe13ece2359a_30 (e : Evidence) :
    review check_fe13ece2359a_30 e = .complete ↔ fulfilled check_fe13ece2359a_30 e :=
  complete_iff check_fe13ece2359a_30 e
example : tests check_fe13ece2359a_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第二十七条（节选）　农业机械化主管部门接到农业机械事故报告后，应当立即派员赶赴现场，
立即办理
-/
def check_ab3ae86e2ad9_27 : Rule := ⟨.time, "农业机械化主管部门接到农业机械事故报告后，", "立即", "派员赶赴现场"⟩
theorem rule_ab3ae86e2ad9_27 (e : Evidence) :
    review check_ab3ae86e2ad9_27 e = .complete ↔ fulfilled check_ab3ae86e2ad9_27 e :=
  complete_iff check_ab3ae86e2ad9_27 e
example : tests check_ab3ae86e2ad9_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第十三条（节选）　因发生事故或者突发事件，造成或者可能造成农产品产地污染的单位和个人，应当及时采取控制措施，
及时办理
-/
def check_3e277fbdb6ae_13 : Rule := ⟨.time, "因发生事故或者突发事件，造成或者可能造成农产品产地污染的单位和个人，", "及时", "采取控制措施"⟩
theorem rule_3e277fbdb6ae_13 (e : Evidence) :
    review check_3e277fbdb6ae_13 e = .complete ↔ fulfilled check_3e277fbdb6ae_13 e :=
  complete_iff check_3e277fbdb6ae_13 e
example : tests check_3e277fbdb6ae_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第六条（节选）　市州、县级人民政府水行政主管部门应当会同卫生健康、生态环境、自然资源、农业农村等有关部门建立健全农村供水应急管理制度，
会同办理
-/
def check_3d1bfafba0a0_6 : Rule := ⟨.joint, "市州、县级人民政府水行政主管部门", "会同卫生健康、生态环境、自然资源、农业农村等有关部门", "建立健全农村供水应急管理制度"⟩
theorem rule_3d1bfafba0a0_6 (e : Evidence) :
    review check_3d1bfafba0a0_6 e = .complete ↔ fulfilled check_3d1bfafba0a0_6 e :=
  complete_iff check_3d1bfafba0a0_6 e
example : tests check_3d1bfafba0a0_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第三十四条（节选）　使用农村供水工程供应的水，应当按照国家规定实行有偿使用制度。
依指定依据办理
-/
def check_3d1bfafba0a0_34 : Rule := ⟨.basis, "使用农村供水工程供应的水，", "按照国家规定", "实行有偿使用制度"⟩
theorem rule_3d1bfafba0a0_34 (e : Evidence) :
    review check_3d1bfafba0a0_34 e = .complete ↔ fulfilled check_3d1bfafba0a0_34 e :=
  complete_iff check_3d1bfafba0a0_34 e
example : tests check_3d1bfafba0a0_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第十八条（节选）　涉及实行许可证管理的捐赠物资，受赠人应当按照国家规定办理许可证申领手续。
依指定依据办理
-/
def check_003ff34e21d9_18 : Rule := ⟨.basis, "涉及实行许可证管理的捐赠物资，受赠人", "按照国家规定", "办理许可证申领手续"⟩
theorem rule_003ff34e21d9_18 (e : Evidence) :
    review check_003ff34e21d9_18 e = .complete ↔ fulfilled check_003ff34e21d9_18 e :=
  complete_iff check_003ff34e21d9_18 e
example : tests check_003ff34e21d9_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第十九条（节选）　监督检查部门调查涉嫌不正当竞争行为时，被调查的经营者、利害关系人、其他有关单位和个人应当如实提供有关资料或者情况，
如实提供
-/
def check_023d3308a771_19 : Rule := ⟨.truthful, "监督检查部门调查涉嫌不正当竞争行为时，被调查的经营者、利害关系人、其他有关单位和个人", "如实", "提供有关资料或者情况"⟩
theorem rule_023d3308a771_19 (e : Evidence) :
    review check_023d3308a771_19 e = .complete ↔ fulfilled check_023d3308a771_19 e :=
  complete_iff check_023d3308a771_19 e
example : tests check_023d3308a771_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第二十三条（节选）　学校、村（居）民委员会和妇联等社会组织及其工作人员发现无民事行为能力人、限制民事行为能力人以及未达到法定结婚年龄的人，遭受强迫婚嫁等以暴力行为干涉婚姻自由的，应当及时向公安机关报案，
及时办理
-/
def check_3bca8d2c5830_23 : Rule := ⟨.time, "学校、村（居）民委员会和妇联等社会组织及其工作人员发现无民事行为能力人、限制民事行为能力人以及未达到法定结婚年龄的人，遭受强迫婚嫁等以暴力行为干涉婚姻自由的，", "及时", "向公安机关报案"⟩
theorem rule_3bca8d2c5830_23 (e : Evidence) :
    review check_3bca8d2c5830_23 e = .complete ↔ fulfilled check_3bca8d2c5830_23 e :=
  complete_iff check_3bca8d2c5830_23 e
example : tests check_3bca8d2c5830_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第二十七条（节选）　查访、回访中发现加害人再次实施家庭暴力的，应当及时反馈公安机关，
及时办理
-/
def check_3bca8d2c5830_27 : Rule := ⟨.time, "查访、回访中发现加害人再次实施家庭暴力的，", "及时", "反馈公安机关"⟩
theorem rule_3bca8d2c5830_27 (e : Evidence) :
    review check_3bca8d2c5830_27 e = .complete ↔ fulfilled check_3bca8d2c5830_27 e :=
  complete_iff check_3bca8d2c5830_27 e
example : tests check_3bca8d2c5830_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第二十九条（节选）　没有国家标准、行业标准和技术规范，需要采用专业领域多数专家认可的技术方法的，实施鉴定前应当书面告知委托人相关原理、风险等情况，
书面方式
-/
def check_7c4598d5db53_29 : Rule := ⟨.written, "没有国家标准、行业标准和技术规范，需要采用专业领域多数专家认可的技术方法的，实施鉴定前", "书面", "告知委托人相关原理、风险等情况"⟩
theorem rule_7c4598d5db53_29 (e : Evidence) :
    review check_7c4598d5db53_29 e = .complete ↔ fulfilled check_7c4598d5db53_29 e :=
  complete_iff check_7c4598d5db53_29 e
example : tests check_7c4598d5db53_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第四十二条（节选）　年度国家司法鉴定人和司法鉴定机构名册编制完成后，发生司法鉴定人或者司法鉴定机构新增、变更、撤销、注销等情形的，省人民政府司法行政部门应当及时公告并更新电子版名册。
及时办理
-/
def check_7c4598d5db53_42 : Rule := ⟨.time, "年度国家司法鉴定人和司法鉴定机构名册编制完成后，发生司法鉴定人或者司法鉴定机构新增、变更、撤销、注销等情形的，省人民政府司法行政部门", "及时", "公告并更新电子版名册"⟩
theorem rule_7c4598d5db53_42 (e : Evidence) :
    review check_7c4598d5db53_42 e = .complete ↔ fulfilled check_7c4598d5db53_42 e :=
  complete_iff check_7c4598d5db53_42 e
example : tests check_7c4598d5db53_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第六条（节选）　少数民族代表的比例应当按照法律规定予以保证。
依指定依据办理
-/
def check_e5d95655f0a8_6 : Rule := ⟨.basis, "少数民族代表的比例", "按照法律规定", "予以保证"⟩
theorem rule_e5d95655f0a8_6 (e : Evidence) :
    review check_e5d95655f0a8_6 e = .complete ↔ fulfilled check_e5d95655f0a8_6 e :=
  complete_iff check_e5d95655f0a8_6 e
example : tests check_e5d95655f0a8_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第十一条（节选）　选举委员会应当及时公布选举信息。
及时办理
-/
def check_e5d95655f0a8_11 : Rule := ⟨.time, "选举委员会", "及时", "公布选举信息"⟩
theorem rule_e5d95655f0a8_11 (e : Evidence) :
    review check_e5d95655f0a8_11 e = .complete ↔ fulfilled check_e5d95655f0a8_11 e :=
  complete_iff check_e5d95655f0a8_11 e
example : tests check_e5d95655f0a8_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第二十八条（节选）　各级人大常委会任免国家机关工作人员，应当书面通知提请机关，
书面方式
-/
def check_9cd7689d1c35_28 : Rule := ⟨.written, "各级人大常委会任免国家机关工作人员，", "书面", "通知提请机关"⟩
theorem rule_9cd7689d1c35_28 (e : Evidence) :
    review check_9cd7689d1c35_28 e = .complete ↔ fulfilled check_9cd7689d1c35_28 e :=
  complete_iff check_9cd7689d1c35_28 e
example : tests check_9cd7689d1c35_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第三十五条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_dd21c7ed0347_35 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_dd21c7ed0347_35 (e : Evidence) :
    review check_dd21c7ed0347_35 e = .complete ↔ fulfilled check_dd21c7ed0347_35 e :=
  complete_iff check_dd21c7ed0347_35 e
example : tests check_dd21c7ed0347_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第四十条（节选）　常务委员会办事机构应当及时将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员。
及时办理
-/
def check_dd21c7ed0347_40 : Rule := ⟨.time, "常务委员会办事机构", "及时", "将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员"⟩
theorem rule_dd21c7ed0347_40 (e : Evidence) :
    review check_dd21c7ed0347_40 e = .complete ↔ fulfilled check_dd21c7ed0347_40 e :=
  complete_iff check_dd21c7ed0347_40 e
example : tests check_dd21c7ed0347_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第四十一条（节选）　专题询问中提出的意见交由有关国家机关研究处理，有关国家机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_dd21c7ed0347_41 : Rule := ⟨.time, "专题询问中提出的意见交由有关国家机关研究处理，有关国家机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_dd21c7ed0347_41 (e : Evidence) :
    review check_dd21c7ed0347_41 e = .complete ↔ fulfilled check_dd21c7ed0347_41 e :=
  complete_iff check_dd21c7ed0347_41 e
example : tests check_dd21c7ed0347_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第十八条（节选）　县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，应当及时向全国人民代表大会常务委员会书面提出合宪性审查请求。
及时办理
-/
def check_934a29169caa_18 : Rule := ⟨.time, "县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，", "及时", "向全国人民代表大会常务委员会书面提出合宪性审查请求"⟩
theorem rule_934a29169caa_18 (e : Evidence) :
    review check_934a29169caa_18 e = .complete ↔ fulfilled check_934a29169caa_18 e :=
  complete_iff check_934a29169caa_18 e
example : tests check_934a29169caa_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第二十六条（节选）　对不属于本级人民代表大会常务委员会审查范围的审查要求、审查建议，备案审查工作机构应当及时移送有关备案审查机关处理，
及时办理
-/
def check_934a29169caa_26 : Rule := ⟨.time, "对不属于本级人民代表大会常务委员会审查范围的审查要求、审查建议，备案审查工作机构", "及时", "移送有关备案审查机关处理"⟩
theorem rule_934a29169caa_26 (e : Evidence) :
    review check_934a29169caa_26 e = .complete ↔ fulfilled check_934a29169caa_26 e :=
  complete_iff check_934a29169caa_26 e
example : tests check_934a29169caa_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第三十五条（节选）　规范性文件明显违反法律、法规规定的，应当立即停止执行该规范性文件，
立即办理
-/
def check_934a29169caa_35 : Rule := ⟨.time, "规范性文件明显违反法律、法规规定的，", "立即", "停止执行该规范性文件"⟩
theorem rule_934a29169caa_35 (e : Evidence) :
    review check_934a29169caa_35 e = .complete ↔ fulfilled check_934a29169caa_35 e :=
  complete_iff check_934a29169caa_35 e
example : tests check_934a29169caa_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第四十六条（节选）　接收规范性文件移送审查的机关，应当及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关。
及时办理
-/
def check_934a29169caa_46 : Rule := ⟨.time, "接收规范性文件移送审查的机关，", "及时", "将存在问题的规范性文件的审查结果反馈制定机关和移送机关"⟩
theorem rule_934a29169caa_46 (e : Evidence) :
    review check_934a29169caa_46 e = .complete ↔ fulfilled check_934a29169caa_46 e :=
  complete_iff check_934a29169caa_46 e
example : tests check_934a29169caa_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第五十条（节选）　制定机关应当及时做好规范性文件的入库审核、报送、清理、更新等工作，
及时办理
-/
def check_934a29169caa_50 : Rule := ⟨.time, "制定机关", "及时", "做好规范性文件的入库审核、报送、清理、更新等工作"⟩
theorem rule_934a29169caa_50 (e : Evidence) :
    review check_934a29169caa_50 e = .complete ↔ fulfilled check_934a29169caa_50 e :=
  complete_iff check_934a29169caa_50 e
example : tests check_934a29169caa_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第五十一条（节选）　省人民代表大会常务委员会建立健全全省统一的备案审查信息平台，县级以上人民代表大会常务委员会和接受其备案的规范性文件制定机关应当按照省人民代表大会常务委员会有关规定使用备案审查信息平台，
依指定依据办理
-/
def check_934a29169caa_51 : Rule := ⟨.basis, "省人民代表大会常务委员会建立健全全省统一的备案审查信息平台，县级以上人民代表大会常务委员会和接受其备案的规范性文件制定机关", "按照省人民代表大会常务委员会有关规定", "使用备案审查信息平台"⟩
theorem rule_934a29169caa_51 (e : Evidence) :
    review check_934a29169caa_51 e = .complete ↔ fulfilled check_934a29169caa_51 e :=
  complete_iff check_934a29169caa_51 e
example : tests check_934a29169caa_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第二十四条（节选）　市场监管部门和其他有关行政主管部门在查处合同违法行为时，对涉嫌犯罪的案件，应当及时移送司法机关，
及时办理
-/
def check_a9fce0a19e17_24 : Rule := ⟨.time, "市场监管部门和其他有关行政主管部门在查处合同违法行为时，对涉嫌犯罪的案件，", "及时", "移送司法机关"⟩
theorem rule_a9fce0a19e17_24 (e : Evidence) :
    review check_a9fce0a19e17_24 e = .complete ↔ fulfilled check_a9fce0a19e17_24 e :=
  complete_iff check_a9fce0a19e17_24 e
example : tests check_a9fce0a19e17_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第十九条（节选）　噪声污染防治设施因事故停止使用的，产生噪声污染的企业事业单位应当立即采取措施，
立即办理
-/
def check_b581e6e7ef0b_19 : Rule := ⟨.time, "噪声污染防治设施因事故停止使用的，产生噪声污染的企业事业单位", "立即", "采取措施"⟩
theorem rule_b581e6e7ef0b_19 (e : Evidence) :
    review check_b581e6e7ef0b_19 e = .complete ↔ fulfilled check_b581e6e7ef0b_19 e :=
  complete_iff check_b581e6e7ef0b_19 e
example : tests check_b581e6e7ef0b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第十一条（节选）　生态环境主管部门应当会同有关部门建立企业固体废物污染防治信用记录制度和信用评价制度，
会同办理
-/
def check_8be41f09ca4b_11 : Rule := ⟨.joint, "生态环境主管部门", "会同有关部门", "建立企业固体废物污染防治信用记录制度和信用评价制度"⟩
theorem rule_8be41f09ca4b_11 (e : Evidence) :
    review check_8be41f09ca4b_11 e = .complete ↔ fulfilled check_8be41f09ca4b_11 e :=
  complete_iff check_8be41f09ca4b_11 e
example : tests check_8be41f09ca4b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第四十八条（节选）　从事水体清淤疏浚应当按照国家有关规定处理清淤疏浚过程中产生的底泥，
依指定依据办理
-/
def check_8be41f09ca4b_48 : Rule := ⟨.basis, "从事水体清淤疏浚", "按照国家有关规定", "处理清淤疏浚过程中产生的底泥"⟩
theorem rule_8be41f09ca4b_48 (e : Evidence) :
    review check_8be41f09ca4b_48 e = .complete ↔ fulfilled check_8be41f09ca4b_48 e :=
  complete_iff check_8be41f09ca4b_48 e
example : tests check_8be41f09ca4b_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第四十九条（节选）　从事收集、贮存、利用、处置危险废物经营活动的单位应当按照生态环境主管部门规定建立危险废物收集、贮存、转移、利用或者处置情况的数据信息管理系统和视频监控系统，
依指定依据办理
-/
def check_8be41f09ca4b_49 : Rule := ⟨.basis, "从事收集、贮存、利用、处置危险废物经营活动的单位", "按照生态环境主管部门规定", "建立危险废物收集、贮存、转移、利用或者处置情况的数据信息管理系统和视频监控系统"⟩
theorem rule_8be41f09ca4b_49 (e : Evidence) :
    review check_8be41f09ca4b_49 e = .complete ↔ fulfilled check_8be41f09ca4b_49 e :=
  complete_iff check_8be41f09ca4b_49 e
example : tests check_8be41f09ca4b_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第十条（节选）　对发现有可能引发地质灾害、危及公共财产和公民生命财产安全的重大地质环境问题，应当及时向同级人民政府和上级业务主管部门报告。
及时办理
-/
def check_fcf593e694bf_10 : Rule := ⟨.time, "对发现有可能引发地质灾害、危及公共财产和公民生命财产安全的重大地质环境问题，", "及时", "向同级人民政府和上级业务主管部门报告"⟩
theorem rule_fcf593e694bf_10 (e : Evidence) :
    review check_fcf593e694bf_10 e = .complete ↔ fulfilled check_fcf593e694bf_10 e :=
  complete_iff check_fcf593e694bf_10 e
example : tests check_fcf593e694bf_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第二十条（节选）　经验收合格的，保证金及其利息应当及时退还采矿权人。
及时办理
-/
def check_fcf593e694bf_20 : Rule := ⟨.time, "经验收合格的，保证金及其利息", "及时", "退还采矿权人"⟩
theorem rule_fcf593e694bf_20 (e : Evidence) :
    review check_fcf593e694bf_20 e = .complete ↔ fulfilled check_fcf593e694bf_20 e :=
  complete_iff check_fcf593e694bf_20 e
example : tests check_fcf593e694bf_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第七条（节选）　各市州、县（市、区）人民政府交通运输主管部门应当会同规划、住房城乡建设、公安、自然资源、发展改革等部门编制城市公共交通规划，
会同办理
-/
def check_92abd2f60118_7 : Rule := ⟨.joint, "各市州、县（市、区）人民政府交通运输主管部门", "会同规划、住房城乡建设、公安、自然资源、发展改革等部门", "编制城市公共交通规划"⟩
theorem rule_92abd2f60118_7 (e : Evidence) :
    review check_92abd2f60118_7 e = .complete ↔ fulfilled check_92abd2f60118_7 e :=
  complete_iff check_92abd2f60118_7 e
example : tests check_92abd2f60118_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第二十三条（节选）　被检查的单位和个人，必须如实提供情况和资料，
如实提供
-/
def check_a5f4787c5811_23 : Rule := ⟨.truthful, "被检查的单位和个人，", "如实", "提供情况和资料"⟩
theorem rule_a5f4787c5811_23 (e : Evidence) :
    review check_a5f4787c5811_23 e = .complete ↔ fulfilled check_a5f4787c5811_23 e :=
  complete_iff check_a5f4787c5811_23 e
example : tests check_a5f4787c5811_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第二十四条（节选）　超出自身处理权限的，应当立即停止使用，
立即办理
-/
def check_a29264758ec6_24 : Rule := ⟨.time, "超出自身处理权限的，", "立即", "停止使用"⟩
theorem rule_a29264758ec6_24 (e : Evidence) :
    review check_a29264758ec6_24 e = .complete ↔ fulfilled check_a29264758ec6_24 e :=
  complete_iff check_a29264758ec6_24 e
example : tests check_a29264758ec6_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第三十六条（节选）　发生大数据安全事件时，安全责任人应当及时启动应急预案，
及时办理
-/
def check_a29264758ec6_36 : Rule := ⟨.time, "发生大数据安全事件时，安全责任人", "及时", "启动应急预案"⟩
theorem rule_a29264758ec6_36 (e : Evidence) :
    review check_a29264758ec6_36 e = .complete ↔ fulfilled check_a29264758ec6_36 e :=
  complete_iff check_a29264758ec6_36 e
example : tests check_a29264758ec6_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第三十八条（节选）　关键信息基础设施经营者、公共数据平台、企业数据中心等集中式大数据存储中心以及其他重要单位大数据安全责任人，应当定期向行业主管部门和县级以上公安机关报告大数据安全情况。
周期办理
-/
def check_a29264758ec6_38 : Rule := ⟨.period, "关键信息基础设施经营者、公共数据平台、企业数据中心等集中式大数据存储中心以及其他重要单位大数据安全责任人，", "定期", "向行业主管部门和县级以上公安机关报告大数据安全情况"⟩
theorem rule_a29264758ec6_38 (e : Evidence) :
    review check_a29264758ec6_38 e = .complete ↔ fulfilled check_a29264758ec6_38 e :=
  complete_iff check_a29264758ec6_38 e
example : tests check_a29264758ec6_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第五十五条（节选）　道路挖掘施工完成后应当及时修复路面；
及时办理
-/
def check_af8aece8f9ad_55 : Rule := ⟨.time, "道路挖掘施工完成后", "及时", "修复路面"⟩
theorem rule_af8aece8f9ad_55 (e : Evidence) :
    review check_af8aece8f9ad_55 e = .complete ↔ fulfilled check_af8aece8f9ad_55 e :=
  complete_iff check_af8aece8f9ad_55 e
example : tests check_af8aece8f9ad_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第六十一条（节选）　新建扩建汽车制造、家具制造及其他工业涂装项目应当按照有关规定使用一定比例的水性涂料等低挥发性有机物含量涂料。
依指定依据办理
-/
def check_af8aece8f9ad_61 : Rule := ⟨.basis, "新建扩建汽车制造、家具制造及其他工业涂装项目", "按照有关规定", "使用一定比例的水性涂料等低挥发性有机物含量涂料"⟩
theorem rule_af8aece8f9ad_61 (e : Evidence) :
    review check_af8aece8f9ad_61 e = .complete ↔ fulfilled check_af8aece8f9ad_61 e :=
  complete_iff check_af8aece8f9ad_61 e
example : tests check_af8aece8f9ad_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第十七条（节选）　学生父母或者未成年学生其他监护人发现子女或者被监护人有特异体质、特定疾病或者其他异常心理状况，应当及时书面告知学校，
及时办理
-/
def check_df810be7c986_17 : Rule := ⟨.time, "学生父母或者未成年学生其他监护人发现子女或者被监护人有特异体质、特定疾病或者其他异常心理状况，", "及时", "书面告知学校"⟩
theorem rule_df810be7c986_17 (e : Evidence) :
    review check_df810be7c986_17 e = .complete ↔ fulfilled check_df810be7c986_17 e :=
  complete_iff check_df810be7c986_17 e
example : tests check_df810be7c986_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第二十条（节选）　学生人身伤害事故发生后，学校应当立即采取措施救护受伤害学生，
立即办理
-/
def check_df810be7c986_20 : Rule := ⟨.time, "学生人身伤害事故发生后，学校", "立即", "采取措施救护受伤害学生"⟩
theorem rule_df810be7c986_20 (e : Evidence) :
    review check_df810be7c986_20 e = .complete ↔ fulfilled check_df810be7c986_20 e :=
  complete_iff check_df810be7c986_20 e
example : tests check_df810be7c986_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第二十一条（节选）　医疗机构对遭受人身伤害的学生应当立即组织抢救和治疗，
立即办理
-/
def check_df810be7c986_21 : Rule := ⟨.time, "医疗机构对遭受人身伤害的学生", "立即", "组织抢救和治疗"⟩
theorem rule_df810be7c986_21 (e : Evidence) :
    review check_df810be7c986_21 e = .complete ↔ fulfilled check_df810be7c986_21 e :=
  complete_iff check_df810be7c986_21 e
example : tests check_df810be7c986_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第三十九条（节选）　安顺屯堡文化遗产遭受灾害，造成重大损失时，当地人民政府及其文化(文物)行政部门应当及时采取必要的抢救、补救措施，
及时办理
-/
def check_f0a9db752601_39 : Rule := ⟨.time, "安顺屯堡文化遗产遭受灾害，造成重大损失时，当地人民政府及其文化(文物)行政部门", "及时", "采取必要的抢救、补救措施"⟩
theorem rule_f0a9db752601_39 (e : Evidence) :
    review check_f0a9db752601_39 e = .complete ↔ fulfilled check_f0a9db752601_39 e :=
  complete_iff check_f0a9db752601_39 e
example : tests check_f0a9db752601_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第十四条（节选）　设立宗教院校应当按照国家有关规定办理审批手续。
依指定依据办理
-/
def check_5ca8e990f689_14 : Rule := ⟨.basis, "设立宗教院校", "按照国家有关规定", "办理审批手续"⟩
theorem rule_5ca8e990f689_14 (e : Evidence) :
    review check_5ca8e990f689_14 e = .complete ↔ fulfilled check_5ca8e990f689_14 e :=
  complete_iff check_5ca8e990f689_14 e
example : tests check_5ca8e990f689_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第三十二条（节选）　省宗教团体安排到宗教活动场所任职的宗教教职人员，应当按照相关规定办理手续，
依指定依据办理
-/
def check_5ca8e990f689_32 : Rule := ⟨.basis, "省宗教团体安排到宗教活动场所任职的宗教教职人员，", "按照相关规定", "办理手续"⟩
theorem rule_5ca8e990f689_32 (e : Evidence) :
    review check_5ca8e990f689_32 e = .complete ↔ fulfilled check_5ca8e990f689_32 e :=
  complete_iff check_5ca8e990f689_32 e
example : tests check_5ca8e990f689_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第二十二条（节选）　县级以上的地方各级人民代表大会常务委员会以及乡、民族乡、镇的人民代表大会主席、副主席在组织代表活动时，应当及时反映他们的意见和要求，
及时办理
-/
def check_e614d2d8eabb_22 : Rule := ⟨.time, "县级以上的地方各级人民代表大会常务委员会以及乡、民族乡、镇的人民代表大会主席、副主席在组织代表活动时，", "及时", "反映他们的意见和要求"⟩
theorem rule_e614d2d8eabb_22 (e : Evidence) :
    review check_e614d2d8eabb_22 e = .complete ↔ fulfilled check_e614d2d8eabb_22 e :=
  complete_iff check_e614d2d8eabb_22 e
example : tests check_e614d2d8eabb_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第三十四条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_e614d2d8eabb_34 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_e614d2d8eabb_34 (e : Evidence) :
    review check_e614d2d8eabb_34 e = .complete ↔ fulfilled check_e614d2d8eabb_34 e :=
  complete_iff check_e614d2d8eabb_34 e
example : tests check_e614d2d8eabb_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第三十五条（节选）　对乡、民族乡、镇的人民代表大会代表实施逮捕、刑事审判以及法律规定的其他限制人身自由的措施，执行机关应当立即向该级人民代表大会报告。
立即办理
-/
def check_e614d2d8eabb_35 : Rule := ⟨.time, "对乡、民族乡、镇的人民代表大会代表实施逮捕、刑事审判以及法律规定的其他限制人身自由的措施，执行机关", "立即", "向该级人民代表大会报告"⟩
theorem rule_e614d2d8eabb_35 (e : Evidence) :
    review check_e614d2d8eabb_35 e = .complete ↔ fulfilled check_e614d2d8eabb_35 e :=
  complete_iff check_e614d2d8eabb_35 e
example : tests check_e614d2d8eabb_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第四十三条（节选）　县级以上的地方各级人民代表大会常务委员会和地方各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_e614d2d8eabb_43 : Rule := ⟨.time, "县级以上的地方各级人民代表大会常务委员会和地方各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_e614d2d8eabb_43 (e : Evidence) :
    review check_e614d2d8eabb_43 e = .complete ↔ fulfilled check_e614d2d8eabb_43 e :=
  complete_iff check_e614d2d8eabb_43 e
example : tests check_e614d2d8eabb_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第五十条（节选）　县级以上的地方各级人民代表大会代表迁出或者调离本行政区域，应当书面报告原选举单位、本级人民代表大会常务委员会。
书面方式
-/
def check_e614d2d8eabb_50 : Rule := ⟨.written, "县级以上的地方各级人民代表大会代表迁出或者调离本行政区域，", "书面", "报告原选举单位、本级人民代表大会常务委员会"⟩
theorem rule_e614d2d8eabb_50 (e : Evidence) :
    review check_e614d2d8eabb_50 e = .complete ↔ fulfilled check_e614d2d8eabb_50 e :=
  complete_iff check_e614d2d8eabb_50 e
example : tests check_e614d2d8eabb_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第二十二条（节选）　民主评议每年至少进行一次，由居务监督委员会主持，民主评议结果应当及时向居民公布。
及时办理
-/
def check_39e9a4982da2_22 : Rule := ⟨.time, "民主评议每年至少进行一次，由居务监督委员会主持，民主评议结果", "及时", "向居民公布"⟩
theorem rule_39e9a4982da2_22 (e : Evidence) :
    review check_39e9a4982da2_22 e = .complete ↔ fulfilled check_39e9a4982da2_22 e :=
  complete_iff check_39e9a4982da2_22 e
example : tests check_39e9a4982da2_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第八条（节选）　对来本省定居的华侨，有关部门应当按照国家有关规定给予安置。
依指定依据办理
-/
def check_a0ab15c35129_8 : Rule := ⟨.basis, "对来本省定居的华侨，有关部门", "按照国家有关规定", "给予安置"⟩
theorem rule_a0ab15c35129_8 (e : Evidence) :
    review check_a0ab15c35129_8 e = .complete ↔ fulfilled check_a0ab15c35129_8 e :=
  complete_iff check_a0ab15c35129_8 e
example : tests check_a0ab15c35129_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第十六条（节选）　归侨、侨眷依法继承、接受境内外亲友的遗产、遗赠或者赠与，根据当事人的申请，有关部门应当及时办理有关手续。
及时办理
-/
def check_a0ab15c35129_16 : Rule := ⟨.time, "归侨、侨眷依法继承、接受境内外亲友的遗产、遗赠或者赠与，根据当事人的申请，有关部门", "及时", "办理有关手续"⟩
theorem rule_a0ab15c35129_16 (e : Evidence) :
    review check_a0ab15c35129_16 e = .complete ↔ fulfilled check_a0ab15c35129_16 e :=
  complete_iff check_a0ab15c35129_16 e
example : tests check_a0ab15c35129_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第九条（节选）　省人民政府对民族自治地方依法上报的税收减免申请，属于权限范围内的，应当按照国家有关规定予以批准。
依指定依据办理
-/
def check_3c5c2a096c79_9 : Rule := ⟨.basis, "省人民政府对民族自治地方依法上报的税收减免申请，属于权限范围内的，", "按照国家有关规定", "予以批准"⟩
theorem rule_3c5c2a096c79_9 (e : Evidence) :
    review check_3c5c2a096c79_9 e = .complete ↔ fulfilled check_3c5c2a096c79_9 e :=
  complete_iff check_3c5c2a096c79_9 e
example : tests check_3c5c2a096c79_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第十五条（节选）　公共就业服务机构在统计、人力资源和社会保障部门的指导下，开展劳动力资源状况统计调查和就业、失业登记，用人单位和个人应当如实提供统计调查和登记所需要的数据资料。
如实提供
-/
def check_4517c8e3a9c4_15 : Rule := ⟨.truthful, "公共就业服务机构在统计、人力资源和社会保障部门的指导下，开展劳动力资源状况统计调查和就业、失业登记，用人单位和个人", "如实", "提供统计调查和登记所需要的数据资料"⟩
theorem rule_4517c8e3a9c4_15 (e : Evidence) :
    review check_4517c8e3a9c4_15 e = .complete ↔ fulfilled check_4517c8e3a9c4_15 e :=
  complete_iff check_4517c8e3a9c4_15 e
example : tests check_4517c8e3a9c4_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第三十八条（节选）　用人单位应当如实向工会提供职工人数和职工工资总额的相关数据。
如实提供
-/
def check_43176c0f8570_38 : Rule := ⟨.truthful, "用人单位", "如实", "向工会提供职工人数和职工工资总额的相关数据"⟩
theorem rule_43176c0f8570_38 (e : Evidence) :
    review check_43176c0f8570_38 e = .complete ↔ fulfilled check_43176c0f8570_38 e :=
  complete_iff check_43176c0f8570_38 e
example : tests check_43176c0f8570_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第五条（节选）　经办机构应当定期公布工伤保险基金的具体收支情况。
周期办理
-/
def check_7494040a8b7c_5 : Rule := ⟨.period, "经办机构", "定期", "公布工伤保险基金的具体收支情况"⟩
theorem rule_7494040a8b7c_5 (e : Evidence) :
    review check_7494040a8b7c_5 e = .complete ↔ fulfilled check_7494040a8b7c_5 e :=
  complete_iff check_7494040a8b7c_5 e
example : tests check_7494040a8b7c_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第四十五条（节选）　建设工程发生生产安全事故，建设单位及施工单位应当及时向应急管理部门、住房城乡建设主管部门或者其他有关部门报告。
及时办理
-/
def check_314e16b7b217_45 : Rule := ⟨.time, "建设工程发生生产安全事故，建设单位及施工单位", "及时", "向应急管理部门、住房城乡建设主管部门或者其他有关部门报告"⟩
theorem rule_314e16b7b217_45 (e : Evidence) :
    review check_314e16b7b217_45 e = .complete ↔ fulfilled check_314e16b7b217_45 e :=
  complete_iff check_314e16b7b217_45 e
example : tests check_314e16b7b217_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第二十八条（节选）　学校和其他教育机构应当定期组织教师进行健康检查。
周期办理
-/
def check_94309a0da2f0_28 : Rule := ⟨.period, "学校和其他教育机构", "定期", "组织教师进行健康检查"⟩
theorem rule_94309a0da2f0_28 (e : Evidence) :
    review check_94309a0da2f0_28 e = .complete ↔ fulfilled check_94309a0da2f0_28 e :=
  complete_iff check_94309a0da2f0_28 e
example : tests check_94309a0da2f0_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第四十九条（节选）　县级以上人民政府应当定期向本级人大常委会报告文明行为促进工作情况，
周期办理
-/
def check_0b7bbd2bd614_49 : Rule := ⟨.period, "县级以上人民政府", "定期", "向本级人大常委会报告文明行为促进工作情况"⟩
theorem rule_0b7bbd2bd614_49 (e : Evidence) :
    review check_0b7bbd2bd614_49 e = .complete ↔ fulfilled check_0b7bbd2bd614_49 e :=
  complete_iff check_0b7bbd2bd614_49 e
example : tests check_0b7bbd2bd614_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第十四条（节选）　新建、改建、扩建旅游景区和旅游服务场所，应当按照有关规定建设或者改造无障碍设施、辅助休息设施。
依指定依据办理
-/
def check_c368abf7ef45_14 : Rule := ⟨.basis, "新建、改建、扩建旅游景区和旅游服务场所，", "按照有关规定", "建设或者改造无障碍设施、辅助休息设施"⟩
theorem rule_c368abf7ef45_14 (e : Evidence) :
    review check_c368abf7ef45_14 e = .complete ↔ fulfilled check_c368abf7ef45_14 e :=
  complete_iff check_c368abf7ef45_14 e
example : tests check_c368abf7ef45_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第五十五条（节选）　发生突发事件或者旅游安全事故，旅游经营者应当立即采取必要的救助和处置措施，
立即办理
-/
def check_c368abf7ef45_55 : Rule := ⟨.time, "发生突发事件或者旅游安全事故，旅游经营者", "立即", "采取必要的救助和处置措施"⟩
theorem rule_c368abf7ef45_55 (e : Evidence) :
    review check_c368abf7ef45_55 e = .complete ↔ fulfilled check_c368abf7ef45_55 e :=
  complete_iff check_c368abf7ef45_55 e
example : tests check_c368abf7ef45_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第六十四条（节选）　旅游主管部门在旅游高峰期前应当会同有关部门对旅游经营活动、旅游设施进行综合监督检查。
会同办理
-/
def check_c368abf7ef45_64 : Rule := ⟨.joint, "旅游主管部门在旅游高峰期前", "会同有关部门", "对旅游经营活动、旅游设施进行综合监督检查"⟩
theorem rule_c368abf7ef45_64 (e : Evidence) :
    review check_c368abf7ef45_64 e = .complete ↔ fulfilled check_c368abf7ef45_64 e :=
  complete_iff check_c368abf7ef45_64 e
example : tests check_c368abf7ef45_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第十四条（节选）　未成年人的父母或者其他监护人发现未成年人身心健康受到侵害、疑似受到侵害、行为或者情绪异常，或者其他合法权益受到侵犯的，应当及时了解情况并采取保护措施；
及时办理
-/
def check_89d8fa268aac_14 : Rule := ⟨.time, "未成年人的父母或者其他监护人发现未成年人身心健康受到侵害、疑似受到侵害、行为或者情绪异常，或者其他合法权益受到侵犯的，", "及时", "了解情况并采取保护措施"⟩
theorem rule_89d8fa268aac_14 (e : Evidence) :
    review check_89d8fa268aac_14 e = .complete ↔ fulfilled check_89d8fa268aac_14 e :=
  complete_iff check_89d8fa268aac_14 e
example : tests check_89d8fa268aac_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第三十四条（节选）　博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、体育场（馆）、社区公益性互联网上网服务场所，以及影剧院、动物园、植物园、公园等场所，应当按照有关规定对未成年人免费或者优惠开放。
依指定依据办理
-/
def check_89d8fa268aac_34 : Rule := ⟨.basis, "博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、体育场（馆）、社区公益性互联网上网服务场所，以及影剧院、动物园、植物园、公园等场所，", "按照有关规定", "对未成年人免费或者优惠开放"⟩
theorem rule_89d8fa268aac_34 (e : Evidence) :
    review check_89d8fa268aac_34 e = .complete ↔ fulfilled check_89d8fa268aac_34 e :=
  complete_iff check_89d8fa268aac_34 e
example : tests check_89d8fa268aac_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第三十五条（节选）　发现有违法犯罪嫌疑的，应当立即向公安机关报告，
立即办理
-/
def check_89d8fa268aac_35 : Rule := ⟨.time, "发现有违法犯罪嫌疑的，", "立即", "向公安机关报告"⟩
theorem rule_89d8fa268aac_35 (e : Evidence) :
    review check_89d8fa268aac_35 e = .complete ↔ fulfilled check_89d8fa268aac_35 e :=
  complete_iff check_89d8fa268aac_35 e
example : tests check_89d8fa268aac_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第四十一条（节选）　对可能存在安全风险的设施，应当定期进行维护，
周期办理
-/
def check_89d8fa268aac_41 : Rule := ⟨.period, "对可能存在安全风险的设施，", "定期", "进行维护"⟩
theorem rule_89d8fa268aac_41 (e : Evidence) :
    review check_89d8fa268aac_41 e = .complete ↔ fulfilled check_89d8fa268aac_41 e :=
  complete_iff check_89d8fa268aac_41 e
example : tests check_89d8fa268aac_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第五十七条（节选）　加强维护校园以及周边地区的治安秩序，对扰乱学校教育教学秩序或者对学生强行索要财物、侮辱、殴打等侵犯学生的行为应当及时依法处理，
及时办理
-/
def check_89d8fa268aac_57 : Rule := ⟨.time, "加强维护校园以及周边地区的治安秩序，对扰乱学校教育教学秩序或者对学生强行索要财物、侮辱、殴打等侵犯学生的行为", "及时", "依法处理"⟩
theorem rule_89d8fa268aac_57 (e : Evidence) :
    review check_89d8fa268aac_57 e = .complete ↔ fulfilled check_89d8fa268aac_57 e :=
  complete_iff check_89d8fa268aac_57 e
example : tests check_89d8fa268aac_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第十五条（节选）　单位内设机构或者工作职能发生重大变化时，应当及时调整归档范围和档案保管期限，
及时办理
-/
def check_97a7792f7b11_15 : Rule := ⟨.time, "单位内设机构或者工作职能发生重大变化时，", "及时", "调整归档范围和档案保管期限"⟩
theorem rule_97a7792f7b11_15 (e : Evidence) :
    review check_97a7792f7b11_15 e = .complete ↔ fulfilled check_97a7792f7b11_15 e :=
  complete_iff check_97a7792f7b11_15 e
example : tests check_97a7792f7b11_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第二十二条（节选）　机关、团体、企业事业单位以及其他组织应当根据相关规定定期对本单位保管期限届满的档案进行鉴定，
依指定依据办理
-/
def check_97a7792f7b11_22 : Rule := ⟨.basis, "机关、团体、企业事业单位以及其他组织", "根据相关规定", "定期对本单位保管期限届满的档案进行鉴定"⟩
theorem rule_97a7792f7b11_22 (e : Evidence) :
    review check_97a7792f7b11_22 e = .complete ↔ fulfilled check_97a7792f7b11_22 e :=
  complete_iff check_97a7792f7b11_22 e
example : tests check_97a7792f7b11_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第四十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织形成电子档案的，应当按照国家有关规定加强电子档案备份工作，
依指定依据办理
-/
def check_97a7792f7b11_42 : Rule := ⟨.basis, "档案馆和机关、团体、企业事业单位以及其他组织形成电子档案的，", "按照国家有关规定", "加强电子档案备份工作"⟩
theorem rule_97a7792f7b11_42 (e : Evidence) :
    review check_97a7792f7b11_42 e = .complete ↔ fulfilled check_97a7792f7b11_42 e :=
  complete_iff check_97a7792f7b11_42 e
example : tests check_97a7792f7b11_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第三十一条（节选）　扑救森林火灾，应当及时疏散、撤离受火灾威胁的群众，
及时办理
-/
def check_ac5a545a3520_31 : Rule := ⟨.time, "扑救森林火灾，", "及时", "疏散、撤离受火灾威胁的群众"⟩
theorem rule_ac5a545a3520_31 (e : Evidence) :
    review check_ac5a545a3520_31 e = .complete ↔ fulfilled check_ac5a545a3520_31 e :=
  complete_iff check_ac5a545a3520_31 e
example : tests check_ac5a545a3520_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第三十三条（节选）　发生森林火灾时，县级以上人民政府应当立即启动森林火灾应急预案，
立即办理
-/
def check_ac5a545a3520_33 : Rule := ⟨.time, "发生森林火灾时，县级以上人民政府", "立即", "启动森林火灾应急预案"⟩
theorem rule_ac5a545a3520_33 (e : Evidence) :
    review check_ac5a545a3520_33 e = .complete ↔ fulfilled check_ac5a545a3520_33 e :=
  complete_iff check_ac5a545a3520_33 e
example : tests check_ac5a545a3520_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第三十四条（节选）　发生在相邻两个以上行政区的森林火灾，所在地县级人民政府应当立即启动森林火灾应急预案，
立即办理
-/
def check_ac5a545a3520_34 : Rule := ⟨.time, "发生在相邻两个以上行政区的森林火灾，所在地县级人民政府", "立即", "启动森林火灾应急预案"⟩
theorem rule_ac5a545a3520_34 (e : Evidence) :
    review check_ac5a545a3520_34 e = .complete ↔ fulfilled check_ac5a545a3520_34 e :=
  complete_iff check_ac5a545a3520_34 e
example : tests check_ac5a545a3520_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第三十七条（节选）　森林火灾扑灭后，县级以上人民政府林业主管部门应当及时会同有关部门，
及时办理
-/
def check_ac5a545a3520_37 : Rule := ⟨.time, "森林火灾扑灭后，县级以上人民政府林业主管部门", "及时", "会同有关部门"⟩
theorem rule_ac5a545a3520_37 (e : Evidence) :
    review check_ac5a545a3520_37 e = .complete ↔ fulfilled check_ac5a545a3520_37 e :=
  complete_iff check_ac5a545a3520_37 e
example : tests check_ac5a545a3520_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第三十九条（节选）　对因参加扑救森林火灾受伤、致残或者死亡的人员，县级以上人民政府应当按照国家有关规定给予医疗保障、抚恤；
依指定依据办理
-/
def check_ac5a545a3520_39 : Rule := ⟨.basis, "对因参加扑救森林火灾受伤、致残或者死亡的人员，县级以上人民政府", "按照国家有关规定", "给予医疗保障、抚恤"⟩
theorem rule_ac5a545a3520_39 (e : Evidence) :
    review check_ac5a545a3520_39 e = .complete ↔ fulfilled check_ac5a545a3520_39 e :=
  complete_iff check_ac5a545a3520_39 e
example : tests check_ac5a545a3520_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第四十五条（节选）　新建、改建和扩建公共建筑、居住建筑、城市道路和居住区内道路、公共服务设施的建设单位，应当按照国家和省规定的标准建设无障碍设施。
依指定依据办理
-/
def check_0cb752a9e8f6_45 : Rule := ⟨.basis, "新建、改建和扩建公共建筑、居住建筑、城市道路和居住区内道路、公共服务设施的建设单位，", "按照国家和省规定的标准", "建设无障碍设施"⟩
theorem rule_0cb752a9e8f6_45 (e : Evidence) :
    review check_0cb752a9e8f6_45 e = .complete ↔ fulfilled check_0cb752a9e8f6_45 e :=
  complete_iff check_0cb752a9e8f6_45 e
example : tests check_0cb752a9e8f6_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第十五条（节选）　教育行政部门应当会同有关部门完善管理制度，
会同办理
-/
def check_eaf112ff735c_15 : Rule := ⟨.joint, "教育行政部门", "会同有关部门", "完善管理制度"⟩
theorem rule_eaf112ff735c_15 (e : Evidence) :
    review check_eaf112ff735c_15 e = .complete ↔ fulfilled check_eaf112ff735c_15 e :=
  complete_iff check_eaf112ff735c_15 e
example : tests check_eaf112ff735c_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第十条（节选）　航油油库安全距离和航油管道保护区域内建设项目的审批，应当书面征求航油设施管理者和民用航空管理机构的意见。
书面方式
-/
def check_c16980c9bd82_10 : Rule := ⟨.written, "航油油库安全距离和航油管道保护区域内建设项目的审批，", "书面", "征求航油设施管理者和民用航空管理机构的意见"⟩
theorem rule_c16980c9bd82_10 (e : Evidence) :
    review check_c16980c9bd82_10 e = .complete ↔ fulfilled check_c16980c9bd82_10 e :=
  complete_iff check_c16980c9bd82_10 e
example : tests check_c16980c9bd82_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第十四条（节选）　机场运营主体、航空运输企业及其他驻场单位应当定期对员工进行安全运营培训，
周期办理
-/
def check_c16980c9bd82_14 : Rule := ⟨.period, "机场运营主体、航空运输企业及其他驻场单位", "定期", "对员工进行安全运营培训"⟩
theorem rule_c16980c9bd82_14 (e : Evidence) :
    review check_c16980c9bd82_14 e = .complete ↔ fulfilled check_c16980c9bd82_14 e :=
  complete_iff check_c16980c9bd82_14 e
example : tests check_c16980c9bd82_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第二十三条（节选）　金融管理部门应当会同财政等部门建立健全政府性融资担保机构尽职免责制度。
会同办理
-/
def check_8717252db81a_23 : Rule := ⟨.joint, "金融管理部门", "会同财政等部门", "建立健全政府性融资担保机构尽职免责制度"⟩
theorem rule_8717252db81a_23 (e : Evidence) :
    review check_8717252db81a_23 e = .complete ↔ fulfilled check_8717252db81a_23 e :=
  complete_iff check_8717252db81a_23 e
example : tests check_8717252db81a_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第三十八条（节选）　民营经济组织应当按照国家规定加强财务管理，
依指定依据办理
-/
def check_8717252db81a_38 : Rule := ⟨.basis, "民营经济组织", "按照国家规定", "加强财务管理"⟩
theorem rule_8717252db81a_38 (e : Evidence) :
    review check_8717252db81a_38 e = .complete ↔ fulfilled check_8717252db81a_38 e :=
  complete_iff check_8717252db81a_38 e
example : tests check_8717252db81a_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第十四条（节选）　气象台站监测到灾害性天气，应当立即报告同级气象主管机构。
立即办理
-/
def check_4b4f544c5e69_14 : Rule := ⟨.time, "气象台站监测到灾害性天气，", "立即", "报告同级气象主管机构"⟩
theorem rule_4b4f544c5e69_14 (e : Evidence) :
    review check_4b4f544c5e69_14 e = .complete ↔ fulfilled check_4b4f544c5e69_14 e :=
  complete_iff check_4b4f544c5e69_14 e
example : tests check_4b4f544c5e69_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第十五条（节选）　县级以上气象主管机构作出气象灾害预报，应当立即报告同级人民政府和上一级气象主管机构，
立即办理
-/
def check_4b4f544c5e69_15 : Rule := ⟨.time, "县级以上气象主管机构作出气象灾害预报，", "立即", "报告同级人民政府和上一级气象主管机构"⟩
theorem rule_4b4f544c5e69_15 (e : Evidence) :
    review check_4b4f544c5e69_15 e = .complete ↔ fulfilled check_4b4f544c5e69_15 e :=
  complete_iff check_4b4f544c5e69_15 e
example : tests check_4b4f544c5e69_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第十六条（节选）　气象主管机构所属的气象台站应当及时向广播、电视、报纸提供气象灾害预报、警报和预警信号。
及时办理
-/
def check_4b4f544c5e69_16 : Rule := ⟨.time, "气象主管机构所属的气象台站", "及时", "向广播、电视、报纸提供气象灾害预报、警报和预警信号"⟩
theorem rule_4b4f544c5e69_16 (e : Evidence) :
    review check_4b4f544c5e69_16 e = .complete ↔ fulfilled check_4b4f544c5e69_16 e :=
  complete_iff check_4b4f544c5e69_16 e
example : tests check_4b4f544c5e69_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第三十一条（节选）　治理成果应当及时移交有关单位和个人，
及时办理
-/
def check_3fbbf88a4ed3_31 : Rule := ⟨.time, "治理成果", "及时", "移交有关单位和个人"⟩
theorem rule_3fbbf88a4ed3_31 (e : Evidence) :
    review check_3fbbf88a4ed3_31 e = .complete ↔ fulfilled check_3fbbf88a4ed3_31 e :=
  complete_iff check_3fbbf88a4ed3_31 e
example : tests check_3fbbf88a4ed3_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第三十四条（节选）　县级人民政府水行政主管部门应当会同自然资源行政主管等部门做好河道砂石资源的调查，
会同办理
-/
def check_e26f067e61cc_34 : Rule := ⟨.joint, "县级人民政府水行政主管部门", "会同自然资源行政主管等部门", "做好河道砂石资源的调查"⟩
theorem rule_e26f067e61cc_34 (e : Evidence) :
    review check_e26f067e61cc_34 e = .complete ↔ fulfilled check_e26f067e61cc_34 e :=
  complete_iff check_e26f067e61cc_34 e
example : tests check_e26f067e61cc_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第八条（节选）　普法责任清单应当及时向社会公布，
及时办理
-/
def check_5b26eb0e5cc7_8 : Rule := ⟨.time, "普法责任清单", "及时", "向社会公布"⟩
theorem rule_5b26eb0e5cc7_8 (e : Evidence) :
    review check_5b26eb0e5cc7_8 e = .complete ↔ fulfilled check_5b26eb0e5cc7_8 e :=
  complete_iff check_5b26eb0e5cc7_8 e
example : tests check_5b26eb0e5cc7_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第十九条（节选）　从事测绘活动的单位，应当按照国家有关规定使用经计量检定合格且在有效期内的测绘仪器和设备。
依指定依据办理
-/
def check_67148e06e594_19 : Rule := ⟨.basis, "从事测绘活动的单位，", "按照国家有关规定", "使用经计量检定合格且在有效期内的测绘仪器和设备"⟩
theorem rule_67148e06e594_19 (e : Evidence) :
    review check_67148e06e594_19 e = .complete ↔ fulfilled check_67148e06e594_19 e :=
  complete_iff check_67148e06e594_19 e
example : tests check_67148e06e594_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第四十二条（节选）　建设卫星导航定位基准站的，建设单位应当按照国家有关规定进行备案，
依指定依据办理
-/
def check_67148e06e594_42 : Rule := ⟨.basis, "建设卫星导航定位基准站的，建设单位", "按照国家有关规定", "进行备案"⟩
theorem rule_67148e06e594_42 (e : Evidence) :
    review check_67148e06e594_42 e = .complete ↔ fulfilled check_67148e06e594_42 e :=
  complete_iff check_67148e06e594_42 e
example : tests check_67148e06e594_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第十一条（节选）　经营者向消费者提供商品或者服务，应当依照有关法律、法规的规定履行义务。
依指定依据办理
-/
def check_e89378e5bdcf_11 : Rule := ⟨.basis, "经营者向消费者提供商品或者服务，", "依照有关法律、法规的规定", "履行义务"⟩
theorem rule_e89378e5bdcf_11 (e : Evidence) :
    review check_e89378e5bdcf_11 e = .complete ↔ fulfilled check_e89378e5bdcf_11 e :=
  complete_iff check_e89378e5bdcf_11 e
example : tests check_e89378e5bdcf_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第二十五条（节选）　经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，应当立即向有关行政部门报告和告知消费者，
立即办理
-/
def check_e89378e5bdcf_25 : Rule := ⟨.time, "经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，", "立即", "向有关行政部门报告和告知消费者"⟩
theorem rule_e89378e5bdcf_25 (e : Evidence) :
    review check_e89378e5bdcf_25 e = .complete ↔ fulfilled check_e89378e5bdcf_25 e :=
  complete_iff check_e89378e5bdcf_25 e
example : tests check_e89378e5bdcf_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第三十一条（节选）　提供采用工业化预加工方式制作的食品，应当如实告知消费者。
如实提供
-/
def check_e89378e5bdcf_31 : Rule := ⟨.truthful, "提供采用工业化预加工方式制作的食品，", "如实", "告知消费者"⟩
theorem rule_e89378e5bdcf_31 (e : Evidence) :
    review check_e89378e5bdcf_31 e = .complete ↔ fulfilled check_e89378e5bdcf_31 e :=
  complete_iff check_e89378e5bdcf_31 e
example : tests check_e89378e5bdcf_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第九条（节选）　对在消防工作中有突出贡献的单位、个人，应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_662daf1c56b6_9 : Rule := ⟨.basis, "对在消防工作中有突出贡献的单位、个人，", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_662daf1c56b6_9 (e : Evidence) :
    review check_662daf1c56b6_9 e = .complete ↔ fulfilled check_662daf1c56b6_9 e :=
  complete_iff check_662daf1c56b6_9 e
example : tests check_662daf1c56b6_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第二十八条（节选）　对因参加扑救火灾、执勤训练或者应急救援受伤、致残或者死亡的人员及其家属，应当按照有关规定给予医疗、抚恤、优待等，
依指定依据办理
-/
def check_662daf1c56b6_28 : Rule := ⟨.basis, "对因参加扑救火灾、执勤训练或者应急救援受伤、致残或者死亡的人员及其家属，", "按照有关规定", "给予医疗、抚恤、优待等"⟩
theorem rule_662daf1c56b6_28 (e : Evidence) :
    review check_662daf1c56b6_28 e = .complete ↔ fulfilled check_662daf1c56b6_28 e :=
  complete_iff check_662daf1c56b6_28 e
example : tests check_662daf1c56b6_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第四十条（节选）　供电企业应当按照相关规定对电力用户用电消防安全情况进行检查，
依指定依据办理
-/
def check_662daf1c56b6_40 : Rule := ⟨.basis, "供电企业", "按照相关规定", "对电力用户用电消防安全情况进行检查"⟩
theorem rule_662daf1c56b6_40 (e : Evidence) :
    review check_662daf1c56b6_40 e = .complete ↔ fulfilled check_662daf1c56b6_40 e :=
  complete_iff check_662daf1c56b6_40 e
example : tests check_662daf1c56b6_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第二十二条（节选）　医疗机构对临床用血必须按照国务院卫生行政部门的规定进行核查，
依指定依据办理
-/
def check_fc22918bcd9f_22 : Rule := ⟨.basis, "医疗机构对临床用血", "按照国务院卫生行政部门的规定", "进行核查"⟩
theorem rule_fc22918bcd9f_22 (e : Evidence) :
    review check_fc22918bcd9f_22 e = .complete ↔ fulfilled check_fc22918bcd9f_22 e :=
  complete_iff check_fc22918bcd9f_22 e
example : tests check_fc22918bcd9f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第五条（节选）　各级人民政府负责人应当定期带头开展生态环境保护巡查活动，
周期办理
-/
def check_99ecb89ee271_5 : Rule := ⟨.period, "各级人民政府负责人", "定期", "带头开展生态环境保护巡查活动"⟩
theorem rule_99ecb89ee271_5 (e : Evidence) :
    review check_99ecb89ee271_5 e = .complete ↔ fulfilled check_99ecb89ee271_5 e :=
  complete_iff check_99ecb89ee271_5 e
example : tests check_99ecb89ee271_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第二十七条（节选）　县级以上人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况，
逐年办理
-/
def check_99ecb89ee271_27 : Rule := ⟨.period, "县级以上人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况"⟩
theorem rule_99ecb89ee271_27 (e : Evidence) :
    review check_99ecb89ee271_27 e = .complete ↔ fulfilled check_99ecb89ee271_27 e :=
  complete_iff check_99ecb89ee271_27 e
example : tests check_99ecb89ee271_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第十八条（节选）　二次供水单位应当定期进行水质检验，
周期办理
-/
def check_801b24a25628_18 : Rule := ⟨.period, "二次供水单位", "定期", "进行水质检验"⟩
theorem rule_801b24a25628_18 (e : Evidence) :
    review check_801b24a25628_18 e = .complete ↔ fulfilled check_801b24a25628_18 e :=
  complete_iff check_801b24a25628_18 e
example : tests check_801b24a25628_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第二十条（节选）　生活饮用水在生产、输送过程中被污染，可能危及人体健康时，有关责任单位或者责任人员应当立即采取措施，
立即办理
-/
def check_801b24a25628_20 : Rule := ⟨.time, "生活饮用水在生产、输送过程中被污染，可能危及人体健康时，有关责任单位或者责任人员", "立即", "采取措施"⟩
theorem rule_801b24a25628_20 (e : Evidence) :
    review check_801b24a25628_20 e = .complete ↔ fulfilled check_801b24a25628_20 e :=
  complete_iff check_801b24a25628_20 e
example : tests check_801b24a25628_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第三十二条（节选）　电梯发生事故时，使用单位应当立即按照应急预案采取措施，
立即办理
-/
def check_66b9ba44518c_32 : Rule := ⟨.time, "电梯发生事故时，使用单位", "立即", "按照应急预案采取措施"⟩
theorem rule_66b9ba44518c_32 (e : Evidence) :
    review check_66b9ba44518c_32 e = .complete ↔ fulfilled check_66b9ba44518c_32 e :=
  complete_iff check_66b9ba44518c_32 e
example : tests check_66b9ba44518c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第四十五条（节选）　电梯检验检测机构在检验检测中发现电梯存在安全隐患，应当书面告知电梯使用单位和维护保养单位立即采取措施消除隐患；
书面方式
-/
def check_66b9ba44518c_45 : Rule := ⟨.written, "电梯检验检测机构在检验检测中发现电梯存在安全隐患，", "书面", "告知电梯使用单位和维护保养单位立即采取措施消除隐患"⟩
theorem rule_66b9ba44518c_45 (e : Evidence) :
    review check_66b9ba44518c_45 e = .complete ↔ fulfilled check_66b9ba44518c_45 e :=
  complete_iff check_66b9ba44518c_45 e
example : tests check_66b9ba44518c_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第二十二条（节选）　对排查发现的疑难、复杂或者社会影响较大的矛盾纠纷，应当及时报告社会治安综合治理中心。
及时办理
-/
def check_5c30ecbae853_22 : Rule := ⟨.time, "对排查发现的疑难、复杂或者社会影响较大的矛盾纠纷，", "及时", "报告社会治安综合治理中心"⟩
theorem rule_5c30ecbae853_22 (e : Evidence) :
    review check_5c30ecbae853_22 e = .complete ↔ fulfilled check_5c30ecbae853_22 e :=
  complete_iff check_5c30ecbae853_22 e
example : tests check_5c30ecbae853_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第十七条（节选）　管道企业应当按照有关法律、行政法规的规定履行土地复垦义务，
依指定依据办理
-/
def check_6e85c9b5517a_17 : Rule := ⟨.basis, "管道企业", "按照有关法律、行政法规的规定", "履行土地复垦义务"⟩
theorem rule_6e85c9b5517a_17 (e : Evidence) :
    review check_6e85c9b5517a_17 e = .complete ↔ fulfilled check_6e85c9b5517a_17 e :=
  complete_iff check_6e85c9b5517a_17 e
example : tests check_6e85c9b5517a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第四条（节选）　勘查、开采矿产资源应当按照国家有关规定缴纳费用。
依指定依据办理
-/
def check_7d8b127ab40a_4 : Rule := ⟨.basis, "勘查、开采矿产资源", "按照国家有关规定", "缴纳费用"⟩
theorem rule_7d8b127ab40a_4 (e : Evidence) :
    review check_7d8b127ab40a_4 e = .complete ↔ fulfilled check_7d8b127ab40a_4 e :=
  complete_iff check_7d8b127ab40a_4 e
example : tests check_7d8b127ab40a_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d7a7c1cde
原文节选
第六条（节选）　对在粮食安全保障工作中做出突出贡献的单位和个人，应当按照国家规定给予表彰和奖励。
依指定依据办理
-/
def check_4955515a8833_6 : Rule := ⟨.basis, "对在粮食安全保障工作中做出突出贡献的单位和个人，", "按照国家规定", "给予表彰和奖励"⟩
theorem rule_4955515a8833_6 (e : Evidence) :
    review check_4955515a8833_6 e = .complete ↔ fulfilled check_4955515a8833_6 e :=
  complete_iff check_4955515a8833_6 e
example : tests check_4955515a8833_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第三十三条（节选）　严重精神障碍患者出院或者被解除强制医疗后，乡镇人民政府、街道办事处应当及时组织有关单位与患者监护人签订统一规范的看护协议。
及时办理
-/
def check_5022c4c628c6_33 : Rule := ⟨.time, "严重精神障碍患者出院或者被解除强制医疗后，乡镇人民政府、街道办事处", "及时", "组织有关单位与患者监护人签订统一规范的看护协议"⟩
theorem rule_5022c4c628c6_33 (e : Evidence) :
    review check_5022c4c628c6_33 e = .complete ↔ fulfilled check_5022c4c628c6_33 e :=
  complete_iff check_5022c4c628c6_33 e
example : tests check_5022c4c628c6_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第二十四条（节选）　在两湖水资源环境保护范围内发生环境污染或者生态环境破坏事件时，有关责任者及有关单位应当及时采取补救措施，
及时办理
-/
def check_cc8208665eda_24 : Rule := ⟨.time, "在两湖水资源环境保护范围内发生环境污染或者生态环境破坏事件时，有关责任者及有关单位", "及时", "采取补救措施"⟩
theorem rule_cc8208665eda_24 (e : Evidence) :
    review check_cc8208665eda_24 e = .complete ↔ fulfilled check_cc8208665eda_24 e :=
  complete_iff check_cc8208665eda_24 e
example : tests check_cc8208665eda_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第二十二条（节选）　文化和旅游（文物）部门应当及时派员赶赴现场，
及时办理
-/
def check_de3c6091d0b1_22 : Rule := ⟨.time, "文化和旅游（文物）部门", "及时", "派员赶赴现场"⟩
theorem rule_de3c6091d0b1_22 (e : Evidence) :
    review check_de3c6091d0b1_22 e = .complete ↔ fulfilled check_de3c6091d0b1_22 e :=
  complete_iff check_de3c6091d0b1_22 e
example : tests check_de3c6091d0b1_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第三十二条（节选）　政府统计机构和有关部门应当定期对统计人员进行法律、法规和职业道德教育，
周期办理
-/
def check_5cb2b48239ab_32 : Rule := ⟨.period, "政府统计机构和有关部门", "定期", "对统计人员进行法律、法规和职业道德教育"⟩
theorem rule_5cb2b48239ab_32 (e : Evidence) :
    review check_5cb2b48239ab_32 e = .complete ↔ fulfilled check_5cb2b48239ab_32 e :=
  complete_iff check_5cb2b48239ab_32 e
example : tests check_5cb2b48239ab_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第十条（节选）　对在茶产业发展中作出突出贡献的单位和个人，应当按照国家和省有关规定给予表彰、奖励。
依指定依据办理
-/
def check_4d625032bfb3_10 : Rule := ⟨.basis, "对在茶产业发展中作出突出贡献的单位和个人，", "按照国家和省有关规定", "给予表彰、奖励"⟩
theorem rule_4d625032bfb3_10 (e : Evidence) :
    review check_4d625032bfb3_10 e = .complete ↔ fulfilled check_4d625032bfb3_10 e :=
  complete_iff check_4d625032bfb3_10 e
example : tests check_4d625032bfb3_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第四十四条（节选）　发生或者可能发生突发水污染事故时，企业事业单位应当立即采取措施处理，
立即办理
-/
def check_346715be7abf_44 : Rule := ⟨.time, "发生或者可能发生突发水污染事故时，企业事业单位", "立即", "采取措施处理"⟩
theorem rule_346715be7abf_44 (e : Evidence) :
    review check_346715be7abf_44 e = .complete ↔ fulfilled check_346715be7abf_44 e :=
  complete_iff check_346715be7abf_44 e
example : tests check_346715be7abf_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第六十七条（节选）　本省与邻省建立健全赤水河流域生态环境联合预防预警机制，发现重大隐患和问题的，应当及时相互通报情况，
及时办理
-/
def check_346715be7abf_67 : Rule := ⟨.time, "本省与邻省建立健全赤水河流域生态环境联合预防预警机制，发现重大隐患和问题的，", "及时", "相互通报情况"⟩
theorem rule_346715be7abf_67 (e : Evidence) :
    review check_346715be7abf_67 e = .complete ↔ fulfilled check_346715be7abf_67 e :=
  complete_iff check_346715be7abf_67 e
example : tests check_346715be7abf_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第九条（节选）　省人民政府工业和信息化主管部门应当会同遵义市、毕节市人民政府开展对赤水河流域酱香型白酒产区保护规划实施情况的评估，
会同办理
-/
def check_8d2333d41077_9 : Rule := ⟨.joint, "省人民政府工业和信息化主管部门", "会同遵义市、毕节市人民政府", "开展对赤水河流域酱香型白酒产区保护规划实施情况的评估"⟩
theorem rule_8d2333d41077_9 (e : Evidence) :
    review check_8d2333d41077_9 e = .complete ↔ fulfilled check_8d2333d41077_9 e :=
  complete_iff check_8d2333d41077_9 e
example : tests check_8d2333d41077_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第三十条（节选）　赤水河流域县级以上人民政府市场监督管理部门应当会同有关部门建立健全酱香型白酒产品溯源体系。
会同办理
-/
def check_8d2333d41077_30 : Rule := ⟨.joint, "赤水河流域县级以上人民政府市场监督管理部门", "会同有关部门", "建立健全酱香型白酒产品溯源体系"⟩
theorem rule_8d2333d41077_30 (e : Evidence) :
    review check_8d2333d41077_30 e = .complete ↔ fulfilled check_8d2333d41077_30 e :=
  complete_iff check_8d2333d41077_30 e
example : tests check_8d2333d41077_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第十七条（节选）　客运车辆发车前应当按照有关规定做好安全检查。
依指定依据办理
-/
def check_af7c70afe5e8_17 : Rule := ⟨.basis, "客运车辆发车前", "按照有关规定", "做好安全检查"⟩
theorem rule_af7c70afe5e8_17 (e : Evidence) :
    review check_af7c70afe5e8_17 e = .complete ↔ fulfilled check_af7c70afe5e8_17 e :=
  complete_iff check_af7c70afe5e8_17 e
example : tests check_af7c70afe5e8_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第二十条（节选）　从事道路运输的车辆应当按照国家规定定期进行检测。
依指定依据办理
-/
def check_af7c70afe5e8_20 : Rule := ⟨.basis, "从事道路运输的车辆", "按照国家规定", "定期进行检测"⟩
theorem rule_af7c70afe5e8_20 (e : Evidence) :
    review check_af7c70afe5e8_20 e = .complete ↔ fulfilled check_af7c70afe5e8_20 e :=
  complete_iff check_af7c70afe5e8_20 e
example : tests check_af7c70afe5e8_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
