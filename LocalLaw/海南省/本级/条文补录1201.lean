import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第二十条（节选）　国家公园管理机构应当会同林业、生态环境、自然资源和规划等相关部门建立健全天空地一体化监测网络体系，
会同办理
-/
def check_498efbd5e64d_20 : Rule := ⟨.joint, "国家公园管理机构", "会同林业、生态环境、自然资源和规划等相关部门", "建立健全天空地一体化监测网络体系"⟩
theorem rule_498efbd5e64d_20 (e : Evidence) :
    review check_498efbd5e64d_20 e = .complete ↔ fulfilled check_498efbd5e64d_20 e :=
  complete_iff check_498efbd5e64d_20 e
example : tests check_498efbd5e64d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第二十七条（节选）　国家公园管理机构应当会同林业、应急管理、公安、生态环境、气象、自然资源和规划、水务、农业农村等部门建立国家公园风险预警、防灾减灾和应急保障机制，
会同办理
-/
def check_498efbd5e64d_27 : Rule := ⟨.joint, "国家公园管理机构", "会同林业、应急管理、公安、生态环境、气象、自然资源和规划、水务、农业农村等部门", "建立国家公园风险预警、防灾减灾和应急保障机制"⟩
theorem rule_498efbd5e64d_27 (e : Evidence) :
    review check_498efbd5e64d_27 e = .complete ↔ fulfilled check_498efbd5e64d_27 e :=
  complete_iff check_498efbd5e64d_27 e
example : tests check_498efbd5e64d_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第十五条（节选）　在流域内新建、改建、扩建工业建设项目以及居住小区、宾馆、饭店等建设项目，应当依照有关规定进行环境影响评价，
依指定依据办理
-/
def check_d858a1088755_15 : Rule := ⟨.basis, "在流域内新建、改建、扩建工业建设项目以及居住小区、宾馆、饭店等建设项目，", "依照有关规定", "进行环境影响评价"⟩
theorem rule_d858a1088755_15 (e : Evidence) :
    review check_d858a1088755_15 e = .complete ↔ fulfilled check_d858a1088755_15 e :=
  complete_iff check_d858a1088755_15 e
example : tests check_d858a1088755_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第二十五条（节选）　流域内市、县、自治县人民政府环境保护行政主管部门应当会同同级水行政主管部门制定所辖流域内的重大污染事故应急预案。
会同办理
-/
def check_d858a1088755_25 : Rule := ⟨.joint, "流域内市、县、自治县人民政府环境保护行政主管部门", "会同同级水行政主管部门", "制定所辖流域内的重大污染事故应急预案"⟩
theorem rule_d858a1088755_25 (e : Evidence) :
    review check_d858a1088755_25 e = .complete ↔ fulfilled check_d858a1088755_25 e :=
  complete_iff check_d858a1088755_25 e
example : tests check_d858a1088755_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第五条（节选）　旅游和文化主管部门应当及时将东坡文化相关文物资源空间信息报送自然资源和规划主管部门，
及时办理
-/
def check_bdd693a2f082_5 : Rule := ⟨.time, "旅游和文化主管部门", "及时", "将东坡文化相关文物资源空间信息报送自然资源和规划主管部门"⟩
theorem rule_bdd693a2f082_5 (e : Evidence) :
    review check_bdd693a2f082_5 e = .complete ↔ fulfilled check_bdd693a2f082_5 e :=
  complete_iff check_bdd693a2f082_5 e
example : tests check_bdd693a2f082_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第十条（节选）　省和相关市、县、自治县人民政府旅游和文化主管部门应当会同有关部门加强东坡文化普查登记、抢救发掘、保护整理、评估认定等工作，
会同办理
-/
def check_bdd693a2f082_10 : Rule := ⟨.joint, "省和相关市、县、自治县人民政府旅游和文化主管部门", "会同有关部门", "加强东坡文化普查登记、抢救发掘、保护整理、评估认定等工作"⟩
theorem rule_bdd693a2f082_10 (e : Evidence) :
    review check_bdd693a2f082_10 e = .complete ↔ fulfilled check_bdd693a2f082_10 e :=
  complete_iff check_bdd693a2f082_10 e
example : tests check_bdd693a2f082_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第十一条（节选）　旅游和文化主管部门应当根据文物保护相关规定进行处理。
依指定依据办理
-/
def check_bdd693a2f082_11 : Rule := ⟨.basis, "旅游和文化主管部门", "根据文物保护相关规定", "进行处理"⟩
theorem rule_bdd693a2f082_11 (e : Evidence) :
    review check_bdd693a2f082_11 e = .complete ↔ fulfilled check_bdd693a2f082_11 e :=
  complete_iff check_bdd693a2f082_11 e
example : tests check_bdd693a2f082_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第四十二条（节选）　乡镇人民代表大会代表，如果被逮捕、受刑事审判、或者被采取法律规定的其他限制人身自由的措施，执行机关应当立即书面报告乡镇人民代表大会。
立即办理
-/
def check_3763467d367c_42 : Rule := ⟨.time, "乡镇人民代表大会代表，如果被逮捕、受刑事审判、或者被采取法律规定的其他限制人身自由的措施，执行机关", "立即", "书面报告乡镇人民代表大会"⟩
theorem rule_3763467d367c_42 (e : Evidence) :
    review check_3763467d367c_42 e = .complete ↔ fulfilled check_3763467d367c_42 e :=
  complete_iff check_3763467d367c_42 e
example : tests check_3763467d367c_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第四十九条（节选）　乡镇人民代表大会代表在进行视察和检查时，有关国家机关和组织及有关人员应当如实向代表汇报情况，
如实提供
-/
def check_3763467d367c_49 : Rule := ⟨.truthful, "乡镇人民代表大会代表在进行视察和检查时，有关国家机关和组织及有关人员", "如实", "向代表汇报情况"⟩
theorem rule_3763467d367c_49 (e : Evidence) :
    review check_3763467d367c_49 e = .complete ↔ fulfilled check_3763467d367c_49 e :=
  complete_iff check_3763467d367c_49 e
example : tests check_3763467d367c_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第十条（节选）　会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向常务委员会秘书长报告。
及时办理
-/
def check_03894ebd38e9_10 : Rule := ⟨.time, "会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向常务委员会秘书长报告"⟩
theorem rule_03894ebd38e9_10 (e : Evidence) :
    review check_03894ebd38e9_10 e = .complete ↔ fulfilled check_03894ebd38e9_10 e :=
  complete_iff check_03894ebd38e9_10 e
example : tests check_03894ebd38e9_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第四十四条（节选）　常务委员会会议通过的地方性法规、人事任免事项、决议、决定，发布的公告，应当及时在常务委员会公报和海南人大网、海南日报等主要媒体上刊载。
及时办理
-/
def check_03894ebd38e9_44 : Rule := ⟨.time, "常务委员会会议通过的地方性法规、人事任免事项、决议、决定，发布的公告，", "及时", "在常务委员会公报和海南人大网、海南日报等主要媒体上刊载"⟩
theorem rule_03894ebd38e9_44 (e : Evidence) :
    review check_03894ebd38e9_44 e = .complete ↔ fulfilled check_03894ebd38e9_44 e :=
  complete_iff check_03894ebd38e9_44 e
example : tests check_03894ebd38e9_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第六十三条（节选）　省人民代表大会通过的地方性法规、报告、决议、决定以及选举结果等，应当及时在常务委员会公报、海南人大网和海南日报等主要媒体上刊载。
及时办理
-/
def check_0b5ffb63b6d9_63 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、报告、决议、决定以及选举结果等，", "及时", "在常务委员会公报、海南人大网和海南日报等主要媒体上刊载"⟩
theorem rule_0b5ffb63b6d9_63 (e : Evidence) :
    review check_0b5ffb63b6d9_63 e = .complete ↔ fulfilled check_0b5ffb63b6d9_63 e :=
  complete_iff check_0b5ffb63b6d9_63 e
example : tests check_0b5ffb63b6d9_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第十九条（节选）　行政执法部门、司法机关对涉及企业和企业经营者的举报案件，应当及时查清事实，
及时办理
-/
def check_a1b660aa61e4_19 : Rule := ⟨.time, "行政执法部门、司法机关对涉及企业和企业经营者的举报案件，", "及时", "查清事实"⟩
theorem rule_a1b660aa61e4_19 (e : Evidence) :
    review check_a1b660aa61e4_19 e = .complete ↔ fulfilled check_a1b660aa61e4_19 e :=
  complete_iff check_a1b660aa61e4_19 e
example : tests check_a1b660aa61e4_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第九条（节选）　举报人及其亲属的人身、财产安全受到威胁或者侵害时，公安、检察、审判机关应当及时采取保护措施，
及时办理
-/
def check_70956bc8fbc7_9 : Rule := ⟨.time, "举报人及其亲属的人身、财产安全受到威胁或者侵害时，公安、检察、审判机关", "及时", "采取保护措施"⟩
theorem rule_70956bc8fbc7_9 (e : Evidence) :
    review check_70956bc8fbc7_9 e = .complete ↔ fulfilled check_70956bc8fbc7_9 e :=
  complete_iff check_70956bc8fbc7_9 e
example : tests check_70956bc8fbc7_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第十八条（节选）　公路建设项目应当按照国家规定实行项目法人负责制度、招标投标制度、工程监理制度、合同管理制度、市场准入制度、工程质量监督制度、工程安全生产监督制度、工程造价监督管理制度。
依指定依据办理
-/
def check_d41770e9370c_18 : Rule := ⟨.basis, "公路建设项目", "按照国家规定", "实行项目法人负责制度、招标投标制度、工程监理制度、合同管理制度、市场准入制度、工程质量监督制度、工程安全生产监督制度、工程造价监督管理制度"⟩
theorem rule_d41770e9370c_18 (e : Evidence) :
    review check_d41770e9370c_18 e = .complete ↔ fulfilled check_d41770e9370c_18 e :=
  complete_iff check_d41770e9370c_18 e
example : tests check_d41770e9370c_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第九条（节选）　市、县（区）、自治县人民政府农业机械化主管部门对达到报废条件的危及人身财产安全的农业机械，应当书面告知其所有人。
书面方式
-/
def check_3f7d5215997a_9 : Rule := ⟨.written, "市、县（区）、自治县人民政府农业机械化主管部门对达到报废条件的危及人身财产安全的农业机械，", "书面", "告知其所有人"⟩
theorem rule_3f7d5215997a_9 (e : Evidence) :
    review check_3f7d5215997a_9 e = .complete ↔ fulfilled check_3f7d5215997a_9 e :=
  complete_iff check_3f7d5215997a_9 e
example : tests check_3f7d5215997a_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第八条（节选）　接到报告的部门应当立即赶赴现场调查处理，
立即办理
-/
def check_bd1d39290ad4_8 : Rule := ⟨.time, "接到报告的部门", "立即", "赶赴现场调查处理"⟩
theorem rule_bd1d39290ad4_8 (e : Evidence) :
    review check_bd1d39290ad4_8 e = .complete ↔ fulfilled check_bd1d39290ad4_8 e :=
  complete_iff check_bd1d39290ad4_8 e
example : tests check_bd1d39290ad4_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第十七条（节选）　农产品生产企业、农民专业合作社、家庭农场、农业社会化服务组织发现其销售的农产品不符合农产品质量安全标准，应当立即通知经销商停止销售，
立即办理
-/
def check_bd1d39290ad4_17 : Rule := ⟨.time, "农产品生产企业、农民专业合作社、家庭农场、农业社会化服务组织发现其销售的农产品不符合农产品质量安全标准，", "立即", "通知经销商停止销售"⟩
theorem rule_bd1d39290ad4_17 (e : Evidence) :
    review check_bd1d39290ad4_17 e = .complete ↔ fulfilled check_bd1d39290ad4_17 e :=
  complete_iff check_bd1d39290ad4_17 e
example : tests check_bd1d39290ad4_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第六十三条（节选）　省人民代表大会及其常务委员会制定的地方性法规及批准的自治条例、单行条例公布后，其文本以及草案的说明、审议结果报告等，应当及时在省人大常委会公报和中国人大网、海南人大网以及《海南日报》上刊载。
及时办理
-/
def check_f96c7ddec92d_63 : Rule := ⟨.time, "省人民代表大会及其常务委员会制定的地方性法规及批准的自治条例、单行条例公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在省人大常委会公报和中国人大网、海南人大网以及《海南日报》上刊载"⟩
theorem rule_f96c7ddec92d_63 (e : Evidence) :
    review check_f96c7ddec92d_63 e = .complete ↔ fulfilled check_f96c7ddec92d_63 e :=
  complete_iff check_f96c7ddec92d_63 e
example : tests check_f96c7ddec92d_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第十五条（节选）　用人单位不提供与检查、调查事项相关的文件资料或者证据材料的，劳动保障行政部门应当及时对投诉人进行调查询问并制作询问笔录，
及时办理
-/
def check_5222498be841_15 : Rule := ⟨.time, "用人单位不提供与检查、调查事项相关的文件资料或者证据材料的，劳动保障行政部门", "及时", "对投诉人进行调查询问并制作询问笔录"⟩
theorem rule_5222498be841_15 (e : Evidence) :
    review check_5222498be841_15 e = .complete ↔ fulfilled check_5222498be841_15 e :=
  complete_iff check_5222498be841_15 e
example : tests check_5222498be841_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第十四条（节选）　受赠人应当及时将拟拆除、报废项目的有关情况向捐赠人通报。
及时办理
-/
def check_cd9f468901c0_14 : Rule := ⟨.time, "受赠人", "及时", "将拟拆除、报废项目的有关情况向捐赠人通报"⟩
theorem rule_cd9f468901c0_14 (e : Evidence) :
    review check_cd9f468901c0_14 e = .complete ↔ fulfilled check_cd9f468901c0_14 e :=
  complete_iff check_cd9f468901c0_14 e
example : tests check_cd9f468901c0_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第十六条（节选）　受赠人应当定期将受赠财产的使用、管理情况报告所在地市、县、自治县人民政府侨务行政主管部门，
周期办理
-/
def check_cd9f468901c0_16 : Rule := ⟨.period, "受赠人", "定期", "将受赠财产的使用、管理情况报告所在地市、县、自治县人民政府侨务行政主管部门"⟩
theorem rule_cd9f468901c0_16 (e : Evidence) :
    review check_cd9f468901c0_16 e = .complete ↔ fulfilled check_cd9f468901c0_16 e :=
  complete_iff check_cd9f468901c0_16 e
example : tests check_cd9f468901c0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第十六条（节选）　境外居住的华侨应当每年向养老金支付机构提供我国驻其所在国使（领）馆或者定居地公证机构出具的本人生存证明文件，
逐年办理
-/
def check_ce186ae79d0c_16 : Rule := ⟨.period, "境外居住的华侨", "每年", "向养老金支付机构提供我国驻其所在国使（领）馆或者定居地公证机构出具的本人生存证明文件"⟩
theorem rule_ce186ae79d0c_16 (e : Evidence) :
    review check_ce186ae79d0c_16 e = .complete ↔ fulfilled check_ce186ae79d0c_16 e :=
  complete_iff check_ce186ae79d0c_16 e
example : tests check_ce186ae79d0c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第八条（节选）　在流域内新建、改建、扩建工业建设项目以及居住小区、宾馆、饭店等建设项目，应当依照有关规定建设配套的污水处理设施，
依指定依据办理
-/
def check_85a1932dad39_8 : Rule := ⟨.basis, "在流域内新建、改建、扩建工业建设项目以及居住小区、宾馆、饭店等建设项目，", "依照有关规定", "建设配套的污水处理设施"⟩
theorem rule_85a1932dad39_8 (e : Evidence) :
    review check_85a1932dad39_8 e = .complete ↔ fulfilled check_85a1932dad39_8 e :=
  complete_iff check_85a1932dad39_8 e
example : tests check_85a1932dad39_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第二十一条（节选）　流域内市、县、自治县人民政府生态环境主管部门应当会同同级水行政主管部门制定所辖流域内的重大污染事故应急预案。
会同办理
-/
def check_85a1932dad39_21 : Rule := ⟨.joint, "流域内市、县、自治县人民政府生态环境主管部门", "会同同级水行政主管部门", "制定所辖流域内的重大污染事故应急预案"⟩
theorem rule_85a1932dad39_21 (e : Evidence) :
    review check_85a1932dad39_21 e = .complete ↔ fulfilled check_85a1932dad39_21 e :=
  complete_iff check_85a1932dad39_21 e
example : tests check_85a1932dad39_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第八条（节选）　选举委员会应当及时公布选举信息。
及时办理
-/
def check_0c99e12c1a6d_8 : Rule := ⟨.time, "选举委员会", "及时", "公布选举信息"⟩
theorem rule_0c99e12c1a6d_8 (e : Evidence) :
    review check_0c99e12c1a6d_8 e = .complete ↔ fulfilled check_0c99e12c1a6d_8 e :=
  complete_iff check_0c99e12c1a6d_8 e
example : tests check_0c99e12c1a6d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第五十九条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_0c99e12c1a6d_59 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_0c99e12c1a6d_59 (e : Evidence) :
    review check_0c99e12c1a6d_59 e = .complete ↔ fulfilled check_0c99e12c1a6d_59 e :=
  complete_iff check_0c99e12c1a6d_59 e
example : tests check_0c99e12c1a6d_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第十四条（节选）　国家安全机关应当会同自然资源和规划、住房城乡建设等部门对安全防范措施的落实情况进行定期巡查和监督管理。
会同办理
-/
def check_6023e6f6b01e_14 : Rule := ⟨.joint, "国家安全机关", "会同自然资源和规划、住房城乡建设等部门", "对安全防范措施的落实情况进行定期巡查和监督管理"⟩
theorem rule_6023e6f6b01e_14 (e : Evidence) :
    review check_6023e6f6b01e_14 e = .complete ↔ fulfilled check_6023e6f6b01e_14 e :=
  complete_iff check_6023e6f6b01e_14 e
example : tests check_6023e6f6b01e_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第十七条（节选）　网信部门和有关行业主管部门在履行指导、监管职责中，发现数据出境活动存在涉及间谍行为的较大风险或者发生数据安全事件的，应当及时通报国家安全机关。
及时办理
-/
def check_6023e6f6b01e_17 : Rule := ⟨.time, "网信部门和有关行业主管部门在履行指导、监管职责中，发现数据出境活动存在涉及间谍行为的较大风险或者发生数据安全事件的，", "及时", "通报国家安全机关"⟩
theorem rule_6023e6f6b01e_17 (e : Evidence) :
    review check_6023e6f6b01e_17 e = .complete ↔ fulfilled check_6023e6f6b01e_17 e :=
  complete_iff check_6023e6f6b01e_17 e
example : tests check_6023e6f6b01e_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第十九条（节选）　市、县、自治县古树名木主管部门应当每年至少组织一次专业技术人员对古树名木进行检查和专业养护，
逐年办理
-/
def check_615757c8efba_19 : Rule := ⟨.period, "市、县、自治县古树名木主管部门", "每年", "至少组织一次专业技术人员对古树名木进行检查和专业养护"⟩
theorem rule_615757c8efba_19 (e : Evidence) :
    review check_615757c8efba_19 e = .complete ↔ fulfilled check_615757c8efba_19 e :=
  complete_iff check_615757c8efba_19 e
example : tests check_615757c8efba_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第二十八条（节选）　市、县、自治县古树名木主管部门应当依照本规定对古树后续资源进行普查、鉴定、登记、拍照、定位、建立图文档案、统一编号并制作保护牌。
依指定依据办理
-/
def check_615757c8efba_28 : Rule := ⟨.basis, "市、县、自治县古树名木主管部门", "依照本规定", "对古树后续资源进行普查、鉴定、登记、拍照、定位、建立图文档案、统一编号并制作保护牌"⟩
theorem rule_615757c8efba_28 (e : Evidence) :
    review check_615757c8efba_28 e = .complete ↔ fulfilled check_615757c8efba_28 e :=
  complete_iff check_615757c8efba_28 e
example : tests check_615757c8efba_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第十条（节选）　县级以上人民政府财政主管部门对初步审查意见应当及时处理和反馈。
及时办理
-/
def check_3becb9c2f46d_10 : Rule := ⟨.time, "县级以上人民政府财政主管部门对初步审查意见", "及时", "处理和反馈"⟩
theorem rule_3becb9c2f46d_10 (e : Evidence) :
    review check_3becb9c2f46d_10 e = .complete ↔ fulfilled check_3becb9c2f46d_10 e :=
  complete_iff check_3becb9c2f46d_10 e
example : tests check_3becb9c2f46d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第十三条（节选）　被审查部门以及本级人民政府财政主管部门应当及时将研究处理情况反馈本级人大常委会预算工作机构。
及时办理
-/
def check_3becb9c2f46d_13 : Rule := ⟨.time, "被审查部门以及本级人民政府财政主管部门", "及时", "将研究处理情况反馈本级人大常委会预算工作机构"⟩
theorem rule_3becb9c2f46d_13 (e : Evidence) :
    review check_3becb9c2f46d_13 e = .complete ↔ fulfilled check_3becb9c2f46d_13 e :=
  complete_iff check_3becb9c2f46d_13 e
example : tests check_3becb9c2f46d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第十九条（节选）　法制工作机构对属于本级人大常委会备案审查范围的审查要求、审查建议，应当及时组织研究处理，
及时办理
-/
def check_df5c3177541b_19 : Rule := ⟨.time, "法制工作机构对属于本级人大常委会备案审查范围的审查要求、审查建议，", "及时", "组织研究处理"⟩
theorem rule_df5c3177541b_19 (e : Evidence) :
    review check_df5c3177541b_19 e = .complete ↔ fulfilled check_df5c3177541b_19 e :=
  complete_iff check_df5c3177541b_19 e
example : tests check_df5c3177541b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第三十三条（节选）　规范性文件明显违反法律、法规规定的，应当立即停止执行该规范性文件，
立即办理
-/
def check_df5c3177541b_33 : Rule := ⟨.time, "规范性文件明显违反法律、法规规定的，", "立即", "停止执行该规范性文件"⟩
theorem rule_df5c3177541b_33 (e : Evidence) :
    review check_df5c3177541b_33 e = .complete ↔ fulfilled check_df5c3177541b_33 e :=
  complete_iff check_df5c3177541b_33 e
example : tests check_df5c3177541b_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第二十一条（节选）　1999年9月24日《海南经济特区土地管理条例》修订实施之后，农村集体经济组织成员未经依法批准使用的宅基地，应当按照国家和本省有关规定进行处理。
依指定依据办理
-/
def check_21ef2179a007_21 : Rule := ⟨.basis, "1999年9月24日《海南经济特区土地管理条例》修订实施之后，农村集体经济组织成员未经依法批准使用的宅基地，", "按照国家和本省有关规定", "进行处理"⟩
theorem rule_21ef2179a007_21 (e : Evidence) :
    review check_21ef2179a007_21 e = .complete ↔ fulfilled check_21ef2179a007_21 e :=
  complete_iff check_21ef2179a007_21 e
example : tests check_21ef2179a007_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第二十二条（节选）　产权单位或者管理单位应当及时修复路面出现的破损。
及时办理
-/
def check_062b51c15ee9_22 : Rule := ⟨.time, "产权单位或者管理单位", "及时", "修复路面出现的破损"⟩
theorem rule_062b51c15ee9_22 (e : Evidence) :
    review check_062b51c15ee9_22 e = .complete ↔ fulfilled check_062b51c15ee9_22 e :=
  complete_iff check_062b51c15ee9_22 e
example : tests check_062b51c15ee9_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第十九条（节选）　占用结束后，应当及时将路面清理干净，
及时办理
-/
def check_814bb514de71_19 : Rule := ⟨.time, "占用结束后，", "及时", "将路面清理干净"⟩
theorem rule_814bb514de71_19 (e : Evidence) :
    review check_814bb514de71_19 e = .complete ↔ fulfilled check_814bb514de71_19 e :=
  complete_iff check_814bb514de71_19 e
example : tests check_814bb514de71_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第二十二条（节选）　基本医疗保险基金的年度预算、决算，应当按照国家和本省有关规定编制、报请批准，
依指定依据办理
-/
def check_42f4603e0bfc_22 : Rule := ⟨.basis, "基本医疗保险基金的年度预算、决算，", "按照国家和本省有关规定", "编制、报请批准"⟩
theorem rule_42f4603e0bfc_22 (e : Evidence) :
    review check_42f4603e0bfc_22 e = .complete ↔ fulfilled check_42f4603e0bfc_22 e :=
  complete_iff check_42f4603e0bfc_22 e
example : tests check_42f4603e0bfc_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第六条（节选）　用人单位应当每年向本单位从业人员公布本单位失业保险费缴纳情况，
逐年办理
-/
def check_5be887f8ce9a_6 : Rule := ⟨.period, "用人单位", "每年", "向本单位从业人员公布本单位失业保险费缴纳情况"⟩
theorem rule_5be887f8ce9a_6 (e : Evidence) :
    review check_5be887f8ce9a_6 e = .complete ↔ fulfilled check_5be887f8ce9a_6 e :=
  complete_iff check_5be887f8ce9a_6 e
example : tests check_5be887f8ce9a_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第十三条（节选）　失业保险基金年度收支预算、决算，必须依照有关法律、法规的规定报请审批，
依指定依据办理
-/
def check_5be887f8ce9a_13 : Rule := ⟨.basis, "失业保险基金年度收支预算、决算，", "依照有关法律、法规的规定", "报请审批"⟩
theorem rule_5be887f8ce9a_13 (e : Evidence) :
    review check_5be887f8ce9a_13 e = .complete ↔ fulfilled check_5be887f8ce9a_13 e :=
  complete_iff check_5be887f8ce9a_13 e
example : tests check_5be887f8ce9a_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第八条（节选）　生育保险费征收机构应当及时向医疗保障行政部门和医疗保障经办机构通告生育保险费的征缴情况。
及时办理
-/
def check_fb8c9920aa3f_8 : Rule := ⟨.time, "生育保险费征收机构", "及时", "向医疗保障行政部门和医疗保障经办机构通告生育保险费的征缴情况"⟩
theorem rule_fb8c9920aa3f_8 (e : Evidence) :
    review check_fb8c9920aa3f_8 e = .complete ↔ fulfilled check_fb8c9920aa3f_8 e :=
  complete_iff check_fb8c9920aa3f_8 e
example : tests check_fb8c9920aa3f_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第十三条（节选）　生育保险基金的年度预算、决算，应当按照国家及本省的有关规定编制、报请批准，
依指定依据办理
-/
def check_fb8c9920aa3f_13 : Rule := ⟨.basis, "生育保险基金的年度预算、决算，", "按照国家及本省的有关规定", "编制、报请批准"⟩
theorem rule_fb8c9920aa3f_13 (e : Evidence) :
    review check_fb8c9920aa3f_13 e = .complete ↔ fulfilled check_fb8c9920aa3f_13 e :=
  complete_iff check_fb8c9920aa3f_13 e
example : tests check_fb8c9920aa3f_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第二十五条（节选）　用人单位应当每年向本单位从业人员公布缴纳生育保险费情况，
逐年办理
-/
def check_fb8c9920aa3f_25 : Rule := ⟨.period, "用人单位", "每年", "向本单位从业人员公布缴纳生育保险费情况"⟩
theorem rule_fb8c9920aa3f_25 (e : Evidence) :
    review check_fb8c9920aa3f_25 e = .complete ↔ fulfilled check_fb8c9920aa3f_25 e :=
  complete_iff check_fb8c9920aa3f_25 e
example : tests check_fb8c9920aa3f_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第十五条（节选）　省大数据管理机构应当会同保密等有关部门开展政务信息资源负面清单审核工作。
会同办理
-/
def check_9693e8ff41f2_15 : Rule := ⟨.joint, "省大数据管理机构", "会同保密等有关部门", "开展政务信息资源负面清单审核工作"⟩
theorem rule_9693e8ff41f2_15 (e : Evidence) :
    review check_9693e8ff41f2_15 e = .complete ↔ fulfilled check_9693e8ff41f2_15 e :=
  complete_iff check_9693e8ff41f2_15 e
example : tests check_9693e8ff41f2_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第九条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者发现污染物排放自动监测设备传输数据异常，应当及时报告市、县、自治县人民政府生态环境主管部门，
及时办理
-/
def check_2d7c3fc23df0_9 : Rule := ⟨.time, "实行排污许可重点管理的企业事业单位和其他生产经营者发现污染物排放自动监测设备传输数据异常，", "及时", "报告市、县、自治县人民政府生态环境主管部门"⟩
theorem rule_2d7c3fc23df0_9 (e : Evidence) :
    review check_2d7c3fc23df0_9 e = .complete ↔ fulfilled check_2d7c3fc23df0_9 e :=
  complete_iff check_2d7c3fc23df0_9 e
example : tests check_2d7c3fc23df0_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第十七条（节选）　县级以上人民政府市场监督管理主管部门应当会同生态环境、工业和信息化等有关主管部门按照国家和本省有关规定，
会同办理
-/
def check_2d7c3fc23df0_17 : Rule := ⟨.joint, "县级以上人民政府市场监督管理主管部门", "会同生态环境、工业和信息化等有关主管部门", "按照国家和本省有关规定"⟩
theorem rule_2d7c3fc23df0_17 (e : Evidence) :
    review check_2d7c3fc23df0_17 e = .complete ↔ fulfilled check_2d7c3fc23df0_17 e :=
  complete_iff check_2d7c3fc23df0_17 e
example : tests check_2d7c3fc23df0_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第二十二条（节选）　省人民政府生态环境主管部门应当会同公安、交通运输、住房和城乡建设、农业农村等有关主管部门制定本省高排放机动车、高排放非道路移动机械淘汰治理计划。
会同办理
-/
def check_2d7c3fc23df0_22 : Rule := ⟨.joint, "省人民政府生态环境主管部门", "会同公安、交通运输、住房和城乡建设、农业农村等有关主管部门", "制定本省高排放机动车、高排放非道路移动机械淘汰治理计划"⟩
theorem rule_2d7c3fc23df0_22 (e : Evidence) :
    review check_2d7c3fc23df0_22 e = .complete ↔ fulfilled check_2d7c3fc23df0_22 e :=
  complete_iff check_2d7c3fc23df0_22 e
example : tests check_2d7c3fc23df0_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第八条（节选）　因超出办学规模无法接收的，学校应当及时向市、县（区）、自治县人民政府教育行政部门报告，
及时办理
-/
def check_ad1ec645f7f7_8 : Rule := ⟨.time, "因超出办学规模无法接收的，学校", "及时", "向市、县（区）、自治县人民政府教育行政部门报告"⟩
theorem rule_ad1ec645f7f7_8 (e : Evidence) :
    review check_ad1ec645f7f7_8 e = .complete ↔ fulfilled check_ad1ec645f7f7_8 e :=
  complete_iff check_ad1ec645f7f7_8 e
example : tests check_ad1ec645f7f7_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第四十七条（节选）　省教育行政部门应当会同财政、统计部门对市、县（区）、自治县人民政府义务教育经费投入和执行情况，
会同办理
-/
def check_ad1ec645f7f7_47 : Rule := ⟨.joint, "省教育行政部门", "会同财政、统计部门", "对市、县（区）、自治县人民政府义务教育经费投入和执行情况"⟩
theorem rule_ad1ec645f7f7_47 (e : Evidence) :
    review check_ad1ec645f7f7_47 e = .complete ↔ fulfilled check_ad1ec645f7f7_47 e :=
  complete_iff check_ad1ec645f7f7_47 e
example : tests check_ad1ec645f7f7_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第二十五条（节选）　对有可能引起治安案件、刑事案件的纠纷，应当及时向当地公安机关或者其他有关部门报告。
及时办理
-/
def check_78e0ec4873ab_25 : Rule := ⟨.time, "对有可能引起治安案件、刑事案件的纠纷，", "及时", "向当地公安机关或者其他有关部门报告"⟩
theorem rule_78e0ec4873ab_25 (e : Evidence) :
    review check_78e0ec4873ab_25 e = .complete ↔ fulfilled check_78e0ec4873ab_25 e :=
  complete_iff check_78e0ec4873ab_25 e
example : tests check_78e0ec4873ab_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第十八条（节选）　家庭暴力事实清楚，加害人拒不接受批评教育的，公安机关应当当场出具告诫书。
当场办理
-/
def check_e7f397a13336_18 : Rule := ⟨.time, "家庭暴力事实清楚，加害人拒不接受批评教育的，公安机关", "当场", "出具告诫书"⟩
theorem rule_e7f397a13336_18 (e : Evidence) :
    review check_e7f397a13336_18 e = .complete ↔ fulfilled check_e7f397a13336_18 e :=
  complete_iff check_e7f397a13336_18 e
example : tests check_e7f397a13336_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第二十条（节选）　居民委员会、村民委员会发现加害人违反告诫书仍然实施家庭暴力的，应当及时报告公安机关，
及时办理
-/
def check_e7f397a13336_20 : Rule := ⟨.time, "居民委员会、村民委员会发现加害人违反告诫书仍然实施家庭暴力的，", "及时", "报告公安机关"⟩
theorem rule_e7f397a13336_20 (e : Evidence) :
    review check_e7f397a13336_20 e = .complete ↔ fulfilled check_e7f397a13336_20 e :=
  complete_iff check_e7f397a13336_20 e
example : tests check_e7f397a13336_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第二十三条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告。
及时办理
-/
def check_2bb9efee1002_23 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_2bb9efee1002_23 (e : Evidence) :
    review check_2bb9efee1002_23 e = .complete ↔ fulfilled check_2bb9efee1002_23 e :=
  complete_iff check_2bb9efee1002_23 e
example : tests check_2bb9efee1002_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第十七条（节选）　省人民政府语言文字工作部门应当会同有关部门按照国家有关语言文字工作评估标准和评估办法，
会同办理
-/
def check_93a2bf78f879_17 : Rule := ⟨.joint, "省人民政府语言文字工作部门", "会同有关部门", "按照国家有关语言文字工作评估标准和评估办法"⟩
theorem rule_93a2bf78f879_17 (e : Evidence) :
    review check_93a2bf78f879_17 e = .complete ↔ fulfilled check_93a2bf78f879_17 e :=
  complete_iff check_93a2bf78f879_17 e
example : tests check_93a2bf78f879_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第十八条（节选）　县级以上人民政府语言文字工作部门应当定期对本行政区域国家通用语言文字的使用情况进行综合检查或者专项监督检查，
周期办理
-/
def check_93a2bf78f879_18 : Rule := ⟨.period, "县级以上人民政府语言文字工作部门", "定期", "对本行政区域国家通用语言文字的使用情况进行综合检查或者专项监督检查"⟩
theorem rule_93a2bf78f879_18 (e : Evidence) :
    review check_93a2bf78f879_18 e = .complete ↔ fulfilled check_93a2bf78f879_18 e :=
  complete_iff check_93a2bf78f879_18 e
example : tests check_93a2bf78f879_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第二十条（节选）　家庭教育指导机构应当及时向有需求的家庭提供有针对性的指导服务。
及时办理
-/
def check_99cf8c9b3150_20 : Rule := ⟨.time, "家庭教育指导机构", "及时", "向有需求的家庭提供有针对性的指导服务"⟩
theorem rule_99cf8c9b3150_20 (e : Evidence) :
    review check_99cf8c9b3150_20 e = .complete ↔ fulfilled check_99cf8c9b3150_20 e :=
  complete_iff check_99cf8c9b3150_20 e
example : tests check_99cf8c9b3150_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第二十五条（节选）　图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地，每年应当定期开展公益性家庭教育宣传、家庭教育指导服务，
周期办理
-/
def check_99cf8c9b3150_25 : Rule := ⟨.period, "图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地，每年", "定期", "开展公益性家庭教育宣传、家庭教育指导服务"⟩
theorem rule_99cf8c9b3150_25 (e : Evidence) :
    review check_99cf8c9b3150_25 e = .complete ↔ fulfilled check_99cf8c9b3150_25 e :=
  complete_iff check_99cf8c9b3150_25 e
example : tests check_99cf8c9b3150_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第二十六条（节选）　接到报告的部门和单位应当及时依法处理。
及时办理
-/
def check_99cf8c9b3150_26 : Rule := ⟨.time, "接到报告的部门和单位", "及时", "依法处理"⟩
theorem rule_99cf8c9b3150_26 (e : Evidence) :
    review check_99cf8c9b3150_26 e = .complete ↔ fulfilled check_99cf8c9b3150_26 e :=
  complete_iff check_99cf8c9b3150_26 e
example : tests check_99cf8c9b3150_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第十五条（节选）　企业、事业单位、社会组织对职工有非法限制人身自由、搜身、侮辱、体罚、殴打、扣留居民身份证等侵犯人身权利行为的，工会应当立即予以制止，
立即办理
-/
def check_b30070b3e33a_15 : Rule := ⟨.time, "企业、事业单位、社会组织对职工有非法限制人身自由、搜身、侮辱、体罚、殴打、扣留居民身份证等侵犯人身权利行为的，工会", "立即", "予以制止"⟩
theorem rule_b30070b3e33a_15 (e : Evidence) :
    review check_b30070b3e33a_15 e = .complete ↔ fulfilled check_b30070b3e33a_15 e :=
  complete_iff check_b30070b3e33a_15 e
example : tests check_b30070b3e33a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第十八条（节选）　集中采购机构代理政府集中采购项目，应当定期汇总各采购人委托的政府集中采购项目，
周期办理
-/
def check_fcd4a79e07d1_18 : Rule := ⟨.period, "集中采购机构代理政府集中采购项目，", "定期", "汇总各采购人委托的政府集中采购项目"⟩
theorem rule_fcd4a79e07d1_18 (e : Evidence) :
    review check_fcd4a79e07d1_18 e = .complete ↔ fulfilled check_fcd4a79e07d1_18 e :=
  complete_iff check_fcd4a79e07d1_18 e
example : tests check_fcd4a79e07d1_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第二十七条（节选）　采购人应当及时将协议供货中标供应商中标货物的质量情况、合同履行情况以及供应商的售后服务等情况向同级人民政府财政部门报告。
及时办理
-/
def check_fcd4a79e07d1_27 : Rule := ⟨.time, "采购人", "及时", "将协议供货中标供应商中标货物的质量情况、合同履行情况以及供应商的售后服务等情况向同级人民政府财政部门报告"⟩
theorem rule_fcd4a79e07d1_27 (e : Evidence) :
    review check_fcd4a79e07d1_27 e = .complete ↔ fulfilled check_fcd4a79e07d1_27 e :=
  complete_iff check_fcd4a79e07d1_27 e
example : tests check_fcd4a79e07d1_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第二十八条（节选）　中标供应商及其代理商应当及时在电子化政府采购管理交易平台上对协议供货的型号及价格进行更新。
及时办理
-/
def check_fcd4a79e07d1_28 : Rule := ⟨.time, "中标供应商及其代理商", "及时", "在电子化政府采购管理交易平台上对协议供货的型号及价格进行更新"⟩
theorem rule_fcd4a79e07d1_28 (e : Evidence) :
    review check_fcd4a79e07d1_28 e = .complete ↔ fulfilled check_fcd4a79e07d1_28 e :=
  complete_iff check_fcd4a79e07d1_28 e
example : tests check_fcd4a79e07d1_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第十九条（节选）　各级各类学校和其他教育机构应当每年组织教师进行一次身体健康检查。
逐年办理
-/
def check_bc78baa2e6bb_19 : Rule := ⟨.period, "各级各类学校和其他教育机构", "每年", "组织教师进行一次身体健康检查"⟩
theorem rule_bc78baa2e6bb_19 (e : Evidence) :
    review check_bc78baa2e6bb_19 e = .complete ↔ fulfilled check_bc78baa2e6bb_19 e :=
  complete_iff check_bc78baa2e6bb_19 e
example : tests check_bc78baa2e6bb_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第十七条（节选）　县级以上人民政府对参加社会保险缴费确有困难的残疾人，应当按照国家和本省有关规定对其个人缴费部分给予补贴。
依指定依据办理
-/
def check_557cbf929148_17 : Rule := ⟨.basis, "县级以上人民政府对参加社会保险缴费确有困难的残疾人，", "按照国家和本省有关规定", "对其个人缴费部分给予补贴"⟩
theorem rule_557cbf929148_17 (e : Evidence) :
    review check_557cbf929148_17 e = .complete ↔ fulfilled check_557cbf929148_17 e :=
  complete_iff check_557cbf929148_17 e
example : tests check_557cbf929148_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第三十条（节选）　在渔获网产中，小于可捕标准的水生动物或者其幼体占20%以上的，应当立即停止捕捞。
立即办理
-/
def check_0e1f08581592_30 : Rule := ⟨.time, "在渔获网产中，小于可捕标准的水生动物或者其幼体占20%以上的，", "立即", "停止捕捞"⟩
theorem rule_0e1f08581592_30 (e : Evidence) :
    review check_0e1f08581592_30 e = .complete ↔ fulfilled check_0e1f08581592_30 e :=
  complete_iff check_0e1f08581592_30 e
example : tests check_0e1f08581592_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第十条（节选）　发现有交通事故后逃逸嫌疑的车辆，应当立即报告并配合公安机关交通管理部门调查。
立即办理
-/
def check_e83476478a4d_10 : Rule := ⟨.time, "发现有交通事故后逃逸嫌疑的车辆，", "立即", "报告并配合公安机关交通管理部门调查"⟩
theorem rule_e83476478a4d_10 (e : Evidence) :
    review check_e83476478a4d_10 e = .complete ↔ fulfilled check_e83476478a4d_10 e :=
  complete_iff check_e83476478a4d_10 e
example : tests check_e83476478a4d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第五十八条（节选）　气象主管机构所属的气象台站应当及时向当地公安机关交通管理部门和公众提供可能影响交通安全的气象预报和灾害性天气警报等信息。
及时办理
-/
def check_e83476478a4d_58 : Rule := ⟨.time, "气象主管机构所属的气象台站", "及时", "向当地公安机关交通管理部门和公众提供可能影响交通安全的气象预报和灾害性天气警报等信息"⟩
theorem rule_e83476478a4d_58 (e : Evidence) :
    review check_e83476478a4d_58 e = .complete ↔ fulfilled check_e83476478a4d_58 e :=
  complete_iff check_e83476478a4d_58 e
example : tests check_e83476478a4d_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第十条（节选）　鼓励公民、法人和其他组织将少数民族文化资料、实物捐赠给国家的收藏、研究机构，受赠单位应当根据国家和本省有关规定向捐赠者支付适当的报酬，
依指定依据办理
-/
def check_a301548b3d4d_10 : Rule := ⟨.basis, "鼓励公民、法人和其他组织将少数民族文化资料、实物捐赠给国家的收藏、研究机构，受赠单位", "根据国家和本省有关规定", "向捐赠者支付适当的报酬"⟩
theorem rule_a301548b3d4d_10 (e : Evidence) :
    review check_a301548b3d4d_10 e = .complete ↔ fulfilled check_a301548b3d4d_10 e :=
  complete_iff check_a301548b3d4d_10 e
example : tests check_a301548b3d4d_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第十七条（节选）　财政部门、人民银行、代收银行、执收单位应当定期就政府非税收入收缴情况进行对账检查，
周期办理
-/
def check_0c926f0b3f59_17 : Rule := ⟨.period, "财政部门、人民银行、代收银行、执收单位", "定期", "就政府非税收入收缴情况进行对账检查"⟩
theorem rule_0c926f0b3f59_17 (e : Evidence) :
    review check_0c926f0b3f59_17 e = .complete ↔ fulfilled check_0c926f0b3f59_17 e :=
  complete_iff check_0c926f0b3f59_17 e
example : tests check_0c926f0b3f59_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第十二条（节选）　任何单位或者个人在水域作业、生产活动中，发现疑似水下文物或者水下文物遗址，应当立即停止可能危及水下文物安全的作业、生产活动，
立即办理
-/
def check_de2f62edfbfe_12 : Rule := ⟨.time, "任何单位或者个人在水域作业、生产活动中，发现疑似水下文物或者水下文物遗址，", "立即", "停止可能危及水下文物安全的作业、生产活动"⟩
theorem rule_de2f62edfbfe_12 (e : Evidence) :
    review check_de2f62edfbfe_12 e = .complete ↔ fulfilled check_de2f62edfbfe_12 e :=
  complete_iff check_de2f62edfbfe_12 e
example : tests check_de2f62edfbfe_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第十七条（节选）　旅游景区应当按照国家和本省有关规定建立并严格执行旅游安全生产和消防安全管理制度，
依指定依据办理
-/
def check_1b2cdf90fd3b_17 : Rule := ⟨.basis, "旅游景区", "按照国家和本省有关规定", "建立并严格执行旅游安全生产和消防安全管理制度"⟩
theorem rule_1b2cdf90fd3b_17 (e : Evidence) :
    review check_1b2cdf90fd3b_17 e = .complete ↔ fulfilled check_1b2cdf90fd3b_17 e :=
  complete_iff check_1b2cdf90fd3b_17 e
example : tests check_1b2cdf90fd3b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第二十三条（节选）　旅游景区出现可能危及旅游者人身财物安全的情形或者发生安全事故时，旅游景区经营者应当及时采取必要的救助和处置措施，
及时办理
-/
def check_1b2cdf90fd3b_23 : Rule := ⟨.time, "旅游景区出现可能危及旅游者人身财物安全的情形或者发生安全事故时，旅游景区经营者", "及时", "采取必要的救助和处置措施"⟩
theorem rule_1b2cdf90fd3b_23 (e : Evidence) :
    review check_1b2cdf90fd3b_23 e = .complete ↔ fulfilled check_1b2cdf90fd3b_23 e :=
  complete_iff check_1b2cdf90fd3b_23 e
example : tests check_1b2cdf90fd3b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第十七条（节选）　使用无线电频率的单位或者个人，应当按照国家有关规定缴纳无线电频率占用费。
依指定依据办理
-/
def check_f42452526143_17 : Rule := ⟨.basis, "使用无线电频率的单位或者个人，", "按照国家有关规定", "缴纳无线电频率占用费"⟩
theorem rule_f42452526143_17 (e : Evidence) :
    review check_f42452526143_17 e = .complete ↔ fulfilled check_f42452526143_17 e :=
  complete_iff check_f42452526143_17 e
example : tests check_f42452526143_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第二十二条（节选）　省人民政府无线电主管部门应当定期开展通用航空飞行电磁环境监测，
周期办理
-/
def check_f42452526143_22 : Rule := ⟨.period, "省人民政府无线电主管部门", "定期", "开展通用航空飞行电磁环境监测"⟩
theorem rule_f42452526143_22 (e : Evidence) :
    review check_f42452526143_22 e = .complete ↔ fulfilled check_f42452526143_22 e :=
  complete_iff check_f42452526143_22 e
example : tests check_f42452526143_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第三十一条（节选）　从境外携带或者运载无线电发射设备进入本省的自然人、法人或者其他组织，应当依照国家有关规定办理入境手续；
依指定依据办理
-/
def check_f42452526143_31 : Rule := ⟨.basis, "从境外携带或者运载无线电发射设备进入本省的自然人、法人或者其他组织，", "依照国家有关规定", "办理入境手续"⟩
theorem rule_f42452526143_31 (e : Evidence) :
    review check_f42452526143_31 e = .complete ↔ fulfilled check_f42452526143_31 e :=
  complete_iff check_f42452526143_31 e
example : tests check_f42452526143_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第三十一条（节选）　未成年人有不良行为或者严重不良行为的，有关国家机关、居民委员会、村民委员会、学校、未成年人的父母或者其他监护人应当依照有关法律规定进行干预和矫治。
依指定依据办理
-/
def check_211c1696d7b9_31 : Rule := ⟨.basis, "未成年人有不良行为或者严重不良行为的，有关国家机关、居民委员会、村民委员会、学校、未成年人的父母或者其他监护人", "依照有关法律规定", "进行干预和矫治"⟩
theorem rule_211c1696d7b9_31 (e : Evidence) :
    review check_211c1696d7b9_31 e = .complete ↔ fulfilled check_211c1696d7b9_31 e :=
  complete_iff check_211c1696d7b9_31 e
example : tests check_211c1696d7b9_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第三条（节选）　届满应当及时进行换届选举，
及时办理
-/
def check_95be9d924bec_3 : Rule := ⟨.time, "届满", "及时", "进行换届选举"⟩
theorem rule_95be9d924bec_3 (e : Evidence) :
    review check_95be9d924bec_3 e = .complete ↔ fulfilled check_95be9d924bec_3 e :=
  complete_iff check_95be9d924bec_3 e
example : tests check_95be9d924bec_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第三十二条（节选）　因得票相等不能确定当选人的，应当当场就票数相同的被选人再次投票，
当场办理
-/
def check_95be9d924bec_32 : Rule := ⟨.time, "因得票相等不能确定当选人的，", "当场", "就票数相同的被选人再次投票"⟩
theorem rule_95be9d924bec_32 (e : Evidence) :
    review check_95be9d924bec_32 e = .complete ↔ fulfilled check_95be9d924bec_32 e :=
  complete_iff check_95be9d924bec_32 e
example : tests check_95be9d924bec_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第二十八条（节选）　有关市、县、自治县人民政府环境保护主管部门应当会同水行政主管部门制定辖区内的重大水污染事故应急预案。
会同办理
-/
def check_112288aac7f6_28 : Rule := ⟨.joint, "有关市、县、自治县人民政府环境保护主管部门", "会同水行政主管部门", "制定辖区内的重大水污染事故应急预案"⟩
theorem rule_112288aac7f6_28 (e : Evidence) :
    review check_112288aac7f6_28 e = .complete ↔ fulfilled check_112288aac7f6_28 e :=
  complete_iff check_112288aac7f6_28 e
example : tests check_112288aac7f6_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第八条（节选）　对正在建设的城镇违法建筑，市、县（区）、自治县人民政府负有查处职责的机关应当立即书面责令当事人停止建设，
立即办理
-/
def check_6d3e15d1f6f2_8 : Rule := ⟨.time, "对正在建设的城镇违法建筑，市、县（区）、自治县人民政府负有查处职责的机关", "立即", "书面责令当事人停止建设"⟩
theorem rule_6d3e15d1f6f2_8 (e : Evidence) :
    review check_6d3e15d1f6f2_8 e = .complete ↔ fulfilled check_6d3e15d1f6f2_8 e :=
  complete_iff check_6d3e15d1f6f2_8 e
example : tests check_6d3e15d1f6f2_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第十一条（节选）　对严重的侵害行为，应当及时向公安机关、教育行政部门报告，
及时办理
-/
def check_07ca87ca45ce_11 : Rule := ⟨.time, "对严重的侵害行为，", "及时", "向公安机关、教育行政部门报告"⟩
theorem rule_07ca87ca45ce_11 (e : Evidence) :
    review check_07ca87ca45ce_11 e = .complete ↔ fulfilled check_07ca87ca45ce_11 e :=
  complete_iff check_07ca87ca45ce_11 e
example : tests check_07ca87ca45ce_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第十三条（节选）　处理结果应当书面通知当事人。
书面方式
-/
def check_68bc4ca3ed03_13 : Rule := ⟨.written, "处理结果", "书面", "通知当事人"⟩
theorem rule_68bc4ca3ed03_13 (e : Evidence) :
    review check_68bc4ca3ed03_13 e = .complete ↔ fulfilled check_68bc4ca3ed03_13 e :=
  complete_iff check_68bc4ca3ed03_13 e
example : tests check_68bc4ca3ed03_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第三十三条（节选）　在林区依托森林资源从事旅游活动的景区景点经营单位，应当及时组织清扫枯枝落叶等可燃物；
及时办理
-/
def check_e9152350f818_33 : Rule := ⟨.time, "在林区依托森林资源从事旅游活动的景区景点经营单位，", "及时", "组织清扫枯枝落叶等可燃物"⟩
theorem rule_e9152350f818_33 (e : Evidence) :
    review check_e9152350f818_33 e = .complete ↔ fulfilled check_e9152350f818_33 e :=
  complete_iff check_e9152350f818_33 e
example : tests check_e9152350f818_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第四十二条（节选）　接到报告的当地人民政府或者森林防火指挥机构应当立即派人赶赴现场，
立即办理
-/
def check_e9152350f818_42 : Rule := ⟨.time, "接到报告的当地人民政府或者森林防火指挥机构", "立即", "派人赶赴现场"⟩
theorem rule_e9152350f818_42 (e : Evidence) :
    review check_e9152350f818_42 e = .complete ↔ fulfilled check_e9152350f818_42 e :=
  complete_iff check_e9152350f818_42 e
example : tests check_e9152350f818_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第四十六条（节选）　毗邻交界地区发现森林火灾，当地森林防火指挥机构应当立即全力组织扑救，
立即办理
-/
def check_e9152350f818_46 : Rule := ⟨.time, "毗邻交界地区发现森林火灾，当地森林防火指挥机构", "立即", "全力组织扑救"⟩
theorem rule_e9152350f818_46 (e : Evidence) :
    review check_e9152350f818_46 e = .complete ↔ fulfilled check_e9152350f818_46 e :=
  complete_iff check_e9152350f818_46 e
example : tests check_e9152350f818_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第五十条（节选）　森林火灾扑灭后，县级以上人民政府林业主管部门应当及时会同有关部门，
及时办理
-/
def check_e9152350f818_50 : Rule := ⟨.time, "森林火灾扑灭后，县级以上人民政府林业主管部门", "及时", "会同有关部门"⟩
theorem rule_e9152350f818_50 (e : Evidence) :
    review check_e9152350f818_50 e = .complete ↔ fulfilled check_e9152350f818_50 e :=
  complete_iff check_e9152350f818_50 e
example : tests check_e9152350f818_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第十四条（节选）　市、县、自治县人民政府环境保护主管部门应当会同有关部门按照国家水污染防治的要求和本行政区域实际情况，
会同办理
-/
def check_92329498e39f_14 : Rule := ⟨.joint, "市、县、自治县人民政府环境保护主管部门", "会同有关部门", "按照国家水污染防治的要求和本行政区域实际情况"⟩
theorem rule_92329498e39f_14 (e : Evidence) :
    review check_92329498e39f_14 e = .complete ↔ fulfilled check_92329498e39f_14 e :=
  complete_iff check_92329498e39f_14 e
example : tests check_92329498e39f_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第四十九条（节选）　向水体排放污染物的企业事业单位和其他生产经营者，应当按照国家和本省有关规定设置排污口；
依指定依据办理
-/
def check_92329498e39f_49 : Rule := ⟨.basis, "向水体排放污染物的企业事业单位和其他生产经营者，", "按照国家和本省有关规定", "设置排污口"⟩
theorem rule_92329498e39f_49 (e : Evidence) :
    review check_92329498e39f_49 e = .complete ↔ fulfilled check_92329498e39f_49 e :=
  complete_iff check_92329498e39f_49 e
example : tests check_92329498e39f_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第五十条（节选）　省人民政府环境保护主管部门应当会同同级有关部门根据流域生态环境功能需要，
会同办理
-/
def check_92329498e39f_50 : Rule := ⟨.joint, "省人民政府环境保护主管部门", "会同同级有关部门", "根据流域生态环境功能需要"⟩
theorem rule_92329498e39f_50 (e : Evidence) :
    review check_92329498e39f_50 e = .complete ↔ fulfilled check_92329498e39f_50 e :=
  complete_iff check_92329498e39f_50 e
example : tests check_92329498e39f_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第五十一条（节选）　环境保护主管部门发现重点排污单位的水污染物排放自动监测设备传输数据异常，应当及时进行调查。
及时办理
-/
def check_92329498e39f_51 : Rule := ⟨.time, "环境保护主管部门发现重点排污单位的水污染物排放自动监测设备传输数据异常，", "及时", "进行调查"⟩
theorem rule_92329498e39f_51 (e : Evidence) :
    review check_92329498e39f_51 e = .complete ↔ fulfilled check_92329498e39f_51 e :=
  complete_iff check_92329498e39f_51 e
example : tests check_92329498e39f_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第五十二条（节选）　重点排污单位应当如实向社会公开其主要水污染物的名称、排放方式、排放浓度和总量、超标排放情况，
如实提供
-/
def check_92329498e39f_52 : Rule := ⟨.truthful, "重点排污单位", "如实", "向社会公开其主要水污染物的名称、排放方式、排放浓度和总量、超标排放情况"⟩
theorem rule_92329498e39f_52 (e : Evidence) :
    review check_92329498e39f_52 e = .complete ↔ fulfilled check_92329498e39f_52 e :=
  complete_iff check_92329498e39f_52 e
example : tests check_92329498e39f_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第六条（节选）　沿海一线地区（含岛屿）应当按照国家规定设置公安边防派出所，
依指定依据办理
-/
def check_6ac0902661c9_6 : Rule := ⟨.basis, "沿海一线地区（含岛屿）", "按照国家规定", "设置公安边防派出所"⟩
theorem rule_6ac0902661c9_6 (e : Evidence) :
    review check_6ac0902661c9_6 e = .complete ↔ fulfilled check_6ac0902661c9_6 e :=
  complete_iff check_6ac0902661c9_6 e
example : tests check_6ac0902661c9_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第二十六条（节选）　船舶丢失、被盗被劫持或者发生其他意外事故，船舶所有人或者负责人应当立即向事故发生地公安机关和出海边防证件申领地公安边防机关报告。
立即办理
-/
def check_6ac0902661c9_26 : Rule := ⟨.time, "船舶丢失、被盗被劫持或者发生其他意外事故，船舶所有人或者负责人", "立即", "向事故发生地公安机关和出海边防证件申领地公安边防机关报告"⟩
theorem rule_6ac0902661c9_26 (e : Evidence) :
    review check_6ac0902661c9_26 e = .complete ↔ fulfilled check_6ac0902661c9_26 e :=
  complete_iff check_6ac0902661c9_26 e
example : tests check_6ac0902661c9_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第六条（节选）　省人民政府和沿海市、县、自治县人民政府应当定期向本级人民代表大会常务委员会报告沿海防护林建设和保护目标管理责任制的执行情况。
周期办理
-/
def check_8e65e8c1b75f_6 : Rule := ⟨.period, "省人民政府和沿海市、县、自治县人民政府", "定期", "向本级人民代表大会常务委员会报告沿海防护林建设和保护目标管理责任制的执行情况"⟩
theorem rule_8e65e8c1b75f_6 (e : Evidence) :
    review check_8e65e8c1b75f_6 e = .complete ↔ fulfilled check_8e65e8c1b75f_6 e :=
  complete_iff check_8e65e8c1b75f_6 e
example : tests check_8e65e8c1b75f_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第十七条（节选）　工程建设项目验收涉及的测绘工作应当根据国家和本省有关规定实行联合测绘。
依指定依据办理
-/
def check_259d9aa9d1dc_17 : Rule := ⟨.basis, "工程建设项目验收涉及的测绘工作", "根据国家和本省有关规定", "实行联合测绘"⟩
theorem rule_259d9aa9d1dc_17 (e : Evidence) :
    review check_259d9aa9d1dc_17 e = .complete ↔ fulfilled check_259d9aa9d1dc_17 e :=
  complete_iff check_259d9aa9d1dc_17 e
example : tests check_259d9aa9d1dc_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第二十四条（节选）　省测绘地理信息主管部门应当向社会公布本省行政区域的标准样图，
社会公开
-/
def check_259d9aa9d1dc_24 : Rule := ⟨.publicNotice, "省测绘地理信息主管部门", "向社会", "公布本省行政区域的标准样图"⟩
theorem rule_259d9aa9d1dc_24 (e : Evidence) :
    review check_259d9aa9d1dc_24 e = .complete ↔ fulfilled check_259d9aa9d1dc_24 e :=
  complete_iff check_259d9aa9d1dc_24 e
example : tests check_259d9aa9d1dc_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第二十九条（节选）　省和市、县、自治县测绘地理信息主管部门应当会同有关部门制定测绘地理信息产业发展政策，
会同办理
-/
def check_259d9aa9d1dc_29 : Rule := ⟨.joint, "省和市、县、自治县测绘地理信息主管部门", "会同有关部门", "制定测绘地理信息产业发展政策"⟩
theorem rule_259d9aa9d1dc_29 (e : Evidence) :
    review check_259d9aa9d1dc_29 e = .complete ↔ fulfilled check_259d9aa9d1dc_29 e :=
  complete_iff check_259d9aa9d1dc_29 e
example : tests check_259d9aa9d1dc_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第十五条（节选）　遇险船舶、设施、航空器及人员经过自救、他救脱离险情的，或者报警后险情发生变化的，应当及时向海上搜救机构报告。
及时办理
-/
def check_40a5c8f5e54a_15 : Rule := ⟨.time, "遇险船舶、设施、航空器及人员经过自救、他救脱离险情的，或者报警后险情发生变化的，", "及时", "向海上搜救机构报告"⟩
theorem rule_40a5c8f5e54a_15 (e : Evidence) :
    review check_40a5c8f5e54a_15 e = .complete ↔ fulfilled check_40a5c8f5e54a_15 e :=
  complete_iff check_40a5c8f5e54a_15 e
example : tests check_40a5c8f5e54a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第二十四条（节选）　省和沿海市、县、自治县人民政府及公安、民政、卫生、外事、出入境管理、旅游等部门应当依照国家和本省有关规定做好遇险人员的善后及相关管理工作。
依指定依据办理
-/
def check_40a5c8f5e54a_24 : Rule := ⟨.basis, "省和沿海市、县、自治县人民政府及公安、民政、卫生、外事、出入境管理、旅游等部门", "依照国家和本省有关规定", "做好遇险人员的善后及相关管理工作"⟩
theorem rule_40a5c8f5e54a_24 (e : Evidence) :
    review check_40a5c8f5e54a_24 e = .complete ↔ fulfilled check_40a5c8f5e54a_24 e :=
  complete_iff check_40a5c8f5e54a_24 e
example : tests check_40a5c8f5e54a_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第二十七条（节选）　搜救行动结束后，海上搜救机构应当按照有关规定开展搜救行动的后评估，
依指定依据办理
-/
def check_40a5c8f5e54a_27 : Rule := ⟨.basis, "搜救行动结束后，海上搜救机构", "按照有关规定", "开展搜救行动的后评估"⟩
theorem rule_40a5c8f5e54a_27 (e : Evidence) :
    review check_40a5c8f5e54a_27 e = .complete ↔ fulfilled check_40a5c8f5e54a_27 e :=
  complete_iff check_40a5c8f5e54a_27 e
example : tests check_40a5c8f5e54a_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第三十三条（节选）　船舶、设施、航空器应当按照国家和本省有关规定配备海上报警、救生、消防、导航等设施设备，
依指定依据办理
-/
def check_40a5c8f5e54a_33 : Rule := ⟨.basis, "船舶、设施、航空器", "按照国家和本省有关规定", "配备海上报警、救生、消防、导航等设施设备"⟩
theorem rule_40a5c8f5e54a_33 (e : Evidence) :
    review check_40a5c8f5e54a_33 e = .complete ↔ fulfilled check_40a5c8f5e54a_33 e :=
  complete_iff check_40a5c8f5e54a_33 e
example : tests check_40a5c8f5e54a_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第七条（节选）　省人民政府和沿海市、县、自治县人民政府应当每年将所辖区域海洋环境质量状况、重点海域排污总量控制制度实施情况向本级人民代表大会及其常务委员会报告。
逐年办理
-/
def check_cf28889c0d39_7 : Rule := ⟨.period, "省人民政府和沿海市、县、自治县人民政府", "每年", "将所辖区域海洋环境质量状况、重点海域排污总量控制制度实施情况向本级人民代表大会及其常务委员会报告"⟩
theorem rule_cf28889c0d39_7 (e : Evidence) :
    review check_cf28889c0d39_7 e = .complete ↔ fulfilled check_cf28889c0d39_7 e :=
  complete_iff check_cf28889c0d39_7 e
example : tests check_cf28889c0d39_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第十一条（节选）　省人民政府和沿海市、县、自治县人民政府海洋行政主管部门应当会同有关部门建立海洋环境监测、监视网络，
会同办理
-/
def check_cf28889c0d39_11 : Rule := ⟨.joint, "省人民政府和沿海市、县、自治县人民政府海洋行政主管部门", "会同有关部门", "建立海洋环境监测、监视网络"⟩
theorem rule_cf28889c0d39_11 (e : Evidence) :
    review check_cf28889c0d39_11 e = .complete ↔ fulfilled check_cf28889c0d39_11 e :=
  complete_iff check_cf28889c0d39_11 e
example : tests check_cf28889c0d39_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第二十七条（节选）　造船、修船、拆船、打捞船舶的单位，必须按照有关规定配备防污设备和器材；
依指定依据办理
-/
def check_cf28889c0d39_27 : Rule := ⟨.basis, "造船、修船、拆船、打捞船舶的单位，", "按照有关规定", "配备防污设备和器材"⟩
theorem rule_cf28889c0d39_27 (e : Evidence) :
    review check_cf28889c0d39_27 e = .complete ↔ fulfilled check_cf28889c0d39_27 e :=
  complete_iff check_cf28889c0d39_27 e
example : tests check_cf28889c0d39_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第三十条（节选）　省海洋行政主管部门应当定期对海洋倾倒区的海洋环境状况进行监测。
周期办理
-/
def check_cf28889c0d39_30 : Rule := ⟨.period, "省海洋行政主管部门", "定期", "对海洋倾倒区的海洋环境状况进行监测"⟩
theorem rule_cf28889c0d39_30 (e : Evidence) :
    review check_cf28889c0d39_30 e = .complete ↔ fulfilled check_cf28889c0d39_30 e :=
  complete_iff check_cf28889c0d39_30 e
example : tests check_cf28889c0d39_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第三十三条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营者，
立即办理
-/
def check_1f668803a248_33 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营者"⟩
theorem rule_1f668803a248_33 (e : Evidence) :
    review check_1f668803a248_33 e = .complete ↔ fulfilled check_1f668803a248_33 e :=
  complete_iff check_1f668803a248_33 e
example : tests check_1f668803a248_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第三十条（节选）　乡镇人民政府、街道办事处、村（居）民委员会应当定期检查所管辖区域内的爱国卫生工作。
周期办理
-/
def check_1e8dbf9f5a46_30 : Rule := ⟨.period, "乡镇人民政府、街道办事处、村（居）民委员会", "定期", "检查所管辖区域内的爱国卫生工作"⟩
theorem rule_1e8dbf9f5a46_30 (e : Evidence) :
    review check_1e8dbf9f5a46_30 e = .complete ↔ fulfilled check_1e8dbf9f5a46_30 e :=
  complete_iff check_1e8dbf9f5a46_30 e
example : tests check_1e8dbf9f5a46_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第八条（节选）　省和沿海市、县、自治县人民政府应当定期组织对珊瑚礁保护成效进行评估，
周期办理
-/
def check_d6b24cae87af_8 : Rule := ⟨.period, "省和沿海市、县、自治县人民政府", "定期", "组织对珊瑚礁保护成效进行评估"⟩
theorem rule_d6b24cae87af_8 (e : Evidence) :
    review check_d6b24cae87af_8 e = .complete ↔ fulfilled check_d6b24cae87af_8 e :=
  complete_iff check_d6b24cae87af_8 e
example : tests check_d6b24cae87af_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第十二条（节选）　邮政企业和快递企业对没有相关审批证件的珊瑚礁、砗磲及其制品，应当及时通知工商行政管理部门、海洋主管部门或者渔业主管部门处理，
及时办理
-/
def check_d6b24cae87af_12 : Rule := ⟨.time, "邮政企业和快递企业对没有相关审批证件的珊瑚礁、砗磲及其制品，", "及时", "通知工商行政管理部门、海洋主管部门或者渔业主管部门处理"⟩
theorem rule_d6b24cae87af_12 (e : Evidence) :
    review check_d6b24cae87af_12 e = .complete ↔ fulfilled check_d6b24cae87af_12 e :=
  complete_iff check_d6b24cae87af_12 e
example : tests check_d6b24cae87af_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第十一条（节选）　省人民政府应当向社会公布生态保护红线的具体范围、坐标、管控要求和保护管理情况等相关信息，
社会公开
-/
def check_5b94af03ea2b_11 : Rule := ⟨.publicNotice, "省人民政府", "向社会", "公布生态保护红线的具体范围、坐标、管控要求和保护管理情况等相关信息"⟩
theorem rule_5b94af03ea2b_11 (e : Evidence) :
    review check_5b94af03ea2b_11 e = .complete ↔ fulfilled check_5b94af03ea2b_11 e :=
  complete_iff check_5b94af03ea2b_11 e
example : tests check_5b94af03ea2b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第十一条（节选）　省和市、县、自治县人民政府生态环境主管部门应当会同有关部门根据生态环境监测情况组织开展本行政区域生态环境评价工作。
会同办理
-/
def check_764739cdae21_11 : Rule := ⟨.joint, "省和市、县、自治县人民政府生态环境主管部门", "会同有关部门", "根据生态环境监测情况组织开展本行政区域生态环境评价工作"⟩
theorem rule_764739cdae21_11 (e : Evidence) :
    review check_764739cdae21_11 e = .complete ↔ fulfilled check_764739cdae21_11 e :=
  complete_iff check_764739cdae21_11 e
example : tests check_764739cdae21_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第二十三条（节选）　海上作业钩住海底电缆的，海上作业者应当立即停止作业，
立即办理
-/
def check_b939f600d908_23 : Rule := ⟨.time, "海上作业钩住海底电缆的，海上作业者", "立即", "停止作业"⟩
theorem rule_b939f600d908_23 (e : Evidence) :
    review check_b939f600d908_23 e = .complete ↔ fulfilled check_b939f600d908_23 e :=
  complete_iff check_b939f600d908_23 e
example : tests check_b939f600d908_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第十五条（节选）　自然资源和规划、农业农村、生态环境等部门应当定期向税务机关提供农用地转用、经批准临时占地、改变原占地用途、未批先占农用地查处、土地损毁、土地复垦等信息，
周期办理
-/
def check_4aad6caace83_15 : Rule := ⟨.period, "自然资源和规划、农业农村、生态环境等部门", "定期", "向税务机关提供农用地转用、经批准临时占地、改变原占地用途、未批先占农用地查处、土地损毁、土地复垦等信息"⟩
theorem rule_4aad6caace83_15 (e : Evidence) :
    review check_4aad6caace83_15 e = .complete ↔ fulfilled check_4aad6caace83_15 e :=
  complete_iff check_4aad6caace83_15 e
example : tests check_4aad6caace83_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第十九条（节选）　对于捐赠者的查询，红十字会应当及时如实答复，
及时办理
-/
def check_71b23470f524_19 : Rule := ⟨.time, "对于捐赠者的查询，红十字会", "及时", "如实答复"⟩
theorem rule_71b23470f524_19 (e : Evidence) :
    review check_71b23470f524_19 e = .complete ↔ fulfilled check_71b23470f524_19 e :=
  complete_iff check_71b23470f524_19 e
example : tests check_71b23470f524_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第十三条（节选）　市、县（区）网格主管部门应当会同相关部门制定网格化服务管理事项清单，
会同办理
-/
def check_60bfad2c2212_13 : Rule := ⟨.joint, "市、县（区）网格主管部门", "会同相关部门", "制定网格化服务管理事项清单"⟩
theorem rule_60bfad2c2212_13 (e : Evidence) :
    review check_60bfad2c2212_13 e = .complete ↔ fulfilled check_60bfad2c2212_13 e :=
  complete_iff check_60bfad2c2212_13 e
example : tests check_60bfad2c2212_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第二十条（节选）　县级以上网格主管部门应当会同相关部门对网格员开展专业技能培训，
会同办理
-/
def check_60bfad2c2212_20 : Rule := ⟨.joint, "县级以上网格主管部门", "会同相关部门", "对网格员开展专业技能培训"⟩
theorem rule_60bfad2c2212_20 (e : Evidence) :
    review check_60bfad2c2212_20 e = .complete ↔ fulfilled check_60bfad2c2212_20 e :=
  complete_iff check_60bfad2c2212_20 e
example : tests check_60bfad2c2212_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第十八条（节选）　申请设立国家级自然保护区，应当按照国家有关规定报送申请设立材料。
依指定依据办理
-/
def check_91fccf5c65b4_18 : Rule := ⟨.basis, "申请设立国家级自然保护区，", "按照国家有关规定", "报送申请设立材料"⟩
theorem rule_91fccf5c65b4_18 (e : Evidence) :
    review check_91fccf5c65b4_18 e = .complete ↔ fulfilled check_91fccf5c65b4_18 e :=
  complete_iff check_91fccf5c65b4_18 e
example : tests check_91fccf5c65b4_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第二十五条（节选）　自然保护区设立后，自然保护区所在地市、县、自治县人民政府应当及时处理自然保护区内的土地权属争议，
及时办理
-/
def check_91fccf5c65b4_25 : Rule := ⟨.time, "自然保护区设立后，自然保护区所在地市、县、自治县人民政府", "及时", "处理自然保护区内的土地权属争议"⟩
theorem rule_91fccf5c65b4_25 (e : Evidence) :
    review check_91fccf5c65b4_25 e = .complete ↔ fulfilled check_91fccf5c65b4_25 e :=
  complete_iff check_91fccf5c65b4_25 e
example : tests check_91fccf5c65b4_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第四十条（节选）　自然保护区受到破坏和影响时，自然保护区管理机构应当及时查处或者采取措施，
及时办理
-/
def check_91fccf5c65b4_40 : Rule := ⟨.time, "自然保护区受到破坏和影响时，自然保护区管理机构", "及时", "查处或者采取措施"⟩
theorem rule_91fccf5c65b4_40 (e : Evidence) :
    review check_91fccf5c65b4_40 e = .complete ↔ fulfilled check_91fccf5c65b4_40 e :=
  complete_iff check_91fccf5c65b4_40 e
example : tests check_91fccf5c65b4_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第十二条（节选）　港口经营人和船舶所有人、经营人或者管理人，应当按照国家和本省有关规定制定岸电设施、船舶受电设施建设和改造计划并组织实施。
依指定依据办理
-/
def check_3ea86ae5dc84_12 : Rule := ⟨.basis, "港口经营人和船舶所有人、经营人或者管理人，", "按照国家和本省有关规定", "制定岸电设施、船舶受电设施建设和改造计划并组织实施"⟩
theorem rule_3ea86ae5dc84_12 (e : Evidence) :
    review check_3ea86ae5dc84_12 e = .complete ↔ fulfilled check_3ea86ae5dc84_12 e :=
  complete_iff check_3ea86ae5dc84_12 e
example : tests check_3ea86ae5dc84_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第二十三条（节选）　原油成品油码头、原油成品油运输船舶，应当按照国家有关规定配备油气回收设施并保持正常使用。
依指定依据办理
-/
def check_3ea86ae5dc84_23 : Rule := ⟨.basis, "原油成品油码头、原油成品油运输船舶，", "按照国家有关规定", "配备油气回收设施并保持正常使用"⟩
theorem rule_3ea86ae5dc84_23 (e : Evidence) :
    review check_3ea86ae5dc84_23 e = .complete ↔ fulfilled check_3ea86ae5dc84_23 e :=
  complete_iff check_3ea86ae5dc84_23 e
example : tests check_3ea86ae5dc84_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第三十四条（节选）　船舶发生污染事故或者发生可能造成环境污染的险情，船舶、港口、码头、装卸站、游艇俱乐部、游艇租赁业务经营人以及有关作业单位等应当立即启动相应的应急预案，
立即办理
-/
def check_3ea86ae5dc84_34 : Rule := ⟨.time, "船舶发生污染事故或者发生可能造成环境污染的险情，船舶、港口、码头、装卸站、游艇俱乐部、游艇租赁业务经营人以及有关作业单位等", "立即", "启动相应的应急预案"⟩
theorem rule_3ea86ae5dc84_34 (e : Evidence) :
    review check_3ea86ae5dc84_34 e = .complete ↔ fulfilled check_3ea86ae5dc84_34 e :=
  complete_iff check_3ea86ae5dc84_34 e
example : tests check_3ea86ae5dc84_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第三十九条（节选）　海事管理机构和省人民政府相关主管部门应当按照国家规定履行我国缔结或者参加的与海洋环境保护有关的国际条约、区域合作协议，
依指定依据办理
-/
def check_3ea86ae5dc84_39 : Rule := ⟨.basis, "海事管理机构和省人民政府相关主管部门", "按照国家规定", "履行我国缔结或者参加的与海洋环境保护有关的国际条约、区域合作协议"⟩
theorem rule_3ea86ae5dc84_39 (e : Evidence) :
    review check_3ea86ae5dc84_39 e = .complete ↔ fulfilled check_3ea86ae5dc84_39 e :=
  complete_iff check_3ea86ae5dc84_39 e
example : tests check_3ea86ae5dc84_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第十九条（节选）　政府投资的公益性建筑、大型公共建筑以及保障性住房应当按照国家规定执行绿色建筑标准。
依指定依据办理
-/
def check_2eb23fab9946_19 : Rule := ⟨.basis, "政府投资的公益性建筑、大型公共建筑以及保障性住房", "按照国家规定", "执行绿色建筑标准"⟩
theorem rule_2eb23fab9946_19 (e : Evidence) :
    review check_2eb23fab9946_19 e = .complete ↔ fulfilled check_2eb23fab9946_19 e :=
  complete_iff check_2eb23fab9946_19 e
example : tests check_2eb23fab9946_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018272b156915c6d
原文节选
第五条（节选）　规章对违反行政管理秩序行为设定罚款后，法律、法规又对同一行为作出罚款规定的，规章制定机关应当及时修改与上位法不一致的规定。
及时办理
-/
def check_22b3a6690805_5 : Rule := ⟨.time, "规章对违反行政管理秩序行为设定罚款后，法律、法规又对同一行为作出罚款规定的，规章制定机关", "及时", "修改与上位法不一致的规定"⟩
theorem rule_22b3a6690805_5 (e : Evidence) :
    review check_22b3a6690805_5 e = .complete ↔ fulfilled check_22b3a6690805_5 e :=
  complete_iff check_22b3a6690805_5 e
example : tests check_22b3a6690805_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第二十七条（节选）　已破损的信报箱，产权人或者其委托的物业服务企业应当及时维修或者更新。
及时办理
-/
def check_54f7ec134c97_27 : Rule := ⟨.time, "已破损的信报箱，产权人或者其委托的物业服务企业", "及时", "维修或者更新"⟩
theorem rule_54f7ec134c97_27 (e : Evidence) :
    review check_54f7ec134c97_27 e = .complete ↔ fulfilled check_54f7ec134c97_27 e :=
  complete_iff check_54f7ec134c97_27 e
example : tests check_54f7ec134c97_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第二十九条（节选）　发生重大交通事故不能当场放行的，交通民警应当及时通知邮政企业，
及时办理
-/
def check_54f7ec134c97_29 : Rule := ⟨.time, "发生重大交通事故不能当场放行的，交通民警", "及时", "通知邮政企业"⟩
theorem rule_54f7ec134c97_29 (e : Evidence) :
    review check_54f7ec134c97_29 e = .complete ↔ fulfilled check_54f7ec134c97_29 e :=
  complete_iff check_54f7ec134c97_29 e
example : tests check_54f7ec134c97_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第六条（节选）　对难以自行排除的，应当及时向铁路监督管理机构、所在地人民政府报告，
及时办理
-/
def check_bdadb3aadfc6_6 : Rule := ⟨.time, "对难以自行排除的，", "及时", "向铁路监督管理机构、所在地人民政府报告"⟩
theorem rule_bdadb3aadfc6_6 (e : Evidence) :
    review check_bdadb3aadfc6_6 e = .complete ↔ fulfilled check_bdadb3aadfc6_6 e :=
  complete_iff check_bdadb3aadfc6_6 e
example : tests check_bdadb3aadfc6_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第三十七条（节选）　县级以上人民政府环境保护主管部门或者其他依法行使环境监督管理权的部门，对饮用水水源保护区及相关流域、区域排污单位的排污情况进行现场检查时，被检查单位和个人必须如实反映情况、提供资料，
如实提供
-/
def check_b5843ebd5bd0_37 : Rule := ⟨.truthful, "县级以上人民政府环境保护主管部门或者其他依法行使环境监督管理权的部门，对饮用水水源保护区及相关流域、区域排污单位的排污情况进行现场检查时，被检查单位和个人", "如实", "反映情况、提供资料"⟩
theorem rule_b5843ebd5bd0_37 (e : Evidence) :
    review check_b5843ebd5bd0_37 e = .complete ↔ fulfilled check_b5843ebd5bd0_37 e :=
  complete_iff check_b5843ebd5bd0_37 e
example : tests check_b5843ebd5bd0_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
