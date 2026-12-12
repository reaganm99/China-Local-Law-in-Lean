import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第六十三条（节选）　异议登记期间，不动产登记簿上记载的权利人以及第三人因处分权利申请登记的，不动产登记机构应当书面告知申请人该权利已经存在异议登记的有关事项。
书面方式
-/
def check_33d26e8efb13_63 : Rule := ⟨.written, "异议登记期间，不动产登记簿上记载的权利人以及第三人因处分权利申请登记的，不动产登记机构", "书面", "告知申请人该权利已经存在异议登记的有关事项"⟩
theorem rule_33d26e8efb13_63 (e : Evidence) :
    review check_33d26e8efb13_63 e = .complete ↔ fulfilled check_33d26e8efb13_63 e :=
  complete_iff check_33d26e8efb13_63 e
example : tests check_33d26e8efb13_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第六十六条（节选）　协助执行通知书或者决定书载明的不动产权利人、范围和内容不明确的，或者与不动产登记簿记载的内容不一致的，不动产登记机构应当书面告知有关司法机关或者行政机关。
书面方式
-/
def check_33d26e8efb13_66 : Rule := ⟨.written, "协助执行通知书或者决定书载明的不动产权利人、范围和内容不明确的，或者与不动产登记簿记载的内容不一致的，不动产登记机构", "书面", "告知有关司法机关或者行政机关"⟩
theorem rule_33d26e8efb13_66 (e : Evidence) :
    review check_33d26e8efb13_66 e = .complete ↔ fulfilled check_33d26e8efb13_66 e :=
  complete_iff check_33d26e8efb13_66 e
example : tests check_33d26e8efb13_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第十一条（节选）　市知识产权部门应当会同发展改革、科技、工业和信息化、商务、卫生健康等部门建立专利导航制度，
会同办理
-/
def check_2e1a026705c4_11 : Rule := ⟨.joint, "市知识产权部门", "会同发展改革、科技、工业和信息化、商务、卫生健康等部门", "建立专利导航制度"⟩
theorem rule_2e1a026705c4_11 (e : Evidence) :
    review check_2e1a026705c4_11 e = .complete ↔ fulfilled check_2e1a026705c4_11 e :=
  complete_iff check_2e1a026705c4_11 e
example : tests check_2e1a026705c4_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第二十五条（节选）　市知识产权部门应当会同统计等有关部门建立健全专利指标统计监测制度和评价制度，
会同办理
-/
def check_2e1a026705c4_25 : Rule := ⟨.joint, "市知识产权部门", "会同统计等有关部门", "建立健全专利指标统计监测制度和评价制度"⟩
theorem rule_2e1a026705c4_25 (e : Evidence) :
    review check_2e1a026705c4_25 e = .complete ↔ fulfilled check_2e1a026705c4_25 e :=
  complete_iff check_2e1a026705c4_25 e
example : tests check_2e1a026705c4_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第十八条（节选）　社区卫生服务中心、乡镇卫生院应当按照有关规定提供治未病服务。
依指定依据办理
-/
def check_fe8bfe3d2452_18 : Rule := ⟨.basis, "社区卫生服务中心、乡镇卫生院", "按照有关规定", "提供治未病服务"⟩
theorem rule_fe8bfe3d2452_18 (e : Evidence) :
    review check_fe8bfe3d2452_18 e = .complete ↔ fulfilled check_fe8bfe3d2452_18 e :=
  complete_iff check_fe8bfe3d2452_18 e
example : tests check_fe8bfe3d2452_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第十九条（节选）　社区卫生服务中心、乡镇卫生院应当按照有关规定提供中医康复服务。
依指定依据办理
-/
def check_fe8bfe3d2452_19 : Rule := ⟨.basis, "社区卫生服务中心、乡镇卫生院", "按照有关规定", "提供中医康复服务"⟩
theorem rule_fe8bfe3d2452_19 (e : Evidence) :
    review check_fe8bfe3d2452_19 e = .complete ↔ fulfilled check_fe8bfe3d2452_19 e :=
  complete_iff check_fe8bfe3d2452_19 e
example : tests check_fe8bfe3d2452_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第五十一条（节选）　市中医药主管部门应当会同市市场监管、药监等部门加强中医药标准化建设，
会同办理
-/
def check_fe8bfe3d2452_51 : Rule := ⟨.joint, "市中医药主管部门", "会同市市场监管、药监等部门", "加强中医药标准化建设"⟩
theorem rule_fe8bfe3d2452_51 (e : Evidence) :
    review check_fe8bfe3d2452_51 e = .complete ↔ fulfilled check_fe8bfe3d2452_51 e :=
  complete_iff check_fe8bfe3d2452_51 e
example : tests check_fe8bfe3d2452_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第十六条（节选）　登记机构应当及时予以变更或者撤销。
及时办理
-/
def check_d49b3a6daff5_16 : Rule := ⟨.time, "登记机构", "及时", "予以变更或者撤销"⟩
theorem rule_d49b3a6daff5_16 (e : Evidence) :
    review check_d49b3a6daff5_16 e = .complete ↔ fulfilled check_d49b3a6daff5_16 e :=
  complete_iff check_d49b3a6daff5_16 e
example : tests check_d49b3a6daff5_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第二十二条（节选）　区卫生健康主管部门应当会同有关部门加强对托育机构的监督管理。
会同办理
-/
def check_a0fc0b3c2f55_22 : Rule := ⟨.joint, "区卫生健康主管部门", "会同有关部门", "加强对托育机构的监督管理"⟩
theorem rule_a0fc0b3c2f55_22 (e : Evidence) :
    review check_a0fc0b3c2f55_22 e = .complete ↔ fulfilled check_a0fc0b3c2f55_22 e :=
  complete_iff check_a0fc0b3c2f55_22 e
example : tests check_a0fc0b3c2f55_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第二十一条（节选）　人工影响天气工作中发生生产安全事故的，应当及时启动应急预案，
及时办理
-/
def check_f6cb13ad1e55_21 : Rule := ⟨.time, "人工影响天气工作中发生生产安全事故的，", "及时", "启动应急预案"⟩
theorem rule_f6cb13ad1e55_21 (e : Evidence) :
    review check_f6cb13ad1e55_21 e = .complete ↔ fulfilled check_f6cb13ad1e55_21 e :=
  complete_iff check_f6cb13ad1e55_21 e
example : tests check_f6cb13ad1e55_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第四十七条（节选）　市和区人民政府应当按照有关规定建立熟悉政策、精通业务、善于沟通的人才服务专员队伍，
依指定依据办理
-/
def check_78f151ec4977_47 : Rule := ⟨.basis, "市和区人民政府", "按照有关规定", "建立熟悉政策、精通业务、善于沟通的人才服务专员队伍"⟩
theorem rule_78f151ec4977_47 (e : Evidence) :
    review check_78f151ec4977_47 e = .complete ↔ fulfilled check_78f151ec4977_47 e :=
  complete_iff check_78f151ec4977_47 e
example : tests check_78f151ec4977_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第三十五条（节选）　代表工作机构应当每年向市人民代表大会常务委员会报告市人民代表大会会议期间和闭会期间代表建议、批评和意见工作情况，
逐年办理
-/
def check_6d1388a5ca37_35 : Rule := ⟨.period, "代表工作机构", "每年", "向市人民代表大会常务委员会报告市人民代表大会会议期间和闭会期间代表建议、批评和意见工作情况"⟩
theorem rule_6d1388a5ca37_35 (e : Evidence) :
    review check_6d1388a5ca37_35 e = .complete ↔ fulfilled check_6d1388a5ca37_35 e :=
  complete_iff check_6d1388a5ca37_35 e
example : tests check_6d1388a5ca37_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第二十条（节选）　市人大常委会会议审议任命案，应当按照有关规定组织拟任命人员到场，
依指定依据办理
-/
def check_989fe93b7488_20 : Rule := ⟨.basis, "市人大常委会会议审议任命案，", "按照有关规定", "组织拟任命人员到场"⟩
theorem rule_989fe93b7488_20 (e : Evidence) :
    review check_989fe93b7488_20 e = .complete ↔ fulfilled check_989fe93b7488_20 e :=
  complete_iff check_989fe93b7488_20 e
example : tests check_989fe93b7488_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会公示地方性法规案办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb
原文节选
第九条（节选）　市人大常委会法制工作机构应当及时收集整理各方面对法规草案的意见，
及时办理
-/
def check_732543c7aafd_9 : Rule := ⟨.time, "市人大常委会法制工作机构", "及时", "收集整理各方面对法规草案的意见"⟩
theorem rule_732543c7aafd_9 (e : Evidence) :
    review check_732543c7aafd_9 e = .complete ↔ fulfilled check_732543c7aafd_9 e :=
  complete_iff check_732543c7aafd_9 e
example : tests check_732543c7aafd_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第四十七条（节选）　法规、规章、规范性文件的制定机关应当及时在数据库中完成规范性文件的上传、发布、清理、更新等工作，
及时办理
-/
def check_0c36f6d1d318_47 : Rule := ⟨.time, "法规、规章、规范性文件的制定机关", "及时", "在数据库中完成规范性文件的上传、发布、清理、更新等工作"⟩
theorem rule_0c36f6d1d318_47 (e : Evidence) :
    review check_0c36f6d1d318_47 e = .complete ↔ fulfilled check_0c36f6d1d318_47 e :=
  complete_iff check_0c36f6d1d318_47 e
example : tests check_0c36f6d1d318_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第四十六条（节选）　提名人应当如实介绍所提名的候选人的情况，
如实提供
-/
def check_afc2181346ad_46 : Rule := ⟨.truthful, "提名人", "如实", "介绍所提名的候选人的情况"⟩
theorem rule_afc2181346ad_46 (e : Evidence) :
    review check_afc2181346ad_46 e = .complete ↔ fulfilled check_afc2181346ad_46 e :=
  complete_iff check_afc2181346ad_46 e
example : tests check_afc2181346ad_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第七十四条（节选）　市人民代表大会通过的决议、决定和发布的公告等，应当及时在市人民代表大会常务委员会公报和网站以及《天津日报》上刊载。
及时办理
-/
def check_afc2181346ad_74 : Rule := ⟨.time, "市人民代表大会通过的决议、决定和发布的公告等，", "及时", "在市人民代表大会常务委员会公报和网站以及《天津日报》上刊载"⟩
theorem rule_afc2181346ad_74 (e : Evidence) :
    review check_afc2181346ad_74 e = .complete ↔ fulfilled check_afc2181346ad_74 e :=
  complete_iff check_afc2181346ad_74 e
example : tests check_afc2181346ad_74 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第二十二条（节选）　劳动行政部门应当及时协调处理，
及时办理
-/
def check_47fa301e08d2_22 : Rule := ⟨.time, "劳动行政部门", "及时", "协调处理"⟩
theorem rule_47fa301e08d2_22 (e : Evidence) :
    review check_47fa301e08d2_22 e = .complete ↔ fulfilled check_47fa301e08d2_22 e :=
  complete_iff check_47fa301e08d2_22 e
example : tests check_47fa301e08d2_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第三十八条（节选）　市住房公积金管理中心应当每年定期向市财政部门和市住房公积金管理委员会报送财务报告。
逐年办理
-/
def check_545467a8a381_38 : Rule := ⟨.period, "市住房公积金管理中心", "每年", "定期向市财政部门和市住房公积金管理委员会报送财务报告"⟩
theorem rule_545467a8a381_38 (e : Evidence) :
    review check_545467a8a381_38 e = .complete ↔ fulfilled check_545467a8a381_38 e :=
  complete_iff check_545467a8a381_38 e
example : tests check_545467a8a381_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第二十条（节选）　单位和个人新装用电、临时用电、变更用电或者终止用电，应当按照国家和本市有关规定向供电企业办理相关手续。
依指定依据办理
-/
def check_1932c9dd51bc_20 : Rule := ⟨.basis, "单位和个人新装用电、临时用电、变更用电或者终止用电，", "按照国家和本市有关规定", "向供电企业办理相关手续"⟩
theorem rule_1932c9dd51bc_20 (e : Evidence) :
    review check_1932c9dd51bc_20 e = .complete ↔ fulfilled check_1932c9dd51bc_20 e :=
  complete_iff check_1932c9dd51bc_20 e
example : tests check_1932c9dd51bc_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第十七条（节选）　人力资源社会保障行政管理部门应当及时依法办理。
及时办理
-/
def check_fd08311c2ccb_17 : Rule := ⟨.time, "人力资源社会保障行政管理部门", "及时", "依法办理"⟩
theorem rule_fd08311c2ccb_17 (e : Evidence) :
    review check_fd08311c2ccb_17 e = .complete ↔ fulfilled check_fd08311c2ccb_17 e :=
  complete_iff check_fd08311c2ccb_17 e
example : tests check_fd08311c2ccb_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第四十条（节选）　中小企业发展促进部门应当会同有关部门组织搭建中小企业与大企业之间的经济技术交流、协作活动平台，
会同办理
-/
def check_fd08311c2ccb_40 : Rule := ⟨.joint, "中小企业发展促进部门", "会同有关部门", "组织搭建中小企业与大企业之间的经济技术交流、协作活动平台"⟩
theorem rule_fd08311c2ccb_40 (e : Evidence) :
    review check_fd08311c2ccb_40 e = .complete ↔ fulfilled check_fd08311c2ccb_40 e :=
  complete_iff check_fd08311c2ccb_40 e
example : tests check_fd08311c2ccb_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第四十七条（节选）　中小企业发展促进部门应当会同有关部门编制中小企业年度发展报告，
会同办理
-/
def check_fd08311c2ccb_47 : Rule := ⟨.joint, "中小企业发展促进部门", "会同有关部门", "编制中小企业年度发展报告"⟩
theorem rule_fd08311c2ccb_47 (e : Evidence) :
    review check_fd08311c2ccb_47 e = .complete ↔ fulfilled check_fd08311c2ccb_47 e :=
  complete_iff check_fd08311c2ccb_47 e
example : tests check_fd08311c2ccb_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第三十九条（节选）　发生数据安全事件时，相关企业应当立即采取处置措施，
立即办理
-/
def check_2deb94a4c7e5_39 : Rule := ⟨.time, "发生数据安全事件时，相关企业", "立即", "采取处置措施"⟩
theorem rule_2deb94a4c7e5_39 (e : Evidence) :
    review check_2deb94a4c7e5_39 e = .complete ↔ fulfilled check_2deb94a4c7e5_39 e :=
  complete_iff check_2deb94a4c7e5_39 e
example : tests check_2deb94a4c7e5_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第三十五条（节选）　市和区体育主管部门应当会同有关部门加强对公共体育设施开放使用的评估督导，
会同办理
-/
def check_ccea61a72eec_35 : Rule := ⟨.joint, "市和区体育主管部门", "会同有关部门", "加强对公共体育设施开放使用的评估督导"⟩
theorem rule_ccea61a72eec_35 (e : Evidence) :
    review check_ccea61a72eec_35 e = .complete ↔ fulfilled check_ccea61a72eec_35 e :=
  complete_iff check_ccea61a72eec_35 e
example : tests check_ccea61a72eec_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第二十一条（节选）　市文化主管部门应当会同有关部门制定基层综合性文化服务中心建设与服务规则，
会同办理
-/
def check_41fc1e2ce7db_21 : Rule := ⟨.joint, "市文化主管部门", "会同有关部门", "制定基层综合性文化服务中心建设与服务规则"⟩
theorem rule_41fc1e2ce7db_21 (e : Evidence) :
    review check_41fc1e2ce7db_21 e = .complete ↔ fulfilled check_41fc1e2ce7db_21 e :=
  complete_iff check_41fc1e2ce7db_21 e
example : tests check_41fc1e2ce7db_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第四十条（节选）　文化等主管部门应当定期对从事公共文化服务的管理人员、专业技术人员等进行培训，
周期办理
-/
def check_41fc1e2ce7db_40 : Rule := ⟨.period, "文化等主管部门", "定期", "对从事公共文化服务的管理人员、专业技术人员等进行培训"⟩
theorem rule_41fc1e2ce7db_40 (e : Evidence) :
    review check_41fc1e2ce7db_40 e = .complete ↔ fulfilled check_41fc1e2ce7db_40 e :=
  complete_iff check_41fc1e2ce7db_40 e
example : tests check_41fc1e2ce7db_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第十一条（节选）　对在公共消防设施管理工作中做出突出贡献的单位和个人，应当按照国家及本市有关规定给予表彰、奖励。
依指定依据办理
-/
def check_dfe24e93943f_11 : Rule := ⟨.basis, "对在公共消防设施管理工作中做出突出贡献的单位和个人，", "按照国家及本市有关规定", "给予表彰、奖励"⟩
theorem rule_dfe24e93943f_11 (e : Evidence) :
    review check_dfe24e93943f_11 e = .complete ↔ fulfilled check_dfe24e93943f_11 e :=
  complete_iff check_dfe24e93943f_11 e
example : tests check_dfe24e93943f_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第十四条（节选）　消防安全重点单位、火灾高危单位应当按照国家和本市有关规定建立单位专职消防队或者微型消防站。
依指定依据办理
-/
def check_dfe24e93943f_14 : Rule := ⟨.basis, "消防安全重点单位、火灾高危单位", "按照国家和本市有关规定", "建立单位专职消防队或者微型消防站"⟩
theorem rule_dfe24e93943f_14 (e : Evidence) :
    review check_dfe24e93943f_14 e = .complete ↔ fulfilled check_dfe24e93943f_14 e :=
  complete_iff check_dfe24e93943f_14 e
example : tests check_dfe24e93943f_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第十二条（节选）　占地面积较大、适于应急避险的公园，应当按照规划和有关规定设置相关应急避险设施。
依指定依据办理
-/
def check_f36e820925ef_12 : Rule := ⟨.basis, "占地面积较大、适于应急避险的公园，", "按照规划和有关规定", "设置相关应急避险设施"⟩
theorem rule_f36e820925ef_12 (e : Evidence) :
    review check_f36e820925ef_12 e = .complete ↔ fulfilled check_f36e820925ef_12 e :=
  complete_iff check_f36e820925ef_12 e
example : tests check_f36e820925ef_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第三十六条（节选）　车辆在公路上发生交通事故造成公路及其附属设施损坏的，公路管理部门应当及时勘验损失，
及时办理
-/
def check_14204e7dde11_36 : Rule := ⟨.time, "车辆在公路上发生交通事故造成公路及其附属设施损坏的，公路管理部门", "及时", "勘验损失"⟩
theorem rule_14204e7dde11_36 (e : Evidence) :
    review check_14204e7dde11_36 e = .complete ↔ fulfilled check_14204e7dde11_36 e :=
  complete_iff check_14204e7dde11_36 e
example : tests check_14204e7dde11_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第四十二条（节选）　区农业机械化主管部门应当定期对机动植保机械、机动脱粒机、微耕机、卷帘机、插秧机、铡草机、饲料粉碎机等可能危及人身财产安全的农业机械进行免费实地安全检验，
周期办理
-/
def check_140d55b85f46_42 : Rule := ⟨.period, "区农业机械化主管部门", "定期", "对机动植保机械、机动脱粒机、微耕机、卷帘机、插秧机、铡草机、饲料粉碎机等可能危及人身财产安全的农业机械进行免费实地安全检验"⟩
theorem rule_140d55b85f46_42 (e : Evidence) :
    review check_140d55b85f46_42 e = .complete ↔ fulfilled check_140d55b85f46_42 e :=
  complete_iff check_140d55b85f46_42 e
example : tests check_140d55b85f46_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第十二条（节选）　农民专业合作社成员应当按照章程规定履行出资义务。
依指定依据办理
-/
def check_d0155772349b_12 : Rule := ⟨.basis, "农民专业合作社成员", "按照章程规定", "履行出资义务"⟩
theorem rule_d0155772349b_12 (e : Evidence) :
    review check_d0155772349b_12 e = .complete ↔ fulfilled check_d0155772349b_12 e :=
  complete_iff check_d0155772349b_12 e
example : tests check_d0155772349b_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第三十三条（节选）　工业和信息化行政管理部门应当会同农业行政管理部门加强农民专业合作社信息化建设。
会同办理
-/
def check_d0155772349b_33 : Rule := ⟨.joint, "工业和信息化行政管理部门", "会同农业行政管理部门", "加强农民专业合作社信息化建设"⟩
theorem rule_d0155772349b_33 (e : Evidence) :
    review check_d0155772349b_33 e = .complete ↔ fulfilled check_d0155772349b_33 e :=
  complete_iff check_d0155772349b_33 e
example : tests check_d0155772349b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第二十条（节选）　农药监督管理机构应当定期向社会公布卫生杀虫剂产品的质量信息。
周期办理
-/
def check_adb92337add6_20 : Rule := ⟨.period, "农药监督管理机构", "定期", "向社会公布卫生杀虫剂产品的质量信息"⟩
theorem rule_adb92337add6_20 (e : Evidence) :
    review check_adb92337add6_20 e = .complete ↔ fulfilled check_adb92337add6_20 e :=
  complete_iff check_adb92337add6_20 e
example : tests check_adb92337add6_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第三十二条（节选）　在本市发生农药中毒事故的，应当立即报告公安机关、卫生和农业行政主管部门，
立即办理
-/
def check_adb92337add6_32 : Rule := ⟨.time, "在本市发生农药中毒事故的，", "立即", "报告公安机关、卫生和农业行政主管部门"⟩
theorem rule_adb92337add6_32 (e : Evidence) :
    review check_adb92337add6_32 e = .complete ↔ fulfilled check_adb92337add6_32 e :=
  complete_iff check_adb92337add6_32 e
example : tests check_adb92337add6_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第三十六条（节选）　在本市发布农药广告，应当按照国家有关规定向市农业行政主管部门提出申请，
依指定依据办理
-/
def check_adb92337add6_36 : Rule := ⟨.basis, "在本市发布农药广告，", "按照国家有关规定", "向市农业行政主管部门提出申请"⟩
theorem rule_adb92337add6_36 (e : Evidence) :
    review check_adb92337add6_36 e = .complete ↔ fulfilled check_adb92337add6_36 e :=
  complete_iff check_adb92337add6_36 e
example : tests check_adb92337add6_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第二十二条（节选）　简易程序听证会结束后，应当及时形成听证报告，
及时办理
-/
def check_e57897d929e7_22 : Rule := ⟨.time, "简易程序听证会结束后，", "及时", "形成听证报告"⟩
theorem rule_e57897d929e7_22 (e : Evidence) :
    review check_e57897d929e7_22 e = .complete ↔ fulfilled check_e57897d929e7_22 e :=
  complete_iff check_e57897d929e7_22 e
example : tests check_e57897d929e7_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第四十三条（节选）　跨省、自治区、直辖市引进本市的种用、乳用动物到达目的地后，货主应当按照国家规定对引进的种用、乳用动物进行隔离观察。
依指定依据办理
-/
def check_1be1187dbca8_43 : Rule := ⟨.basis, "跨省、自治区、直辖市引进本市的种用、乳用动物到达目的地后，货主", "按照国家规定", "对引进的种用、乳用动物进行隔离观察"⟩
theorem rule_1be1187dbca8_43 (e : Evidence) :
    review check_1be1187dbca8_43 e = .complete ↔ fulfilled check_1be1187dbca8_43 e :=
  complete_iff check_1be1187dbca8_43 e
example : tests check_1be1187dbca8_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第十三条（节选）　劳动保障行政部门依法进行劳动保障监察时，用人单位和有关机构应当如实反映情况，
如实提供
-/
def check_fdd56c4e47df_13 : Rule := ⟨.truthful, "劳动保障行政部门依法进行劳动保障监察时，用人单位和有关机构", "如实", "反映情况"⟩
theorem rule_fdd56c4e47df_13 (e : Evidence) :
    review check_fdd56c4e47df_13 e = .complete ↔ fulfilled check_fdd56c4e47df_13 e :=
  complete_iff check_fdd56c4e47df_13 e
example : tests check_fdd56c4e47df_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第九条（节选）　选举委员会应当及时公布选举信息。
及时办理
-/
def check_6c08b68ed8d9_9 : Rule := ⟨.time, "选举委员会", "及时", "公布选举信息"⟩
theorem rule_6c08b68ed8d9_9 (e : Evidence) :
    review check_6c08b68ed8d9_9 e = .complete ↔ fulfilled check_6c08b68ed8d9_9 e :=
  complete_iff check_6c08b68ed8d9_9 e
example : tests check_6c08b68ed8d9_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第二十六条（节选）　发生医疗纠纷后，医疗机构应当如实向医疗责任保险承保公司提供医疗纠纷的有关情况，
如实提供
-/
def check_d66391822e46_26 : Rule := ⟨.truthful, "发生医疗纠纷后，医疗机构", "如实", "向医疗责任保险承保公司提供医疗纠纷的有关情况"⟩
theorem rule_d66391822e46_26 (e : Evidence) :
    review check_d66391822e46_26 e = .complete ↔ fulfilled check_d66391822e46_26 e :=
  complete_iff check_d66391822e46_26 e
example : tests check_d66391822e46_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第十二条（节选）　医院保安人员巡查时发现可能扰乱医院正常医疗秩序的情况，应当及时向医院保卫部门、警务室或者公安机关报告，
及时办理
-/
def check_2fec6f709158_12 : Rule := ⟨.time, "医院保安人员巡查时发现可能扰乱医院正常医疗秩序的情况，", "及时", "向医院保卫部门、警务室或者公安机关报告"⟩
theorem rule_2fec6f709158_12 (e : Evidence) :
    review check_2fec6f709158_12 e = .complete ↔ fulfilled check_2fec6f709158_12 e :=
  complete_iff check_2fec6f709158_12 e
example : tests check_2fec6f709158_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第十四条（节选）　发生破坏医院安全秩序的事件后，医院应当及时启动应急预案，
及时办理
-/
def check_2fec6f709158_14 : Rule := ⟨.time, "发生破坏医院安全秩序的事件后，医院", "及时", "启动应急预案"⟩
theorem rule_2fec6f709158_14 (e : Evidence) :
    review check_2fec6f709158_14 e = .complete ↔ fulfilled check_2fec6f709158_14 e :=
  complete_iff check_2fec6f709158_14 e
example : tests check_2fec6f709158_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第三十三条（节选）　市和区侨务部门接到华侨投诉后，对属于本部门职责范围的事项，应当及时处理并反馈结果；
及时办理
-/
def check_afcb3a1cbe7d_33 : Rule := ⟨.time, "市和区侨务部门接到华侨投诉后，对属于本部门职责范围的事项，", "及时", "处理并反馈结果"⟩
theorem rule_afcb3a1cbe7d_33 (e : Evidence) :
    review check_afcb3a1cbe7d_33 e = .complete ↔ fulfilled check_afcb3a1cbe7d_33 e :=
  complete_iff check_afcb3a1cbe7d_33 e
example : tests check_afcb3a1cbe7d_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第二十八条（节选）　区房地产行政管理部门应当及时派人进行现场指导。
及时办理
-/
def check_69180cb24895_28 : Rule := ⟨.time, "区房地产行政管理部门", "及时", "派人进行现场指导"⟩
theorem rule_69180cb24895_28 (e : Evidence) :
    review check_69180cb24895_28 e = .complete ↔ fulfilled check_69180cb24895_28 e :=
  complete_iff check_69180cb24895_28 e
example : tests check_69180cb24895_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第二十条（节选）　机关、事业单位以及宾馆、饭店等相关企业在食品加工、饮食服务、单位供餐等活动中产生的厨余垃圾，应当按照国家和本市有关规定支付相关费用。
依指定依据办理
-/
def check_6a6e1f1f0643_20 : Rule := ⟨.basis, "机关、事业单位以及宾馆、饭店等相关企业在食品加工、饮食服务、单位供餐等活动中产生的厨余垃圾，", "按照国家和本市有关规定", "支付相关费用"⟩
theorem rule_6a6e1f1f0643_20 (e : Evidence) :
    review check_6a6e1f1f0643_20 e = .complete ↔ fulfilled check_6a6e1f1f0643_20 e :=
  complete_iff check_6a6e1f1f0643_20 e
example : tests check_6a6e1f1f0643_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第三十八条（节选）　区司法行政部门受理投诉后，应当按照相关规定进行调查，
依指定依据办理
-/
def check_ee98dc9bc782_38 : Rule := ⟨.basis, "区司法行政部门受理投诉后，", "按照相关规定", "进行调查"⟩
theorem rule_ee98dc9bc782_38 (e : Evidence) :
    review check_ee98dc9bc782_38 e = .complete ↔ fulfilled check_ee98dc9bc782_38 e :=
  complete_iff check_ee98dc9bc782_38 e
example : tests check_ee98dc9bc782_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第二十七条（节选）　因挖损、塌陷、压占等造成土地破坏，用地单位和个人应当按照国家有关规定进行复垦；
依指定依据办理
-/
def check_a4b35057b5bb_27 : Rule := ⟨.basis, "因挖损、塌陷、压占等造成土地破坏，用地单位和个人", "按照国家有关规定", "进行复垦"⟩
theorem rule_a4b35057b5bb_27 (e : Evidence) :
    review check_a4b35057b5bb_27 e = .complete ↔ fulfilled check_a4b35057b5bb_27 e :=
  complete_iff check_a4b35057b5bb_27 e
example : tests check_a4b35057b5bb_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第六十一条（节选）　市或者区规划资源部门应当会同财政部门编制年度土地储备计划，
会同办理
-/
def check_a4b35057b5bb_61 : Rule := ⟨.joint, "市或者区规划资源部门", "会同财政部门", "编制年度土地储备计划"⟩
theorem rule_a4b35057b5bb_61 (e : Evidence) :
    review check_a4b35057b5bb_61 e = .complete ↔ fulfilled check_a4b35057b5bb_61 e :=
  complete_iff check_a4b35057b5bb_61 e
example : tests check_a4b35057b5bb_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第十四条（节选）　农业农村、规划和自然资源、林业部门应当会同生态环境主管部门按照国家规定开展农用地地块重点监测。
会同办理
-/
def check_3edf90c2581f_14 : Rule := ⟨.joint, "农业农村、规划和自然资源、林业部门", "会同生态环境主管部门", "按照国家规定开展农用地地块重点监测"⟩
theorem rule_3edf90c2581f_14 (e : Evidence) :
    review check_3edf90c2581f_14 e = .complete ↔ fulfilled check_3edf90c2581f_14 e :=
  complete_iff check_3edf90c2581f_14 e
example : tests check_3edf90c2581f_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第二十三条（节选）　生态环境主管部门应当会同农业农村、水务部门加强对农田灌溉用水水质的管理，
会同办理
-/
def check_3edf90c2581f_23 : Rule := ⟨.joint, "生态环境主管部门", "会同农业农村、水务部门", "加强对农田灌溉用水水质的管理"⟩
theorem rule_3edf90c2581f_23 (e : Evidence) :
    review check_3edf90c2581f_23 e = .complete ↔ fulfilled check_3edf90c2581f_23 e :=
  complete_iff check_3edf90c2581f_23 e
example : tests check_3edf90c2581f_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第三十三条（节选）　市农业农村、规划和自然资源部门应当会同市生态环境主管部门按照土壤污染程度和相关标准，
会同办理
-/
def check_3edf90c2581f_33 : Rule := ⟨.joint, "市农业农村、规划和自然资源部门", "会同市生态环境主管部门", "按照土壤污染程度和相关标准"⟩
theorem rule_3edf90c2581f_33 (e : Evidence) :
    review check_3edf90c2581f_33 e = .complete ↔ fulfilled check_3edf90c2581f_33 e :=
  complete_iff check_3edf90c2581f_33 e
example : tests check_3edf90c2581f_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第三十八条（节选）　对土壤污染状况普查、详查和监测、现场检查表明有土壤污染风险的农用地地块，农业农村、规划和自然资源、林业部门应当会同生态环境主管部门组织开展农用地土壤污染状况调查。
会同办理
-/
def check_3edf90c2581f_38 : Rule := ⟨.joint, "对土壤污染状况普查、详查和监测、现场检查表明有土壤污染风险的农用地地块，农业农村、规划和自然资源、林业部门", "会同生态环境主管部门", "组织开展农用地土壤污染状况调查"⟩
theorem rule_3edf90c2581f_38 (e : Evidence) :
    review check_3edf90c2581f_38 e = .complete ↔ fulfilled check_3edf90c2581f_38 e :=
  complete_iff check_3edf90c2581f_38 e
example : tests check_3edf90c2581f_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第四十条（节选）　市生态环境主管部门应当会同市规划和自然资源部门按照国家有关规定，
会同办理
-/
def check_3edf90c2581f_40 : Rule := ⟨.joint, "市生态环境主管部门", "会同市规划和自然资源部门", "按照国家有关规定"⟩
theorem rule_3edf90c2581f_40 (e : Evidence) :
    review check_3edf90c2581f_40 e = .complete ↔ fulfilled check_3edf90c2581f_40 e :=
  complete_iff check_3edf90c2581f_40 e
example : tests check_3edf90c2581f_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第四十四条（节选）　对土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人应当按照有关规定进行土壤污染风险评估，
依指定依据办理
-/
def check_3edf90c2581f_44 : Rule := ⟨.basis, "对土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的建设用地地块，土壤污染责任人、土地使用权人", "按照有关规定", "进行土壤污染风险评估"⟩
theorem rule_3edf90c2581f_44 (e : Evidence) :
    review check_3edf90c2581f_44 e = .complete ↔ fulfilled check_3edf90c2581f_44 e :=
  complete_iff check_3edf90c2581f_44 e
example : tests check_3edf90c2581f_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第四十七条（节选）　市生态环境主管部门应当会同市规划和自然资源等部门按照规定对风险管控效果评估报告、修复效果评估报告组织评审，
会同办理
-/
def check_3edf90c2581f_47 : Rule := ⟨.joint, "市生态环境主管部门", "会同市规划和自然资源等部门", "按照规定对风险管控效果评估报告、修复效果评估报告组织评审"⟩
theorem rule_3edf90c2581f_47 (e : Evidence) :
    review check_3edf90c2581f_47 e = .complete ↔ fulfilled check_3edf90c2581f_47 e :=
  complete_iff check_3edf90c2581f_47 e
example : tests check_3edf90c2581f_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第五十二条（节选）　可能发生土壤污染事故的企业事业单位以及其他生产经营者，应当按照国家和本市有关规定制定突发环境事件应急预案，
依指定依据办理
-/
def check_3edf90c2581f_52 : Rule := ⟨.basis, "可能发生土壤污染事故的企业事业单位以及其他生产经营者，", "按照国家和本市有关规定", "制定突发环境事件应急预案"⟩
theorem rule_3edf90c2581f_52 (e : Evidence) :
    review check_3edf90c2581f_52 e = .complete ↔ fulfilled check_3edf90c2581f_52 e :=
  complete_iff check_3edf90c2581f_52 e
example : tests check_3edf90c2581f_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第二十一条（节选）　地名主管部门、公安机关应当及时向社会公布标准地名。
及时办理
-/
def check_1deeda4d6617_21 : Rule := ⟨.time, "地名主管部门、公安机关", "及时", "向社会公布标准地名"⟩
theorem rule_1deeda4d6617_21 (e : Evidence) :
    review check_1deeda4d6617_21 e = .complete ↔ fulfilled check_1deeda4d6617_21 e :=
  complete_iff check_1deeda4d6617_21 e
example : tests check_1deeda4d6617_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第六十条（节选）　地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报和天津人大网以及《天津日报》上刊载。
及时办理
-/
def check_2f5eb3d9452c_60 : Rule := ⟨.time, "地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报和天津人大网以及《天津日报》上刊载"⟩
theorem rule_2f5eb3d9452c_60 (e : Evidence) :
    review check_2f5eb3d9452c_60 e = .complete ↔ fulfilled check_2f5eb3d9452c_60 e :=
  complete_iff check_2f5eb3d9452c_60 e
example : tests check_2f5eb3d9452c_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第十一条（节选）　地方金融组织的设立、变更、终止，应当按照国家有关规定办理相关批准、授权、备案等手续。
依指定依据办理
-/
def check_c6df7d35eabf_11 : Rule := ⟨.basis, "地方金融组织的设立、变更、终止，", "按照国家有关规定", "办理相关批准、授权、备案等手续"⟩
theorem rule_c6df7d35eabf_11 (e : Evidence) :
    review check_c6df7d35eabf_11 e = .complete ↔ fulfilled check_c6df7d35eabf_11 e :=
  complete_iff check_c6df7d35eabf_11 e
example : tests check_c6df7d35eabf_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第三十五条（节选）　对可能引发或者已经形成的全市范围内的重大金融风险，市人民政府应当及时协调处理。
及时办理
-/
def check_c6df7d35eabf_35 : Rule := ⟨.time, "对可能引发或者已经形成的全市范围内的重大金融风险，市人民政府", "及时", "协调处理"⟩
theorem rule_c6df7d35eabf_35 (e : Evidence) :
    review check_c6df7d35eabf_35 e = .complete ↔ fulfilled check_c6df7d35eabf_35 e :=
  complete_iff check_c6df7d35eabf_35 e
example : tests check_c6df7d35eabf_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第五十五条（节选）　测绘单位必须按照测绘规范和有关规定进行测绘。
依指定依据办理
-/
def check_c2f1437f4504_55 : Rule := ⟨.basis, "测绘单位", "按照测绘规范和有关规定", "进行测绘"⟩
theorem rule_c2f1437f4504_55 (e : Evidence) :
    review check_c2f1437f4504_55 e = .complete ↔ fulfilled check_c2f1437f4504_55 e :=
  complete_iff check_c2f1437f4504_55 e
example : tests check_c2f1437f4504_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第二十三条（节选）　地下管道发生渗漏时，产权单位应当立即采取措施，
立即办理
-/
def check_8bb03f697d33_23 : Rule := ⟨.time, "地下管道发生渗漏时，产权单位", "立即", "采取措施"⟩
theorem rule_8bb03f697d33_23 (e : Evidence) :
    review check_8bb03f697d33_23 e = .complete ↔ fulfilled check_8bb03f697d33_23 e :=
  complete_iff check_8bb03f697d33_23 e
example : tests check_8bb03f697d33_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第十二条（节选）　采集和储存细胞，应当按照国家和本市有关规定进行伦理审查，
依指定依据办理
-/
def check_1b004e01d568_12 : Rule := ⟨.basis, "采集和储存细胞，", "按照国家和本市有关规定", "进行伦理审查"⟩
theorem rule_1b004e01d568_12 (e : Evidence) :
    review check_1b004e01d568_12 e = .complete ↔ fulfilled check_1b004e01d568_12 e :=
  complete_iff check_1b004e01d568_12 e
example : tests check_1b004e01d568_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第十六条（节选）　被检查的单位和个人应当如实提供有关情况和资料。
如实提供
-/
def check_b05ff8383ac8_16 : Rule := ⟨.truthful, "被检查的单位和个人", "如实", "提供有关情况和资料"⟩
theorem rule_b05ff8383ac8_16 (e : Evidence) :
    review check_b05ff8383ac8_16 e = .complete ↔ fulfilled check_b05ff8383ac8_16 e :=
  complete_iff check_b05ff8383ac8_16 e
example : tests check_b05ff8383ac8_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第二十七条（节选）　因发生事故或者其他突发性事件，造成或者可能造成基本农田环境污染事故的，当事人必须立即采取措施处理，
立即办理
-/
def check_b05ff8383ac8_27 : Rule := ⟨.time, "因发生事故或者其他突发性事件，造成或者可能造成基本农田环境污染事故的，当事人", "立即", "采取措施处理"⟩
theorem rule_b05ff8383ac8_27 (e : Evidence) :
    review check_b05ff8383ac8_27 e = .complete ↔ fulfilled check_b05ff8383ac8_27 e :=
  complete_iff check_b05ff8383ac8_27 e
example : tests check_b05ff8383ac8_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第四十一条（节选）　基本医疗保险基金检查结果应当定期向社会公布。
周期办理
-/
def check_83ad3ddb4c04_41 : Rule := ⟨.period, "基本医疗保险基金检查结果", "定期", "向社会公布"⟩
theorem rule_83ad3ddb4c04_41 (e : Evidence) :
    review check_83ad3ddb4c04_41 e = .complete ↔ fulfilled check_83ad3ddb4c04_41 e :=
  complete_iff check_83ad3ddb4c04_41 e
example : tests check_83ad3ddb4c04_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第二十条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当按照国家和本市有关规定设置大气污染物排放口和应急排放通道。
依指定依据办理
-/
def check_9a0d228dba15_20 : Rule := ⟨.basis, "向大气排放污染物的企业事业单位和其他生产经营者，", "按照国家和本市有关规定", "设置大气污染物排放口和应急排放通道"⟩
theorem rule_9a0d228dba15_20 (e : Evidence) :
    review check_9a0d228dba15_20 e = .complete ↔ fulfilled check_9a0d228dba15_20 e :=
  complete_iff check_9a0d228dba15_20 e
example : tests check_9a0d228dba15_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第二十二条（节选）　市生态环境主管部门应当向社会公布重点排污单位名录。
社会公开
-/
def check_9a0d228dba15_22 : Rule := ⟨.publicNotice, "市生态环境主管部门", "向社会", "公布重点排污单位名录"⟩
theorem rule_9a0d228dba15_22 (e : Evidence) :
    review check_9a0d228dba15_22 e = .complete ↔ fulfilled check_9a0d228dba15_22 e :=
  complete_iff check_9a0d228dba15_22 e
example : tests check_9a0d228dba15_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第二十四条（节选）　向大气排放污染物的企业应当如实公开排放大气污染物种类和数量、大气污染防治设施的建设和运行情况等环境保护信息，
如实提供
-/
def check_9a0d228dba15_24 : Rule := ⟨.truthful, "向大气排放污染物的企业", "如实", "公开排放大气污染物种类和数量、大气污染防治设施的建设和运行情况等环境保护信息"⟩
theorem rule_9a0d228dba15_24 (e : Evidence) :
    review check_9a0d228dba15_24 e = .complete ↔ fulfilled check_9a0d228dba15_24 e :=
  complete_iff check_9a0d228dba15_24 e
example : tests check_9a0d228dba15_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第三十五条（节选）　市发展改革行政主管部门应当会同相关部门编制本市清洁能源发展规划，
会同办理
-/
def check_9a0d228dba15_35 : Rule := ⟨.joint, "市发展改革行政主管部门", "会同相关部门", "编制本市清洁能源发展规划"⟩
theorem rule_9a0d228dba15_35 (e : Evidence) :
    review check_9a0d228dba15_35 e = .complete ↔ fulfilled check_9a0d228dba15_35 e :=
  complete_iff check_9a0d228dba15_35 e
example : tests check_9a0d228dba15_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第五十一条（节选）　市市场监管行政主管部门应当会同市生态环境主管部门指导相关行业协会定期公布低挥发性有机物含量的产品目录。
会同办理
-/
def check_9a0d228dba15_51 : Rule := ⟨.joint, "市市场监管行政主管部门", "会同市生态环境主管部门", "指导相关行业协会定期公布低挥发性有机物含量的产品目录"⟩
theorem rule_9a0d228dba15_51 (e : Evidence) :
    review check_9a0d228dba15_51 e = .complete ↔ fulfilled check_9a0d228dba15_51 e :=
  complete_iff check_9a0d228dba15_51 e
example : tests check_9a0d228dba15_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第六十八条（节选）　有发生大气污染事故可能性的企业事业单位和其他生产经营者，应当按照国家和本市有关规定制定应急预案，
依指定依据办理
-/
def check_9a0d228dba15_68 : Rule := ⟨.basis, "有发生大气污染事故可能性的企业事业单位和其他生产经营者，", "按照国家和本市有关规定", "制定应急预案"⟩
theorem rule_9a0d228dba15_68 (e : Evidence) :
    review check_9a0d228dba15_68 e = .complete ↔ fulfilled check_9a0d228dba15_68 e :=
  complete_iff check_9a0d228dba15_68 e
example : tests check_9a0d228dba15_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第十四条（节选）　市文化和旅游部门应当会同有关部门组织开展大运河文化遗产普查，
会同办理
-/
def check_3456a7933764_14 : Rule := ⟨.joint, "市文化和旅游部门", "会同有关部门", "组织开展大运河文化遗产普查"⟩
theorem rule_3456a7933764_14 (e : Evidence) :
    review check_3456a7933764_14 e = .complete ↔ fulfilled check_3456a7933764_14 e :=
  complete_iff check_3456a7933764_14 e
example : tests check_3456a7933764_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第二十二条（节选）　遇有危及大运河文化遗产安全的重大险情，应当及时采取措施，
及时办理
-/
def check_3456a7933764_22 : Rule := ⟨.time, "遇有危及大运河文化遗产安全的重大险情，", "及时", "采取措施"⟩
theorem rule_3456a7933764_22 (e : Evidence) :
    review check_3456a7933764_22 e = .complete ↔ fulfilled check_3456a7933764_22 e :=
  complete_iff check_3456a7933764_22 e
example : tests check_3456a7933764_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第四十五条（节选）　发现大运河文化遗产存在安全隐患或者发生危及大运河文化遗产安全事件，大运河沿线区文化和旅游部门应当及时发布预警信息，
及时办理
-/
def check_3456a7933764_45 : Rule := ⟨.time, "发现大运河文化遗产存在安全隐患或者发生危及大运河文化遗产安全事件，大运河沿线区文化和旅游部门", "及时", "发布预警信息"⟩
theorem rule_3456a7933764_45 (e : Evidence) :
    review check_3456a7933764_45 e = .complete ↔ fulfilled check_3456a7933764_45 e :=
  complete_iff check_3456a7933764_45 e
example : tests check_3456a7933764_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第十一条（节选）　学校应当定期对其建筑物、构筑物、悬挂物、设备、设施的安全使用情况进行检查。
周期办理
-/
def check_3812ede41d41_11 : Rule := ⟨.period, "学校", "定期", "对其建筑物、构筑物、悬挂物、设备、设施的安全使用情况进行检查"⟩
theorem rule_3812ede41d41_11 (e : Evidence) :
    review check_3812ede41d41_11 e = .complete ↔ fulfilled check_3812ede41d41_11 e :=
  complete_iff check_3812ede41d41_11 e
example : tests check_3812ede41d41_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第二十二条（节选）　学校应当按照有关规定制定突发事件应急预案，
依指定依据办理
-/
def check_3812ede41d41_22 : Rule := ⟨.basis, "学校", "按照有关规定", "制定突发事件应急预案"⟩
theorem rule_3812ede41d41_22 (e : Evidence) :
    review check_3812ede41d41_22 e = .complete ↔ fulfilled check_3812ede41d41_22 e :=
  complete_iff check_3812ede41d41_22 e
example : tests check_3812ede41d41_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第二十四条（节选）　教职工发现学校有安全隐患或者可能危及师生安全的情况，应当及时向学校报告，
及时办理
-/
def check_3812ede41d41_24 : Rule := ⟨.time, "教职工发现学校有安全隐患或者可能危及师生安全的情况，", "及时", "向学校报告"⟩
theorem rule_3812ede41d41_24 (e : Evidence) :
    review check_3812ede41d41_24 e = .complete ↔ fulfilled check_3812ede41d41_24 e :=
  complete_iff check_3812ede41d41_24 e
example : tests check_3812ede41d41_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第二十六条（节选）　在学校和学校组织的校外活动中，发生学生伤害事故，学校应当及时采取救助措施，
及时办理
-/
def check_3812ede41d41_26 : Rule := ⟨.time, "在学校和学校组织的校外活动中，发生学生伤害事故，学校", "及时", "采取救助措施"⟩
theorem rule_3812ede41d41_26 (e : Evidence) :
    review check_3812ede41d41_26 e = .complete ↔ fulfilled check_3812ede41d41_26 e :=
  complete_iff check_3812ede41d41_26 e
example : tests check_3812ede41d41_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第四十六条（节选）　学校未履行相关的安全管理职责，在教育教学活动中发生学生伤害事故的，应当依照法律规定承担相应的责任。
依指定依据办理
-/
def check_3812ede41d41_46 : Rule := ⟨.basis, "学校未履行相关的安全管理职责，在教育教学活动中发生学生伤害事故的，", "依照法律规定", "承担相应的责任"⟩
theorem rule_3812ede41d41_46 (e : Evidence) :
    review check_3812ede41d41_46 e = .complete ↔ fulfilled check_3812ede41d41_46 e :=
  complete_iff check_3812ede41d41_46 e
example : tests check_3812ede41d41_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第四十八条（节选）　学生及其监护人或者其他人员违反法律、法规规定，阻挠、干扰依法调查处理学校安全事故或者扰乱学校正常的教育教学秩序的，公安机关应当及时派员到场依法进行处理。
及时办理
-/
def check_3812ede41d41_48 : Rule := ⟨.time, "学生及其监护人或者其他人员违反法律、法规规定，阻挠、干扰依法调查处理学校安全事故或者扰乱学校正常的教育教学秩序的，公安机关", "及时", "派员到场依法进行处理"⟩
theorem rule_3812ede41d41_48 (e : Evidence) :
    review check_3812ede41d41_48 e = .complete ↔ fulfilled check_3812ede41d41_48 e :=
  complete_iff check_3812ede41d41_48 e
example : tests check_3812ede41d41_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第十六条（节选）　未建立职工代表大会制度的生产经营单位，应当每年至少向从业人员通报一次安全生产工作情况。
逐年办理
-/
def check_7628bfb9f148_16 : Rule := ⟨.period, "未建立职工代表大会制度的生产经营单位，", "每年", "至少向从业人员通报一次安全生产工作情况"⟩
theorem rule_7628bfb9f148_16 (e : Evidence) :
    review check_7628bfb9f148_16 e = .complete ↔ fulfilled check_7628bfb9f148_16 e :=
  complete_iff check_7628bfb9f148_16 e
example : tests check_7628bfb9f148_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第十六条（节选）　新建居民区应当按照有关规定设置相应规模的义务教育学校，
依指定依据办理
-/
def check_a5d0d9d206bc_16 : Rule := ⟨.basis, "新建居民区", "按照有关规定", "设置相应规模的义务教育学校"⟩
theorem rule_a5d0d9d206bc_16 (e : Evidence) :
    review check_a5d0d9d206bc_16 e = .complete ↔ fulfilled check_a5d0d9d206bc_16 e :=
  complete_iff check_a5d0d9d206bc_16 e
example : tests check_a5d0d9d206bc_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第三十六条（节选）　学校应当按照国家有关规定开展教育教学活动，
依指定依据办理
-/
def check_a5d0d9d206bc_36 : Rule := ⟨.basis, "学校", "按照国家有关规定", "开展教育教学活动"⟩
theorem rule_a5d0d9d206bc_36 (e : Evidence) :
    review check_a5d0d9d206bc_36 e = .complete ↔ fulfilled check_a5d0d9d206bc_36 e :=
  complete_iff check_a5d0d9d206bc_36 e
example : tests check_a5d0d9d206bc_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第十条（节选）　人民防空主管部门应当会同城市规划主管部门制定人民防空建设规划。
会同办理
-/
def check_c64f659481e4_10 : Rule := ⟨.joint, "人民防空主管部门", "会同城市规划主管部门", "制定人民防空建设规划"⟩
theorem rule_c64f659481e4_10 (e : Evidence) :
    review check_c64f659481e4_10 e = .complete ↔ fulfilled check_c64f659481e4_10 e :=
  complete_iff check_c64f659481e4_10 e
example : tests check_c64f659481e4_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第十三条（节选）　被检查单位应当如实提供情况和必要的资料。
如实提供
-/
def check_c64f659481e4_13 : Rule := ⟨.truthful, "被检查单位", "如实", "提供情况和必要的资料"⟩
theorem rule_c64f659481e4_13 (e : Evidence) :
    review check_c64f659481e4_13 e = .complete ↔ fulfilled check_c64f659481e4_13 e :=
  complete_iff check_c64f659481e4_13 e
example : tests check_c64f659481e4_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第二十九条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当及时向代表反馈。
及时办理
-/
def check_05ecc0f8c64e_29 : Rule := ⟨.time, "有关机关、组织对报告中提出的意见和建议的研究处理情况", "及时", "向代表反馈"⟩
theorem rule_05ecc0f8c64e_29 (e : Evidence) :
    review check_05ecc0f8c64e_29 e = .complete ↔ fulfilled check_05ecc0f8c64e_29 e :=
  complete_iff check_05ecc0f8c64e_29 e
example : tests check_05ecc0f8c64e_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第三十七条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向本级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_05ecc0f8c64e_37 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向本级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_05ecc0f8c64e_37 (e : Evidence) :
    review check_05ecc0f8c64e_37 e = .complete ↔ fulfilled check_05ecc0f8c64e_37 e :=
  complete_iff check_05ecc0f8c64e_37 e
example : tests check_05ecc0f8c64e_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第四十三条（节选）　市和区人民代表大会常务委员会，各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_05ecc0f8c64e_43 : Rule := ⟨.time, "市和区人民代表大会常务委员会，各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_05ecc0f8c64e_43 (e : Evidence) :
    review check_05ecc0f8c64e_43 e = .complete ↔ fulfilled check_05ecc0f8c64e_43 e :=
  complete_iff check_05ecc0f8c64e_43 e
example : tests check_05ecc0f8c64e_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第二十六条（节选）　市和区人民政府与同级工会应当每年至少召开一次联席会议，
逐年办理
-/
def check_e3ecc4fc9aeb_26 : Rule := ⟨.period, "市和区人民政府与同级工会", "每年", "至少召开一次联席会议"⟩
theorem rule_e3ecc4fc9aeb_26 (e : Evidence) :
    review check_e3ecc4fc9aeb_26 e = .complete ↔ fulfilled check_e3ecc4fc9aeb_26 e :=
  complete_iff check_e3ecc4fc9aeb_26 e
example : tests check_e3ecc4fc9aeb_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第十五条（节选）　归侨学生、归侨子女和华侨在国内的子女报考国家举办的非义务教育的各类学校，教育等有关部门应当按照国家和本市有关规定给予适当照顾。
依指定依据办理
-/
def check_c74f1b2cd4e7_15 : Rule := ⟨.basis, "归侨学生、归侨子女和华侨在国内的子女报考国家举办的非义务教育的各类学校，教育等有关部门", "按照国家和本市有关规定", "给予适当照顾"⟩
theorem rule_c74f1b2cd4e7_15 (e : Evidence) :
    review check_c74f1b2cd4e7_15 e = .complete ↔ fulfilled check_c74f1b2cd4e7_15 e :=
  complete_iff check_c74f1b2cd4e7_15 e
example : tests check_c74f1b2cd4e7_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第十六条（节选）　经办侨汇的银行应当及时解付侨汇，
及时办理
-/
def check_c74f1b2cd4e7_16 : Rule := ⟨.time, "经办侨汇的银行", "及时", "解付侨汇"⟩
theorem rule_c74f1b2cd4e7_16 (e : Evidence) :
    review check_c74f1b2cd4e7_16 e = .complete ↔ fulfilled check_c74f1b2cd4e7_16 e :=
  complete_iff check_c74f1b2cd4e7_16 e
example : tests check_c74f1b2cd4e7_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第二十一条（节选）　对于经济困难需要法律援助的归侨、侨眷，法律援助机构应当按照国家和本市有关规定提供帮助。
依指定依据办理
-/
def check_c74f1b2cd4e7_21 : Rule := ⟨.basis, "对于经济困难需要法律援助的归侨、侨眷，法律援助机构", "按照国家和本市有关规定", "提供帮助"⟩
theorem rule_c74f1b2cd4e7_21 (e : Evidence) :
    review check_c74f1b2cd4e7_21 e = .complete ↔ fulfilled check_c74f1b2cd4e7_21 e :=
  complete_iff check_c74f1b2cd4e7_21 e
example : tests check_c74f1b2cd4e7_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第二十一条（节选）　村民委员会成员的任期和离任经济责任审计，应当依照法律规定组织实施，
依指定依据办理
-/
def check_0cb8576f97a7_21 : Rule := ⟨.basis, "村民委员会成员的任期和离任经济责任审计，", "依照法律规定", "组织实施"⟩
theorem rule_0cb8576f97a7_21 (e : Evidence) :
    review check_0cb8576f97a7_21 e = .complete ↔ fulfilled check_0cb8576f97a7_21 e :=
  complete_iff check_0cb8576f97a7_21 e
example : tests check_0cb8576f97a7_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第七条（节选）　对储备的种子应当定期检验和更新。
周期办理
-/
def check_cde4d7109e23_7 : Rule := ⟨.period, "对储备的种子", "定期", "检验和更新"⟩
theorem rule_cde4d7109e23_7 (e : Evidence) :
    review check_cde4d7109e23_7 e = .complete ↔ fulfilled check_cde4d7109e23_7 e :=
  complete_iff check_cde4d7109e23_7 e
example : tests check_cde4d7109e23_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第三十一条（节选）　市客运公共交通管理机构和区县交通运输行政管理部门对需要临时变更、暂停客运公共交通线路运营的,应当及时向社会公告。
及时办理
-/
def check_1c2db3962bd1_31 : Rule := ⟨.time, "市客运公共交通管理机构和区县交通运输行政管理部门对需要临时变更、暂停客运公共交通线路运营的,", "及时", "向社会公告"⟩
theorem rule_1c2db3962bd1_31 (e : Evidence) :
    review check_1c2db3962bd1_31 e = .complete ↔ fulfilled check_1c2db3962bd1_31 e :=
  complete_iff check_1c2db3962bd1_31 e
example : tests check_1c2db3962bd1_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第十二条（节选）　有关部门依法变更或者吊销客运出租汽车经营者营业执照等有关证照后，应当及时书面通知交通运输管理部门，
及时办理
-/
def check_1dfc1a041c05_12 : Rule := ⟨.time, "有关部门依法变更或者吊销客运出租汽车经营者营业执照等有关证照后，", "及时", "书面通知交通运输管理部门"⟩
theorem rule_1dfc1a041c05_12 (e : Evidence) :
    review check_1dfc1a041c05_12 e = .complete ↔ fulfilled check_1dfc1a041c05_12 e :=
  complete_iff check_1dfc1a041c05_12 e
example : tests check_1dfc1a041c05_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第十一条（节选）　民政部门、残疾人联合会等应当按照有关规定对符合条件的扶助对象提供支持。
依指定依据办理
-/
def check_6fb6a990c229_11 : Rule := ⟨.basis, "民政部门、残疾人联合会等", "按照有关规定", "对符合条件的扶助对象提供支持"⟩
theorem rule_6fb6a990c229_11 (e : Evidence) :
    review check_6fb6a990c229_11 e = .complete ↔ fulfilled check_6fb6a990c229_11 e :=
  complete_iff check_6fb6a990c229_11 e
example : tests check_6fb6a990c229_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第三十二条（节选）　学校发现未成年人严重违反校规校纪的，应当及时制止、管教，
及时办理
-/
def check_c3fd5a83cc88_32 : Rule := ⟨.time, "学校发现未成年人严重违反校规校纪的，", "及时", "制止、管教"⟩
theorem rule_c3fd5a83cc88_32 (e : Evidence) :
    review check_c3fd5a83cc88_32 e = .complete ↔ fulfilled check_c3fd5a83cc88_32 e :=
  complete_iff check_c3fd5a83cc88_32 e
example : tests check_c3fd5a83cc88_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第四十条（节选）　图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地每年应当定期开展公益性家庭教育宣传、指导服务，
周期办理
-/
def check_c3fd5a83cc88_40 : Rule := ⟨.period, "图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地每年", "定期", "开展公益性家庭教育宣传、指导服务"⟩
theorem rule_c3fd5a83cc88_40 (e : Evidence) :
    review check_c3fd5a83cc88_40 e = .complete ↔ fulfilled check_c3fd5a83cc88_40 e :=
  complete_iff check_c3fd5a83cc88_40 e
example : tests check_c3fd5a83cc88_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第七条（节选）　市和区、县人民政府对在少数民族合法权益保障工作中做出显著成绩和贡献的单位、个人，应当按照国家和本市有关规定给予表彰、奖励。
依指定依据办理
-/
def check_ff8bfe264e50_7 : Rule := ⟨.basis, "市和区、县人民政府对在少数民族合法权益保障工作中做出显著成绩和贡献的单位、个人，", "按照国家和本市有关规定", "给予表彰、奖励"⟩
theorem rule_ff8bfe264e50_7 (e : Evidence) :
    review check_ff8bfe264e50_7 e = .complete ↔ fulfilled check_ff8bfe264e50_7 e :=
  complete_iff check_ff8bfe264e50_7 e
example : tests check_ff8bfe264e50_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第十九条（节选）　市城市管理部门应当会同公安、交通运输、通信、电力等有关部门统筹设置公共设施，
会同办理
-/
def check_d33e5e249ba3_19 : Rule := ⟨.joint, "市城市管理部门", "会同公安、交通运输、通信、电力等有关部门", "统筹设置公共设施"⟩
theorem rule_d33e5e249ba3_19 (e : Evidence) :
    review check_d33e5e249ba3_19 e = .complete ↔ fulfilled check_d33e5e249ba3_19 e :=
  complete_iff check_d33e5e249ba3_19 e
example : tests check_d33e5e249ba3_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第二十条（节选）　发现井盖等设施丢失、破损或者移位时，应当立即设立警示标志、护栏或者采取其他临时安全防护措施，
立即办理
-/
def check_d33e5e249ba3_20 : Rule := ⟨.time, "发现井盖等设施丢失、破损或者移位时，", "立即", "设立警示标志、护栏或者采取其他临时安全防护措施"⟩
theorem rule_d33e5e249ba3_20 (e : Evidence) :
    review check_d33e5e249ba3_20 e = .complete ↔ fulfilled check_d33e5e249ba3_20 e :=
  complete_iff check_d33e5e249ba3_20 e
example : tests check_d33e5e249ba3_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第四十五条（节选）　处置建筑垃圾，应当按照国家有关规定办理城市建筑垃圾处置核准。
依指定依据办理
-/
def check_d33e5e249ba3_45 : Rule := ⟨.basis, "处置建筑垃圾，", "按照国家有关规定", "办理城市建筑垃圾处置核准"⟩
theorem rule_d33e5e249ba3_45 (e : Evidence) :
    review check_d33e5e249ba3_45 e = .complete ↔ fulfilled check_d33e5e249ba3_45 e :=
  complete_iff check_d33e5e249ba3_45 e
example : tests check_d33e5e249ba3_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第五十条（节选）　粪便外溢时，城市管理部门应当及时组织有关单位清除、疏通，
及时办理
-/
def check_d33e5e249ba3_50 : Rule := ⟨.time, "粪便外溢时，城市管理部门", "及时", "组织有关单位清除、疏通"⟩
theorem rule_d33e5e249ba3_50 (e : Evidence) :
    review check_d33e5e249ba3_50 e = .complete ↔ fulfilled check_d33e5e249ba3_50 e :=
  complete_iff check_d33e5e249ba3_50 e
example : tests check_d33e5e249ba3_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第五十一条（节选）　所有人或者管理人应当及时对设施进行修复或者更新，
及时办理
-/
def check_d33e5e249ba3_51 : Rule := ⟨.time, "所有人或者管理人", "及时", "对设施进行修复或者更新"⟩
theorem rule_d33e5e249ba3_51 (e : Evidence) :
    review check_d33e5e249ba3_51 e = .complete ↔ fulfilled check_d33e5e249ba3_51 e :=
  complete_iff check_d33e5e249ba3_51 e
example : tests check_d33e5e249ba3_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第三十三条（节选）　司法行政部门应当会同相关部门做好刑满释放人员安置帮教工作，
会同办理
-/
def check_28bde0b0a6f8_33 : Rule := ⟨.joint, "司法行政部门", "会同相关部门", "做好刑满释放人员安置帮教工作"⟩
theorem rule_28bde0b0a6f8_33 (e : Evidence) :
    review check_28bde0b0a6f8_33 e = .complete ↔ fulfilled check_28bde0b0a6f8_33 e :=
  complete_iff check_28bde0b0a6f8_33 e
example : tests check_28bde0b0a6f8_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第四十条（节选）　地方金融组织相关业务活动可能引发或者已经形成重大金融风险的，应当及时向市地方金融管理部门报告有关情况，
及时办理
-/
def check_28bde0b0a6f8_40 : Rule := ⟨.time, "地方金融组织相关业务活动可能引发或者已经形成重大金融风险的，", "及时", "向市地方金融管理部门报告有关情况"⟩
theorem rule_28bde0b0a6f8_40 (e : Evidence) :
    review check_28bde0b0a6f8_40 e = .complete ↔ fulfilled check_28bde0b0a6f8_40 e :=
  complete_iff check_28bde0b0a6f8_40 e
example : tests check_28bde0b0a6f8_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第三十一条（节选）　招标人应当及时组织复核，
及时办理
-/
def check_11269947277d_31 : Rule := ⟨.time, "招标人", "及时", "组织复核"⟩
theorem rule_11269947277d_31 (e : Evidence) :
    review check_11269947277d_31 e = .complete ↔ fulfilled check_11269947277d_31 e :=
  complete_iff check_11269947277d_31 e
example : tests check_11269947277d_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第四十九条（节选）　市和区公共机构节能工作主管部门，应当会同同级建设行政主管部门对国家机关办公建筑运行能耗进行监督检查。
会同办理
-/
def check_733c1a1fa6bb_49 : Rule := ⟨.joint, "市和区公共机构节能工作主管部门，", "会同同级建设行政主管部门", "对国家机关办公建筑运行能耗进行监督检查"⟩
theorem rule_733c1a1fa6bb_49 (e : Evidence) :
    review check_733c1a1fa6bb_49 e = .complete ↔ fulfilled check_733c1a1fa6bb_49 e :=
  complete_iff check_733c1a1fa6bb_49 e
example : tests check_733c1a1fa6bb_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第二十七条（节选）　建设工程发生影响结构安全的质量缺陷，建设单位或者房屋建筑所有人、使用人应当立即向所在区、县建设行政主管部门报告，
立即办理
-/
def check_300eb0c46c61_27 : Rule := ⟨.time, "建设工程发生影响结构安全的质量缺陷，建设单位或者房屋建筑所有人、使用人", "立即", "向所在区、县建设行政主管部门报告"⟩
theorem rule_300eb0c46c61_27 (e : Evidence) :
    review check_300eb0c46c61_27 e = .complete ↔ fulfilled check_300eb0c46c61_27 e :=
  complete_iff check_300eb0c46c61_27 e
example : tests check_300eb0c46c61_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第三十四条（节选）　市、区人民政府或者有关部门对志愿服务典型经验，应当及时予以推广。
及时办理
-/
def check_b53dc4842997_34 : Rule := ⟨.time, "市、区人民政府或者有关部门对志愿服务典型经验，", "及时", "予以推广"⟩
theorem rule_b53dc4842997_34 (e : Evidence) :
    review check_b53dc4842997_34 e = .complete ↔ fulfilled check_b53dc4842997_34 e :=
  complete_iff check_b53dc4842997_34 e
example : tests check_b53dc4842997_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第十五条（节选）　房地产转让的，转让人应当如实书面告知受让人所转让房地产的权属、抵押、租赁以及房地产是否附有违法建筑等相关情况。
如实提供
-/
def check_fd2c5a07b0f7_15 : Rule := ⟨.truthful, "房地产转让的，转让人", "如实", "书面告知受让人所转让房地产的权属、抵押、租赁以及房地产是否附有违法建筑等相关情况"⟩
theorem rule_fd2c5a07b0f7_15 (e : Evidence) :
    review check_fd2c5a07b0f7_15 e = .complete ↔ fulfilled check_fd2c5a07b0f7_15 e :=
  complete_iff check_fd2c5a07b0f7_15 e
example : tests check_fd2c5a07b0f7_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第十九条（节选）　房地产转让当事人在办理权属转移登记时应当如实申报房地产交易价格，
如实提供
-/
def check_fd2c5a07b0f7_19 : Rule := ⟨.truthful, "房地产转让当事人在办理权属转移登记时", "如实", "申报房地产交易价格"⟩
theorem rule_fd2c5a07b0f7_19 (e : Evidence) :
    review check_fd2c5a07b0f7_19 e = .complete ↔ fulfilled check_fd2c5a07b0f7_19 e :=
  complete_iff check_fd2c5a07b0f7_19 e
example : tests check_fd2c5a07b0f7_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第十四条（节选）　房屋修缮责任人应当定期对房屋进行检查，
周期办理
-/
def check_e762b438bbcc_14 : Rule := ⟨.period, "房屋修缮责任人", "定期", "对房屋进行检查"⟩
theorem rule_e762b438bbcc_14 (e : Evidence) :
    review check_e762b438bbcc_14 e = .complete ↔ fulfilled check_e762b438bbcc_14 e :=
  complete_iff check_e762b438bbcc_14 e
example : tests check_e762b438bbcc_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第十九条（节选）　建立评标专家库的机构，应当定期对评标专家进行招标投标业务和法律知识培训，
周期办理
-/
def check_ace1addfd1ec_19 : Rule := ⟨.period, "建立评标专家库的机构，", "定期", "对评标专家进行招标投标业务和法律知识培训"⟩
theorem rule_ace1addfd1ec_19 (e : Evidence) :
    review check_ace1addfd1ec_19 e = .complete ↔ fulfilled check_ace1addfd1ec_19 e :=
  complete_iff check_ace1addfd1ec_19 e
example : tests check_ace1addfd1ec_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第三十一条（节选）　市文化和旅游部门应当会同交通运输、市场监管等部门制定与国际接轨的邮轮旅游服务规范。
会同办理
-/
def check_72f30b0c0fa3_31 : Rule := ⟨.joint, "市文化和旅游部门", "会同交通运输、市场监管等部门", "制定与国际接轨的邮轮旅游服务规范"⟩
theorem rule_72f30b0c0fa3_31 (e : Evidence) :
    review check_72f30b0c0fa3_31 e = .complete ↔ fulfilled check_72f30b0c0fa3_31 e :=
  complete_iff check_72f30b0c0fa3_31 e
example : tests check_72f30b0c0fa3_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第二十二条（节选）　采用投资补助、贷款贴息方式安排市级政府投资资金的项目，项目单位应当按照国家有关规定办理手续。
依指定依据办理
-/
def check_b1a2fea0e82d_22 : Rule := ⟨.basis, "采用投资补助、贷款贴息方式安排市级政府投资资金的项目，项目单位", "按照国家有关规定", "办理手续"⟩
theorem rule_b1a2fea0e82d_22 (e : Evidence) :
    review check_b1a2fea0e82d_22 e = .complete ↔ fulfilled check_b1a2fea0e82d_22 e :=
  complete_iff check_b1a2fea0e82d_22 e
example : tests check_b1a2fea0e82d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第十二条（节选）　督学在督导中发现违法违规办学、侵犯师生合法权益、影响正常教育教学秩序和师生人身安全隐患等情况，应当及时督促学校和相关部门处理。
及时办理
-/
def check_3335d2aa1361_12 : Rule := ⟨.time, "督学在督导中发现违法违规办学、侵犯师生合法权益、影响正常教育教学秩序和师生人身安全隐患等情况，", "及时", "督促学校和相关部门处理"⟩
theorem rule_3335d2aa1361_12 (e : Evidence) :
    review check_3335d2aa1361_12 e = .complete ↔ fulfilled check_3335d2aa1361_12 e :=
  complete_iff check_3335d2aa1361_12 e
example : tests check_3335d2aa1361_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第十八条（节选）　教育督导委员会应当向社会公布督导报告。
社会公开
-/
def check_3335d2aa1361_18 : Rule := ⟨.publicNotice, "教育督导委员会", "向社会", "公布督导报告"⟩
theorem rule_3335d2aa1361_18 (e : Evidence) :
    review check_3335d2aa1361_18 e = .complete ↔ fulfilled check_3335d2aa1361_18 e :=
  complete_iff check_3335d2aa1361_18 e
example : tests check_3335d2aa1361_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第十八条（节选）　遇有危及文物安全的重大险情，不可移动文物的管理人、使用人应当及时采取措施，
及时办理
-/
def check_1168d93fa383_18 : Rule := ⟨.time, "遇有危及文物安全的重大险情，不可移动文物的管理人、使用人", "及时", "采取措施"⟩
theorem rule_1168d93fa383_18 (e : Evidence) :
    review check_1168d93fa383_18 e = .complete ↔ fulfilled check_1168d93fa383_18 e :=
  complete_iff check_1168d93fa383_18 e
example : tests check_1168d93fa383_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第三十八条（节选）　文化和旅游部门应当会同工业和信息化、商务、新闻出版等部门制定扶持政策，
会同办理
-/
def check_5945dc7423fb_38 : Rule := ⟨.joint, "文化和旅游部门", "会同工业和信息化、商务、新闻出版等部门", "制定扶持政策"⟩
theorem rule_5945dc7423fb_38 (e : Evidence) :
    review check_5945dc7423fb_38 e = .complete ↔ fulfilled check_5945dc7423fb_38 e :=
  complete_iff check_5945dc7423fb_38 e
example : tests check_5945dc7423fb_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第五十条（节选）　文化和旅游部门应当会同公安、规划资源、生态环境、交通运输、商务、应急管理、市场监管等有关部门建立健全旅游市场综合监管机制，
会同办理
-/
def check_5945dc7423fb_50 : Rule := ⟨.joint, "文化和旅游部门", "会同公安、规划资源、生态环境、交通运输、商务、应急管理、市场监管等有关部门", "建立健全旅游市场综合监管机制"⟩
theorem rule_5945dc7423fb_50 (e : Evidence) :
    review check_5945dc7423fb_50 e = .complete ↔ fulfilled check_5945dc7423fb_50 e :=
  complete_iff check_5945dc7423fb_50 e
example : tests check_5945dc7423fb_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第二十九条（节选）　对遭受性侵害、性骚扰的未成年人，学校、幼儿园应当及时采取相关的保护措施。
及时办理
-/
def check_e3984df81cb9_29 : Rule := ⟨.time, "对遭受性侵害、性骚扰的未成年人，学校、幼儿园", "及时", "采取相关的保护措施"⟩
theorem rule_e3984df81cb9_29 (e : Evidence) :
    review check_e3984df81cb9_29 e = .complete ↔ fulfilled check_e3984df81cb9_29 e :=
  complete_iff check_e3984df81cb9_29 e
example : tests check_e3984df81cb9_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第三十九条（节选）　博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、社区公益性互联网上网服务场所以及影剧院、体育场馆、动物园、植物园、公园等场所，应当按照有关规定对未成年人免费或者优惠开放。
依指定依据办理
-/
def check_e3984df81cb9_39 : Rule := ⟨.basis, "博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆、社区公益性互联网上网服务场所以及影剧院、体育场馆、动物园、植物园、公园等场所，", "按照有关规定", "对未成年人免费或者优惠开放"⟩
theorem rule_e3984df81cb9_39 (e : Evidence) :
    review check_e3984df81cb9_39 e = .complete ↔ fulfilled check_e3984df81cb9_39 e :=
  complete_iff check_e3984df81cb9_39 e
example : tests check_e3984df81cb9_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第五十七条（节选）　新闻出版、教育、卫生健康、文化和旅游、网信、公安等部门应当定期开展预防未成年人沉迷网络的宣传教育，
周期办理
-/
def check_e3984df81cb9_57 : Rule := ⟨.period, "新闻出版、教育、卫生健康、文化和旅游、网信、公安等部门", "定期", "开展预防未成年人沉迷网络的宣传教育"⟩
theorem rule_e3984df81cb9_57 (e : Evidence) :
    review check_e3984df81cb9_57 e = .complete ↔ fulfilled check_e3984df81cb9_57 e :=
  complete_iff check_e3984df81cb9_57 e
example : tests check_e3984df81cb9_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第十七条（节选）　单位内设机构或者工作职能发生重大变化时，应当及时调整归档范围和档案保管期限，
及时办理
-/
def check_a01d2347a516_17 : Rule := ⟨.time, "单位内设机构或者工作职能发生重大变化时，", "及时", "调整归档范围和档案保管期限"⟩
theorem rule_a01d2347a516_17 (e : Evidence) :
    review check_a01d2347a516_17 e = .complete ↔ fulfilled check_a01d2347a516_17 e :=
  complete_iff check_a01d2347a516_17 e
example : tests check_a01d2347a516_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第二十九条（节选）　机关、团体、企业事业单位和其他组织应当定期对本单位保管的保管期限届满的档案进行鉴定，
周期办理
-/
def check_a01d2347a516_29 : Rule := ⟨.period, "机关、团体、企业事业单位和其他组织", "定期", "对本单位保管的保管期限届满的档案进行鉴定"⟩
theorem rule_a01d2347a516_29 (e : Evidence) :
    review check_a01d2347a516_29 e = .complete ↔ fulfilled check_a01d2347a516_29 e :=
  complete_iff check_a01d2347a516_29 e
example : tests check_a01d2347a516_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第四十九条（节选）　市档案主管部门应当会同有关部门建立档案服务企业信用记录制度，
会同办理
-/
def check_a01d2347a516_49 : Rule := ⟨.joint, "市档案主管部门", "会同有关部门", "建立档案服务企业信用记录制度"⟩
theorem rule_a01d2347a516_49 (e : Evidence) :
    review check_a01d2347a516_49 e = .complete ↔ fulfilled check_a01d2347a516_49 e :=
  complete_iff check_a01d2347a516_49 e
example : tests check_a01d2347a516_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文节选
第十条（节选）　任何组织和个人发现农业、林业有害生物发生的异常情况，应当及时向当地农业、林业植物保护机构报告。
及时办理
-/
def check_ecb1b01eda90_10 : Rule := ⟨.time, "任何组织和个人发现农业、林业有害生物发生的异常情况，", "及时", "向当地农业、林业植物保护机构报告"⟩
theorem rule_ecb1b01eda90_10 (e : Evidence) :
    review check_ecb1b01eda90_10 e = .complete ↔ fulfilled check_ecb1b01eda90_10 e :=
  complete_iff check_ecb1b01eda90_10 e
example : tests check_ecb1b01eda90_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第四十二条（节选）　电视台应当定期播出配有手语或者字幕的新闻节目，
周期办理
-/
def check_f1feda06fcc4_42 : Rule := ⟨.period, "电视台", "定期", "播出配有手语或者字幕的新闻节目"⟩
theorem rule_f1feda06fcc4_42 (e : Evidence) :
    review check_f1feda06fcc4_42 e = .complete ↔ fulfilled check_f1feda06fcc4_42 e :=
  complete_iff check_f1feda06fcc4_42 e
example : tests check_f1feda06fcc4_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第二十一条（节选）　市和区人民政府及其有关部门应当定期梳理具备盘活条件的存量资产，
周期办理
-/
def check_faf73ea8e947_21 : Rule := ⟨.period, "市和区人民政府及其有关部门", "定期", "梳理具备盘活条件的存量资产"⟩
theorem rule_faf73ea8e947_21 (e : Evidence) :
    review check_faf73ea8e947_21 e = .complete ↔ fulfilled check_faf73ea8e947_21 e :=
  complete_iff check_faf73ea8e947_21 e
example : tests check_faf73ea8e947_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第四十六条（节选）　市人力资源和社会保障部门应当会同有关部门完善职称评审制度，
会同办理
-/
def check_faf73ea8e947_46 : Rule := ⟨.joint, "市人力资源和社会保障部门", "会同有关部门", "完善职称评审制度"⟩
theorem rule_faf73ea8e947_46 (e : Evidence) :
    review check_faf73ea8e947_46 e = .complete ↔ fulfilled check_faf73ea8e947_46 e :=
  complete_iff check_faf73ea8e947_46 e
example : tests check_faf73ea8e947_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第四十九条（节选）　供电、供气、供水、供热等公用企业事业单位应当向社会公开服务标准、资费标准和相关条件，
社会公开
-/
def check_faf73ea8e947_49 : Rule := ⟨.publicNotice, "供电、供气、供水、供热等公用企业事业单位", "向社会", "公开服务标准、资费标准和相关条件"⟩
theorem rule_faf73ea8e947_49 (e : Evidence) :
    review check_faf73ea8e947_49 e = .complete ↔ fulfilled check_faf73ea8e947_49 e :=
  complete_iff check_faf73ea8e947_49 e
example : tests check_faf73ea8e947_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第十三条（节选）　从事气候资源探测的气象台站、其他组织和个人，应当按照国家有关规定向市气象主管机构汇交气候资源探测资料。
依指定依据办理
-/
def check_b1d0296d60e2_13 : Rule := ⟨.basis, "从事气候资源探测的气象台站、其他组织和个人，", "按照国家有关规定", "向市气象主管机构汇交气候资源探测资料"⟩
theorem rule_b1d0296d60e2_13 (e : Evidence) :
    review check_b1d0296d60e2_13 e = .complete ↔ fulfilled check_b1d0296d60e2_13 e :=
  complete_iff check_b1d0296d60e2_13 e
example : tests check_b1d0296d60e2_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第三十五条（节选）　市和区气象主管机构应当会同有关部门开展低空气象环境精细化评估，
会同办理
-/
def check_b1d0296d60e2_35 : Rule := ⟨.joint, "市和区气象主管机构", "会同有关部门", "开展低空气象环境精细化评估"⟩
theorem rule_b1d0296d60e2_35 (e : Evidence) :
    review check_b1d0296d60e2_35 e = .complete ↔ fulfilled check_b1d0296d60e2_35 e :=
  complete_iff check_b1d0296d60e2_35 e
example : tests check_b1d0296d60e2_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第二十二条（节选）　气象主管机构所属的气象台站应当及时向本级人民政府和有关部门报告灾害性天气预报、警报情况和气象灾害预警信息，
及时办理
-/
def check_33053375771f_22 : Rule := ⟨.time, "气象主管机构所属的气象台站", "及时", "向本级人民政府和有关部门报告灾害性天气预报、警报情况和气象灾害预警信息"⟩
theorem rule_33053375771f_22 (e : Evidence) :
    review check_33053375771f_22 e = .complete ↔ fulfilled check_33053375771f_22 e :=
  complete_iff check_33053375771f_22 e
example : tests check_33053375771f_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第二十三条（节选）　排放水污染物的企业事业单位和其他生产经营者，应当按照法律、行政法规、国家和本市有关规定设置排污口。
依指定依据办理
-/
def check_6796228f520e_23 : Rule := ⟨.basis, "排放水污染物的企业事业单位和其他生产经营者，", "按照法律、行政法规、国家和本市有关规定", "设置排污口"⟩
theorem rule_6796228f520e_23 (e : Evidence) :
    review check_6796228f520e_23 e = .complete ↔ fulfilled check_6796228f520e_23 e :=
  complete_iff check_6796228f520e_23 e
example : tests check_6796228f520e_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
