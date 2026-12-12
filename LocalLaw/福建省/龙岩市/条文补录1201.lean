import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第二十三条（节选）　已经建成的中小学校、幼儿园建设工程，未达到现行抗震设计规范标准的，应当按照国家有关规定进行抗震性能鉴定，
依指定依据办理
-/
def check_7629b2acbbe3_23 : Rule := ⟨.basis, "已经建成的中小学校、幼儿园建设工程，未达到现行抗震设计规范标准的，", "按照国家有关规定", "进行抗震性能鉴定"⟩
theorem rule_7629b2acbbe3_23 (e : Evidence) :
    review check_7629b2acbbe3_23 e = .complete ↔ fulfilled check_7629b2acbbe3_23 e :=
  complete_iff check_7629b2acbbe3_23 e
example : tests check_7629b2acbbe3_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第二十六条（节选）　教育主管部门应当及时接收配建的中小学校、幼儿园，
及时办理
-/
def check_7629b2acbbe3_26 : Rule := ⟨.time, "教育主管部门", "及时", "接收配建的中小学校、幼儿园"⟩
theorem rule_7629b2acbbe3_26 (e : Evidence) :
    review check_7629b2acbbe3_26 e = .complete ↔ fulfilled check_7629b2acbbe3_26 e :=
  complete_iff check_7629b2acbbe3_26 e
example : tests check_7629b2acbbe3_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第四十八条（节选）　法规公布后，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和常务委员会门户网站以及本市范围内发行的报纸刊载。
及时办理
-/
def check_b974e8d83f89_48 : Rule := ⟨.time, "法规公布后，法规文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报和常务委员会门户网站以及本市范围内发行的报纸刊载"⟩
theorem rule_b974e8d83f89_48 (e : Evidence) :
    review check_b974e8d83f89_48 e = .complete ↔ fulfilled check_b974e8d83f89_48 e :=
  complete_iff check_b974e8d83f89_48 e
example : tests check_b974e8d83f89_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第六十条（节选）　法制委员会或者有关专门委员会、常务委员会有关工作机构，收到审查要求或者审查建议后，应当及时提出初步审查意见。
及时办理
-/
def check_b974e8d83f89_60 : Rule := ⟨.time, "法制委员会或者有关专门委员会、常务委员会有关工作机构，收到审查要求或者审查建议后，", "及时", "提出初步审查意见"⟩
theorem rule_b974e8d83f89_60 (e : Evidence) :
    review check_b974e8d83f89_60 e = .complete ↔ fulfilled check_b974e8d83f89_60 e :=
  complete_iff check_b974e8d83f89_60 e
example : tests check_b974e8d83f89_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第十条（节选）　市、县两级人民政府对于在农村人居环境治理工作中做出显著成绩的单位和个人，应当按照国家和省有关规定给予表彰奖励。
依指定依据办理
-/
def check_3599a8bb4526_10 : Rule := ⟨.basis, "市、县两级人民政府对于在农村人居环境治理工作中做出显著成绩的单位和个人，", "按照国家和省有关规定", "给予表彰奖励"⟩
theorem rule_3599a8bb4526_10 (e : Evidence) :
    review check_3599a8bb4526_10 e = .complete ↔ fulfilled check_3599a8bb4526_10 e :=
  complete_iff check_3599a8bb4526_10 e
example : tests check_3599a8bb4526_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第十二条（节选）　市、县两级农业农村主管部门应当会同本级自然资源、住房和城乡建设等主管部门编制农村人居环境治理方案，
会同办理
-/
def check_3599a8bb4526_12 : Rule := ⟨.joint, "市、县两级农业农村主管部门", "会同本级自然资源、住房和城乡建设等主管部门", "编制农村人居环境治理方案"⟩
theorem rule_3599a8bb4526_12 (e : Evidence) :
    review check_3599a8bb4526_12 e = .complete ↔ fulfilled check_3599a8bb4526_12 e :=
  complete_iff check_3599a8bb4526_12 e
example : tests check_3599a8bb4526_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第十二条（节选）　在奇和洞遗址保护范围和建设控制地带内进行建设工程或者农业生产中，任何单位或者个人发现化石或者其他文化遗存的，应当立即停止作业、保护现场，
立即办理
-/
def check_dc40a8f26159_12 : Rule := ⟨.time, "在奇和洞遗址保护范围和建设控制地带内进行建设工程或者农业生产中，任何单位或者个人发现化石或者其他文化遗存的，", "立即", "停止作业、保护现场"⟩
theorem rule_dc40a8f26159_12 (e : Evidence) :
    review check_dc40a8f26159_12 e = .complete ↔ fulfilled check_dc40a8f26159_12 e :=
  complete_iff check_dc40a8f26159_12 e
example : tests check_dc40a8f26159_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第十九条（节选）　市、县（市、区）林长制工作机构应当向社会公开本级林长名单及其责任区域。
社会公开
-/
def check_76674ea6bbe2_19 : Rule := ⟨.publicNotice, "市、县（市、区）林长制工作机构", "向社会", "公开本级林长名单及其责任区域"⟩
theorem rule_76674ea6bbe2_19 (e : Evidence) :
    review check_76674ea6bbe2_19 e = .complete ↔ fulfilled check_76674ea6bbe2_19 e :=
  complete_iff check_76674ea6bbe2_19 e
example : tests check_76674ea6bbe2_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第十五条（节选）　市、县两级总河长、副总河长应当定期组织召开总河长会议，
周期办理
-/
def check_7a4ff55686e5_15 : Rule := ⟨.period, "市、县两级总河长、副总河长", "定期", "组织召开总河长会议"⟩
theorem rule_7a4ff55686e5_15 (e : Evidence) :
    review check_7a4ff55686e5_15 e = .complete ↔ fulfilled check_7a4ff55686e5_15 e :=
  complete_iff check_7a4ff55686e5_15 e
example : tests check_7a4ff55686e5_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第二十五条（节选）　市、县两级人民政府应当定期向本级人民代表大会常务委员会报告河湖管理、保护和治理工作。
周期办理
-/
def check_7a4ff55686e5_25 : Rule := ⟨.period, "市、县两级人民政府", "定期", "向本级人民代表大会常务委员会报告河湖管理、保护和治理工作"⟩
theorem rule_7a4ff55686e5_25 (e : Evidence) :
    review check_7a4ff55686e5_25 e = .complete ↔ fulfilled check_7a4ff55686e5_25 e :=
  complete_iff check_7a4ff55686e5_25 e
example : tests check_7a4ff55686e5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第十三条（节选）　市、县两级文化主管部门应当会同相关主管部门开展客家文化定期调查，
会同办理
-/
def check_c731c0733e39_13 : Rule := ⟨.joint, "市、县两级文化主管部门", "会同相关主管部门", "开展客家文化定期调查"⟩
theorem rule_c731c0733e39_13 (e : Evidence) :
    review check_c731c0733e39_13 e = .complete ↔ fulfilled check_c731c0733e39_13 e :=
  complete_iff check_c731c0733e39_13 e
example : tests check_c731c0733e39_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第十六条（节选）　列入保护名录的对象客观存续条件已经消失或者基本消失的，文化主管部门应当及时组织开展调查，
及时办理
-/
def check_c731c0733e39_16 : Rule := ⟨.time, "列入保护名录的对象客观存续条件已经消失或者基本消失的，文化主管部门", "及时", "组织开展调查"⟩
theorem rule_c731c0733e39_16 (e : Evidence) :
    review check_c731c0733e39_16 e = .complete ↔ fulfilled check_c731c0733e39_16 e :=
  complete_iff check_c731c0733e39_16 e
example : tests check_c731c0733e39_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第二十三条（节选）　经安全检测不合格的，设置人应当立即整修或者拆除。
立即办理
-/
def check_3da722b0da77_23 : Rule := ⟨.time, "经安全检测不合格的，设置人", "立即", "整修或者拆除"⟩
theorem rule_3da722b0da77_23 (e : Evidence) :
    review check_3da722b0da77_23 e = .complete ↔ fulfilled check_3da722b0da77_23 e :=
  complete_iff check_3da722b0da77_23 e
example : tests check_3da722b0da77_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第三十条（节选）　市、县（市、区）精神文明建设工作指导机构应当会同有关主管部门设立不文明行为曝光平台。
会同办理
-/
def check_6e514d429798_30 : Rule := ⟨.joint, "市、县（市、区）精神文明建设工作指导机构", "会同有关主管部门", "设立不文明行为曝光平台"⟩
theorem rule_6e514d429798_30 (e : Evidence) :
    review check_6e514d429798_30 e = .complete ↔ fulfilled check_6e514d429798_30 e :=
  complete_iff check_6e514d429798_30 e
example : tests check_6e514d429798_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当定期向本级人民代表大会常务委员会报告文明行为促进工作。
周期办理
-/
def check_6e514d429798_32 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "向本级人民代表大会常务委员会报告文明行为促进工作"⟩
theorem rule_6e514d429798_32 (e : Evidence) :
    review check_6e514d429798_32 e = .complete ↔ fulfilled check_6e514d429798_32 e :=
  complete_iff check_6e514d429798_32 e
example : tests check_6e514d429798_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第十九条（节选）　暴雨灾害预警信息发布前或者上级应急响应启动前即将发生或者已经发生暴雨灾害险情或灾情的，灾害发生地的乡镇人民政府、街道办事处应当及时启动预案，
及时办理
-/
def check_26d719a891ec_19 : Rule := ⟨.time, "暴雨灾害预警信息发布前或者上级应急响应启动前即将发生或者已经发生暴雨灾害险情或灾情的，灾害发生地的乡镇人民政府、街道办事处", "及时", "启动预案"⟩
theorem rule_26d719a891ec_19 (e : Evidence) :
    review check_26d719a891ec_19 e = .complete ↔ fulfilled check_26d719a891ec_19 e :=
  complete_iff check_26d719a891ec_19 e
example : tests check_26d719a891ec_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第二十五条（节选）　旅游景区、景点和游乐场所的经营、管理机构接到暴雨灾害预警信息后，应当及时向游客发布灾害风险提示，
及时办理
-/
def check_26d719a891ec_25 : Rule := ⟨.time, "旅游景区、景点和游乐场所的经营、管理机构接到暴雨灾害预警信息后，", "及时", "向游客发布灾害风险提示"⟩
theorem rule_26d719a891ec_25 (e : Evidence) :
    review check_26d719a891ec_25 e = .complete ↔ fulfilled check_26d719a891ec_25 e :=
  complete_iff check_26d719a891ec_25 e
example : tests check_26d719a891ec_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第三十三条（节选）　紧急情况下，具备应急避难条件的学校、文化体育场馆等场所的所有者或者管理者，应当依照法律规定提供相关设施和场地作为临时应急避难场所。
依指定依据办理
-/
def check_26d719a891ec_33 : Rule := ⟨.basis, "紧急情况下，具备应急避难条件的学校、文化体育场馆等场所的所有者或者管理者，", "依照法律规定", "提供相关设施和场地作为临时应急避难场所"⟩
theorem rule_26d719a891ec_33 (e : Evidence) :
    review check_26d719a891ec_33 e = .complete ↔ fulfilled check_26d719a891ec_33 e :=
  complete_iff check_26d719a891ec_33 e
example : tests check_26d719a891ec_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第七条（节选）　市生态环境主管部门应当会同有关主管部门编制汀江流域水生态环境保护规划，
会同办理
-/
def check_e2176cbef33e_7 : Rule := ⟨.joint, "市生态环境主管部门", "会同有关主管部门", "编制汀江流域水生态环境保护规划"⟩
theorem rule_e2176cbef33e_7 (e : Evidence) :
    review check_e2176cbef33e_7 e = .complete ↔ fulfilled check_e2176cbef33e_7 e :=
  complete_iff check_e2176cbef33e_7 e
example : tests check_e2176cbef33e_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第十四条（节选）　水行政主管部门应当会同发展和改革、财政等主管部门加强大中型灌排工程节水改造。
会同办理
-/
def check_e2176cbef33e_14 : Rule := ⟨.joint, "水行政主管部门", "会同发展和改革、财政等主管部门", "加强大中型灌排工程节水改造"⟩
theorem rule_e2176cbef33e_14 (e : Evidence) :
    review check_e2176cbef33e_14 e = .complete ↔ fulfilled check_e2176cbef33e_14 e :=
  complete_iff check_e2176cbef33e_14 e
example : tests check_e2176cbef33e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第四十六条（节选）　市、县（区）人民政府应当定期向本级人民代表大会或者其常务委员会报告本级人民政府汀江流域生态环境保护和修复工作等情况。
周期办理
-/
def check_e2176cbef33e_46 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "向本级人民代表大会或者其常务委员会报告本级人民政府汀江流域生态环境保护和修复工作等情况"⟩
theorem rule_e2176cbef33e_46 (e : Evidence) :
    review check_e2176cbef33e_46 e = .complete ↔ fulfilled check_e2176cbef33e_46 e :=
  complete_iff check_e2176cbef33e_46 e
example : tests check_e2176cbef33e_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文节选
第十三条（节选）　重大庆典活动需要举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当按照分级管理的规定向公安机关提出申请，
依指定依据办理
-/
def check_8d50c6508339_13 : Rule := ⟨.basis, "重大庆典活动需要举办焰火晚会或者其他大型焰火燃放活动的，主办单位", "按照分级管理的规定", "向公安机关提出申请"⟩
theorem rule_8d50c6508339_13 (e : Evidence) :
    review check_8d50c6508339_13 e = .complete ↔ fulfilled check_8d50c6508339_13 e :=
  complete_iff check_8d50c6508339_13 e
example : tests check_8d50c6508339_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文节选
第二十一条（节选）　接到举报的相关部门应当及时处理并答复举报人，
及时办理
-/
def check_8d50c6508339_21 : Rule := ⟨.time, "接到举报的相关部门", "及时", "处理并答复举报人"⟩
theorem rule_8d50c6508339_21 (e : Evidence) :
    review check_8d50c6508339_21 e = .complete ↔ fulfilled check_8d50c6508339_21 e :=
  complete_iff check_8d50c6508339_21 e
example : tests check_8d50c6508339_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第二十六条（节选）　所在地县级人民政府及其有关部门应当及时采取应急措施，
及时办理
-/
def check_099bab24fe28_26 : Rule := ⟨.time, "所在地县级人民政府及其有关部门", "及时", "采取应急措施"⟩
theorem rule_099bab24fe28_26 (e : Evidence) :
    review check_099bab24fe28_26 e = .complete ↔ fulfilled check_099bab24fe28_26 e :=
  complete_iff check_099bab24fe28_26 e
example : tests check_099bab24fe28_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当定期向社会公开饮用水水源保护目标任务完成情况，
周期办理
-/
def check_c2062644816b_26 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "向社会公开饮用水水源保护目标任务完成情况"⟩
theorem rule_c2062644816b_26 (e : Evidence) :
    review check_c2062644816b_26 e = .complete ↔ fulfilled check_c2062644816b_26 e :=
  complete_iff check_c2062644816b_26 e
example : tests check_c2062644816b_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第三十三条（节选）　生态环境主管部门应当会同水行政、住房和城乡建设、农业农村、自然资源、林业、公安等部门开展现场检查和联合执法。
会同办理
-/
def check_c2062644816b_33 : Rule := ⟨.joint, "生态环境主管部门", "会同水行政、住房和城乡建设、农业农村、自然资源、林业、公安等部门", "开展现场检查和联合执法"⟩
theorem rule_c2062644816b_33 (e : Evidence) :
    review check_c2062644816b_33 e = .complete ↔ fulfilled check_c2062644816b_33 e :=
  complete_iff check_c2062644816b_33 e
example : tests check_c2062644816b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
