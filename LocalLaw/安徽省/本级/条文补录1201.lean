import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第六十三条（节选）　自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章规定的，有关机关应当及时提出建议，
及时办理
-/
def check_9698b9dfea35_63 : Rule := ⟨.time, "自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章规定的，有关机关", "及时", "提出建议"⟩
theorem rule_9698b9dfea35_63 (e : Evidence) :
    review check_9698b9dfea35_63 e = .complete ↔ fulfilled check_9698b9dfea35_63 e :=
  complete_iff check_9698b9dfea35_63 e
example : tests check_9698b9dfea35_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第十八条（节选）　建筑物应当定期进行维修，
周期办理
-/
def check_e398a73395eb_18 : Rule := ⟨.period, "建筑物", "定期", "进行维修"⟩
theorem rule_e398a73395eb_18 (e : Evidence) :
    review check_e398a73395eb_18 e = .complete ↔ fulfilled check_e398a73395eb_18 e :=
  complete_iff check_e398a73395eb_18 e
example : tests check_e398a73395eb_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第三十五条（节选）　乡镇人民代表大会代表，如果被逮捕、受刑事审判、或者被采取法律规定的其他限制人身自由的措施，执行机关应当立即报告乡镇人民代表大会。
立即办理
-/
def check_c2c6ff74b783_35 : Rule := ⟨.time, "乡镇人民代表大会代表，如果被逮捕、受刑事审判、或者被采取法律规定的其他限制人身自由的措施，执行机关", "立即", "报告乡镇人民代表大会"⟩
theorem rule_c2c6ff74b783_35 (e : Evidence) :
    review check_c2c6ff74b783_35 e = .complete ↔ fulfilled check_c2c6ff74b783_35 e :=
  complete_iff check_c2c6ff74b783_35 e
example : tests check_c2c6ff74b783_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第四十一条（节选）　乡镇人民代表大会代表应当定期向原选区选民报告履职情况，
周期办理
-/
def check_c2c6ff74b783_41 : Rule := ⟨.period, "乡镇人民代表大会代表", "定期", "向原选区选民报告履职情况"⟩
theorem rule_c2c6ff74b783_41 (e : Evidence) :
    review check_c2c6ff74b783_41 e = .complete ↔ fulfilled check_c2c6ff74b783_41 e :=
  complete_iff check_c2c6ff74b783_41 e
example : tests check_c2c6ff74b783_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第三十二条（节选）　个人求职，应当如实提供本人基本信息、有效身份证件以及与应聘岗位相关的知识技能、工作经历等情况。
如实提供
-/
def check_9979e6132a52_32 : Rule := ⟨.truthful, "个人求职，", "如实", "提供本人基本信息、有效身份证件以及与应聘岗位相关的知识技能、工作经历等情况"⟩
theorem rule_9979e6132a52_32 (e : Evidence) :
    review check_9979e6132a52_32 e = .complete ↔ fulfilled check_9979e6132a52_32 e :=
  complete_iff check_9979e6132a52_32 e
example : tests check_9979e6132a52_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第四十八条（节选）　县级以上人民政府人力资源社会保障行政部门对人力资源服务机构从事网络招聘服务监督检查的情况，应当及时向社会公布。
及时办理
-/
def check_9979e6132a52_48 : Rule := ⟨.time, "县级以上人民政府人力资源社会保障行政部门对人力资源服务机构从事网络招聘服务监督检查的情况，", "及时", "向社会公布"⟩
theorem rule_9979e6132a52_48 (e : Evidence) :
    review check_9979e6132a52_48 e = .complete ↔ fulfilled check_9979e6132a52_48 e :=
  complete_iff check_9979e6132a52_48 e
example : tests check_9979e6132a52_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第八十五条（节选）　法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在《安徽省人民代表大会常务委员会公报》和中国人大网、安徽人大网以及《安徽日报》上刊载。
及时办理
-/
def check_f6f074ff7291_85 : Rule := ⟨.time, "法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在《安徽省人民代表大会常务委员会公报》和中国人大网、安徽人大网以及《安徽日报》上刊载"⟩
theorem rule_f6f074ff7291_85 (e : Evidence) :
    review check_f6f074ff7291_85 e = .complete ↔ fulfilled check_f6f074ff7291_85 e :=
  complete_iff check_f6f074ff7291_85 e
example : tests check_f6f074ff7291_85 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第七条（节选）　常务委员会办事机构应当及时将专题询问的相关事宜通知被询问单位。
及时办理
-/
def check_02df75c25954_7 : Rule := ⟨.time, "常务委员会办事机构", "及时", "将专题询问的相关事宜通知被询问单位"⟩
theorem rule_02df75c25954_7 (e : Evidence) :
    review check_02df75c25954_7 e = .complete ↔ fulfilled check_02df75c25954_7 e :=
  complete_iff check_02df75c25954_7 e
example : tests check_02df75c25954_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第十二条（节选）　省人大常委会在开展听取和审议专项工作报告、执法检查、专题询问或者工作评议等工作后，省人大常委会有关工作机构应当及时将有关审议意见书、满意度测评结果、执法检查报告等，
及时办理
-/
def check_696ac2433f5d_12 : Rule := ⟨.time, "省人大常委会在开展听取和审议专项工作报告、执法检查、专题询问或者工作评议等工作后，省人大常委会有关工作机构", "及时", "将有关审议意见书、满意度测评结果、执法检查报告等"⟩
theorem rule_696ac2433f5d_12 (e : Evidence) :
    review check_696ac2433f5d_12 e = .complete ↔ fulfilled check_696ac2433f5d_12 e :=
  complete_iff check_696ac2433f5d_12 e
example : tests check_696ac2433f5d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第五条（节选）　省人大代表联名提出的议题采纳情况，有关工作机构应当及时向代表反馈。
及时办理
-/
def check_00c214b84e8b_5 : Rule := ⟨.time, "省人大代表联名提出的议题采纳情况，有关工作机构", "及时", "向代表反馈"⟩
theorem rule_00c214b84e8b_5 (e : Evidence) :
    review check_00c214b84e8b_5 e = .complete ↔ fulfilled check_00c214b84e8b_5 e :=
  complete_iff check_00c214b84e8b_5 e
example : tests check_00c214b84e8b_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第九条（节选）　对于政治性、政策性、专业性较强的法规草案，应当书面征求有关单位、专家学者意见，
书面方式
-/
def check_b4219dd11694_9 : Rule := ⟨.written, "对于政治性、政策性、专业性较强的法规草案，", "书面", "征求有关单位、专家学者意见"⟩
theorem rule_b4219dd11694_9 (e : Evidence) :
    review check_b4219dd11694_9 e = .complete ↔ fulfilled check_b4219dd11694_9 e :=
  complete_iff check_b4219dd11694_9 e
example : tests check_b4219dd11694_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第六条（节选）　健全讨论、决定重大事项协调机制，省人大常委会有关工作机构与省人民政府、省高级人民法院、省人民检察院工作部门应当及时沟通协商讨论、决定重大事项的议题。
及时办理
-/
def check_5e3c62c7c5ba_6 : Rule := ⟨.time, "健全讨论、决定重大事项协调机制，省人大常委会有关工作机构与省人民政府、省高级人民法院、省人民检察院工作部门", "及时", "沟通协商讨论、决定重大事项的议题"⟩
theorem rule_5e3c62c7c5ba_6 (e : Evidence) :
    review check_5e3c62c7c5ba_6 e = .complete ↔ fulfilled check_5e3c62c7c5ba_6 e :=
  complete_iff check_5e3c62c7c5ba_6 e
example : tests check_5e3c62c7c5ba_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第二十条（节选）　拟提请常务委员会会议审议的议案，提案人、有关的专门委员会或者常务委员会的有关工作机构应当按照有关规定向常务委员会提供参阅资料。
依指定依据办理
-/
def check_2ae63ddb6c9a_20 : Rule := ⟨.basis, "拟提请常务委员会会议审议的议案，提案人、有关的专门委员会或者常务委员会的有关工作机构", "按照有关规定", "向常务委员会提供参阅资料"⟩
theorem rule_2ae63ddb6c9a_20 (e : Evidence) :
    review check_2ae63ddb6c9a_20 e = .complete ↔ fulfilled check_2ae63ddb6c9a_20 e :=
  complete_iff check_2ae63ddb6c9a_20 e
example : tests check_2ae63ddb6c9a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第五十三条（节选）　提名人应当如实介绍所提名的候选人的情况，
如实提供
-/
def check_718df954bca4_53 : Rule := ⟨.truthful, "提名人", "如实", "介绍所提名的候选人的情况"⟩
theorem rule_718df954bca4_53 (e : Evidence) :
    review check_718df954bca4_53 e = .complete ↔ fulfilled check_718df954bca4_53 e :=
  complete_iff check_718df954bca4_53 e
example : tests check_718df954bca4_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第八十条（节选）　省人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，以及法规草案的说明、审议结果报告等，应当及时在省人民代表大会常务委员会公报和安徽人大网、《安徽日报》上刊载。
及时办理
-/
def check_718df954bca4_80 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，以及法规草案的说明、审议结果报告等，", "及时", "在省人民代表大会常务委员会公报和安徽人大网、《安徽日报》上刊载"⟩
theorem rule_718df954bca4_80 (e : Evidence) :
    review check_718df954bca4_80 e = .complete ↔ fulfilled check_718df954bca4_80 e :=
  complete_iff check_718df954bca4_80 e
example : tests check_718df954bca4_80 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第二十六条（节选）　在人民调解活动中，纠纷当事人应当如实陈述纠纷事实，
如实提供
-/
def check_d4b4f63cb8ab_26 : Rule := ⟨.truthful, "在人民调解活动中，纠纷当事人", "如实", "陈述纠纷事实"⟩
theorem rule_d4b4f63cb8ab_26 (e : Evidence) :
    review check_d4b4f63cb8ab_26 e = .complete ↔ fulfilled check_d4b4f63cb8ab_26 e :=
  complete_iff check_d4b4f63cb8ab_26 e
example : tests check_d4b4f63cb8ab_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第四十条（节选）　人民调解员在调解民间纠纷活动中，受到威胁、恐吓或者打击报复的，有关机关应当及时依法处理。
及时办理
-/
def check_d4b4f63cb8ab_40 : Rule := ⟨.time, "人民调解员在调解民间纠纷活动中，受到威胁、恐吓或者打击报复的，有关机关", "及时", "依法处理"⟩
theorem rule_d4b4f63cb8ab_40 (e : Evidence) :
    review check_d4b4f63cb8ab_40 e = .complete ↔ fulfilled check_d4b4f63cb8ab_40 e :=
  complete_iff check_d4b4f63cb8ab_40 e
example : tests check_d4b4f63cb8ab_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第二十四条（节选）　县级以上人民政府市场监督管理部门进行监督检查时，被检查者应当如实提供监督检查所必需的账簿、单据、凭证、电子数据、文件及其他资料，
如实提供
-/
def check_5ab207dc2548_24 : Rule := ⟨.truthful, "县级以上人民政府市场监督管理部门进行监督检查时，被检查者", "如实", "提供监督检查所必需的账簿、单据、凭证、电子数据、文件及其他资料"⟩
theorem rule_5ab207dc2548_24 (e : Evidence) :
    review check_5ab207dc2548_24 e = .complete ↔ fulfilled check_5ab207dc2548_24 e :=
  complete_iff check_5ab207dc2548_24 e
example : tests check_5ab207dc2548_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第三十条（节选）　供水、供电、供气、供热等公用事业企业应当向社会公开依法依规确定的收费范围、收费标准、服务标准、服务流程和服务时限等内容，
社会公开
-/
def check_7582db11e014_30 : Rule := ⟨.publicNotice, "供水、供电、供气、供热等公用事业企业", "向社会", "公开依法依规确定的收费范围、收费标准、服务标准、服务流程和服务时限等内容"⟩
theorem rule_7582db11e014_30 (e : Evidence) :
    review check_7582db11e014_30 e = .complete ↔ fulfilled check_7582db11e014_30 e :=
  complete_iff check_7582db11e014_30 e
example : tests check_7582db11e014_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第十条（节选）　县级以上人民政府对在传统村落保护传承利用中作出显著贡献的组织和个人，应当按照国家及省有关规定给予表彰、奖励。
依指定依据办理
-/
def check_83b51928d353_10 : Rule := ⟨.basis, "县级以上人民政府对在传统村落保护传承利用中作出显著贡献的组织和个人，", "按照国家及省有关规定", "给予表彰、奖励"⟩
theorem rule_83b51928d353_10 (e : Evidence) :
    review check_83b51928d353_10 e = .complete ↔ fulfilled check_83b51928d353_10 e :=
  complete_iff check_83b51928d353_10 e
example : tests check_83b51928d353_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第十三条（节选）　县级以上人民政府住房城乡建设主管部门应当会同有关部门组织开展潜在传统村落资源调查和价值评估；
会同办理
-/
def check_83b51928d353_13 : Rule := ⟨.joint, "县级以上人民政府住房城乡建设主管部门", "会同有关部门", "组织开展潜在传统村落资源调查和价值评估"⟩
theorem rule_83b51928d353_13 (e : Evidence) :
    review check_83b51928d353_13 e = .complete ↔ fulfilled check_83b51928d353_13 e :=
  complete_iff check_83b51928d353_13 e
example : tests check_83b51928d353_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第十六条（节选）　已认定列入安徽省传统村落名录并公布的传统村落，因保护不力导致历史、文化、科学、艺术、社会、经济价值受到严重影响的，省人民政府住房城乡建设主管部门应当会同文化和旅游、财政、自然资源、农业农村等部门对其进行警示，
会同办理
-/
def check_83b51928d353_16 : Rule := ⟨.joint, "已认定列入安徽省传统村落名录并公布的传统村落，因保护不力导致历史、文化、科学、艺术、社会、经济价值受到严重影响的，省人民政府住房城乡建设主管部门", "会同文化和旅游、财政、自然资源、农业农村等部门", "对其进行警示"⟩
theorem rule_83b51928d353_16 (e : Evidence) :
    review check_83b51928d353_16 e = .complete ↔ fulfilled check_83b51928d353_16 e :=
  complete_iff check_83b51928d353_16 e
example : tests check_83b51928d353_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第十五条（节选）　省人民政府公安机关应当会同同级机构编制、财政、人力资源社会保障等部门研究制定公安机关辅警用人额度管理办法，
会同办理
-/
def check_ef64308d471f_15 : Rule := ⟨.joint, "省人民政府公安机关", "会同同级机构", "编制、财政、人力资源社会保障等部门研究制定公安机关辅警用人额度管理办法"⟩
theorem rule_ef64308d471f_15 (e : Evidence) :
    review check_ef64308d471f_15 e = .complete ↔ fulfilled check_ef64308d471f_15 e :=
  complete_iff check_ef64308d471f_15 e
example : tests check_ef64308d471f_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第十七条（节选）　对存在安全隐患的非公路标志，应当及时修缮加固或者拆除。
及时办理
-/
def check_1546c9175fe3_17 : Rule := ⟨.time, "对存在安全隐患的非公路标志，", "及时", "修缮加固或者拆除"⟩
theorem rule_1546c9175fe3_17 (e : Evidence) :
    review check_1546c9175fe3_17 e = .complete ↔ fulfilled check_1546c9175fe3_17 e :=
  complete_iff check_1546c9175fe3_17 e
example : tests check_1546c9175fe3_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第六十条（节选）　省、设区的市人民政府民政部门应当会同同级市场监管部门按照国家规定，
会同办理
-/
def check_11ce53b2c413_60 : Rule := ⟨.joint, "省、设区的市人民政府民政部门", "会同同级市场监管部门", "按照国家规定"⟩
theorem rule_11ce53b2c413_60 (e : Evidence) :
    review check_11ce53b2c413_60 e = .complete ↔ fulfilled check_11ce53b2c413_60 e :=
  complete_iff check_11ce53b2c413_60 e
example : tests check_11ce53b2c413_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第六条（节选）　对涉及人身安全、农产品质量安全和环境保护的农业机械产品，应当按照有关法律、行政法规的规定制定强制执行的技术规范。
依指定依据办理
-/
def check_ad99656251ee_6 : Rule := ⟨.basis, "对涉及人身安全、农产品质量安全和环境保护的农业机械产品，", "按照有关法律、行政法规的规定", "制定强制执行的技术规范"⟩
theorem rule_ad99656251ee_6 (e : Evidence) :
    review check_ad99656251ee_6 e = .complete ↔ fulfilled check_ad99656251ee_6 e :=
  complete_iff check_ad99656251ee_6 e
example : tests check_ad99656251ee_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第七条（节选）　农业机械生产者、销售者应当按照有关规定承担零配件供应和培训等售后服务责任。
依指定依据办理
-/
def check_ad99656251ee_7 : Rule := ⟨.basis, "农业机械生产者、销售者", "按照有关规定", "承担零配件供应和培训等售后服务责任"⟩
theorem rule_ad99656251ee_7 (e : Evidence) :
    review check_ad99656251ee_7 e = .complete ↔ fulfilled check_ad99656251ee_7 e :=
  complete_iff check_ad99656251ee_7 e
example : tests check_ad99656251ee_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第九条（节选）　维修质量不合格的，维修者应当免费重新修理；
免费办理
-/
def check_ad99656251ee_9 : Rule := ⟨.free, "维修质量不合格的，维修者", "免费", "重新修理"⟩
theorem rule_ad99656251ee_9 (e : Evidence) :
    review check_ad99656251ee_9 e = .complete ↔ fulfilled check_ad99656251ee_9 e :=
  complete_iff check_ad99656251ee_9 e
example : tests check_ad99656251ee_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第三十五条（节选）　对脱粒机、粉碎机、插秧机等容易造成人身伤害的农业机械的操作人员，农机监理机构应当免费进行安全教育，
免费办理
-/
def check_ad99656251ee_35 : Rule := ⟨.free, "对脱粒机、粉碎机、插秧机等容易造成人身伤害的农业机械的操作人员，农机监理机构", "免费", "进行安全教育"⟩
theorem rule_ad99656251ee_35 (e : Evidence) :
    review check_ad99656251ee_35 e = .complete ↔ fulfilled check_ad99656251ee_35 e :=
  complete_iff check_ad99656251ee_35 e
example : tests check_ad99656251ee_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第三十六条（节选）　农业机械在乡村机耕道路、场院、田间作业、停放时发生事故，农机监理机构在接到事故报告后，应当立即组织处理。
立即办理
-/
def check_ad99656251ee_36 : Rule := ⟨.time, "农业机械在乡村机耕道路、场院、田间作业、停放时发生事故，农机监理机构在接到事故报告后，", "立即", "组织处理"⟩
theorem rule_ad99656251ee_36 (e : Evidence) :
    review check_ad99656251ee_36 e = .complete ↔ fulfilled check_ad99656251ee_36 e :=
  complete_iff check_ad99656251ee_36 e
example : tests check_ad99656251ee_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第十三条（节选）　农业投入品的生产者、销售者和使用者应当及时回收农药、肥料等农业投入品的包装废弃物和农用薄膜，
及时办理
-/
def check_a962fe5dc407_13 : Rule := ⟨.time, "农业投入品的生产者、销售者和使用者", "及时", "回收农药、肥料等农业投入品的包装废弃物和农用薄膜"⟩
theorem rule_a962fe5dc407_13 (e : Evidence) :
    review check_a962fe5dc407_13 e = .complete ↔ fulfilled check_a962fe5dc407_13 e :=
  complete_iff check_a962fe5dc407_13 e
example : tests check_a962fe5dc407_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第十四条（节选）　接到报告的农业农村主管部门和生态环境部门应当立即赶赴现场调查处理，
立即办理
-/
def check_a962fe5dc407_14 : Rule := ⟨.time, "接到报告的农业农村主管部门和生态环境部门", "立即", "赶赴现场调查处理"⟩
theorem rule_a962fe5dc407_14 (e : Evidence) :
    review check_a962fe5dc407_14 e = .complete ↔ fulfilled check_a962fe5dc407_14 e :=
  complete_iff check_a962fe5dc407_14 e
example : tests check_a962fe5dc407_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第三十六条（节选）　运载不可解体物品的超限车辆确需行驶的，应当按照《公路安全保护条例》的有关规定办理许可手续，
依指定依据办理
-/
def check_77511b143c63_36 : Rule := ⟨.basis, "运载不可解体物品的超限车辆确需行驶的，", "按照《公路安全保护条例》的有关规定", "办理许可手续"⟩
theorem rule_77511b143c63_36 (e : Evidence) :
    review check_77511b143c63_36 e = .complete ↔ fulfilled check_77511b143c63_36 e :=
  complete_iff check_77511b143c63_36 e
example : tests check_77511b143c63_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第十六条（节选）　农村能源管理机构应当及时提供技术指导。
及时办理
-/
def check_4d620c48defe_16 : Rule := ⟨.time, "农村能源管理机构", "及时", "提供技术指导"⟩
theorem rule_4d620c48defe_16 (e : Evidence) :
    review check_4d620c48defe_16 e = .complete ↔ fulfilled check_4d620c48defe_16 e :=
  complete_iff check_4d620c48defe_16 e
example : tests check_4d620c48defe_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第二十二条（节选）　马鞍山市和含山县人民政府及其有关部门对在凌家滩遗址保护工作中有突出贡献的机关、组织和个人，应当按照国家和省有关规定给予表彰。
依指定依据办理
-/
def check_a3468dc7078a_22 : Rule := ⟨.basis, "马鞍山市和含山县人民政府及其有关部门对在凌家滩遗址保护工作中有突出贡献的机关、组织和个人，", "按照国家和省有关规定", "给予表彰"⟩
theorem rule_a3468dc7078a_22 (e : Evidence) :
    review check_a3468dc7078a_22 e = .complete ↔ fulfilled check_a3468dc7078a_22 e :=
  complete_iff check_a3468dc7078a_22 e
example : tests check_a3468dc7078a_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第十七条（节选）　人民代表大会常务委员会有关工作机构、乡镇人民代表大会主席团应当及时了解人大代表对所提建议、批评和意见办理答复的意见。
及时办理
-/
def check_ae8044a84025_17 : Rule := ⟨.time, "人民代表大会常务委员会有关工作机构、乡镇人民代表大会主席团", "及时", "了解人大代表对所提建议、批评和意见办理答复的意见"⟩
theorem rule_ae8044a84025_17 (e : Evidence) :
    review check_ae8044a84025_17 e = .complete ↔ fulfilled check_ae8044a84025_17 e :=
  complete_iff check_ae8044a84025_17 e
example : tests check_ae8044a84025_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第十三条（节选）　发生五十人以上或者社会影响较大的集体劳动人事争议，经劳动者申请，地方总工会应当及时指导和协助其与用人单位进行协商。
及时办理
-/
def check_5546a2343297_13 : Rule := ⟨.time, "发生五十人以上或者社会影响较大的集体劳动人事争议，经劳动者申请，地方总工会", "及时", "指导和协助其与用人单位进行协商"⟩
theorem rule_5546a2343297_13 (e : Evidence) :
    review check_5546a2343297_13 e = .complete ↔ fulfilled check_5546a2343297_13 e :=
  complete_iff check_5546a2343297_13 e
example : tests check_5546a2343297_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第二十四条（节选）　应当定期检验特种劳动防护用品的防护性能，
周期办理
-/
def check_4c8391f57392_24 : Rule := ⟨.period, "", "定期", "检验特种劳动防护用品的防护性能"⟩
theorem rule_4c8391f57392_24 (e : Evidence) :
    review check_4c8391f57392_24 e = .complete ↔ fulfilled check_4c8391f57392_24 e :=
  complete_iff check_4c8391f57392_24 e
example : tests check_4c8391f57392_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第三十九条（节选）　用人单位的职工代表大会或职工大会，应当定期讨论劳动保护工作，
周期办理
-/
def check_4c8391f57392_39 : Rule := ⟨.period, "用人单位的职工代表大会或职工大会，", "定期", "讨论劳动保护工作"⟩
theorem rule_4c8391f57392_39 (e : Evidence) :
    review check_4c8391f57392_39 e = .complete ↔ fulfilled check_4c8391f57392_39 e :=
  complete_iff check_4c8391f57392_39 e
example : tests check_4c8391f57392_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第十二条（节选）　项目竣工后，受赠人应当及时将工程建设、建设资金的使用和工程质量验收情况告知捐赠人，
及时办理
-/
def check_0cd88a91fe5b_12 : Rule := ⟨.time, "项目竣工后，受赠人", "及时", "将工程建设、建设资金的使用和工程质量验收情况告知捐赠人"⟩
theorem rule_0cd88a91fe5b_12 (e : Evidence) :
    review check_0cd88a91fe5b_12 e = .complete ↔ fulfilled check_0cd88a91fe5b_12 e :=
  complete_iff check_0cd88a91fe5b_12 e
example : tests check_0cd88a91fe5b_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第二十二条（节选）　监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和证明人应当如实提供有关资料或者情况。
如实提供
-/
def check_9dac0ab1fb2e_22 : Rule := ⟨.truthful, "监督检查部门在监督检查不正当竞争行为时，被检查的经营者、利害关系人和证明人", "如实", "提供有关资料或者情况"⟩
theorem rule_9dac0ab1fb2e_22 (e : Evidence) :
    review check_9dac0ab1fb2e_22 e = .complete ↔ fulfilled check_9dac0ab1fb2e_22 e :=
  complete_iff check_9dac0ab1fb2e_22 e
example : tests check_9dac0ab1fb2e_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第十二条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告。
及时办理
-/
def check_f14b4dd1680f_12 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_f14b4dd1680f_12 (e : Evidence) :
    review check_f14b4dd1680f_12 e = .complete ↔ fulfilled check_f14b4dd1680f_12 e :=
  complete_iff check_f14b4dd1680f_12 e
example : tests check_f14b4dd1680f_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第十四条（节选）　年度监督工作计划的调整情况和临时确定的监督议题，应当及时告知常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院。
及时办理
-/
def check_4c700194e7f5_14 : Rule := ⟨.time, "年度监督工作计划的调整情况和临时确定的监督议题，", "及时", "告知常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院"⟩
theorem rule_4c700194e7f5_14 (e : Evidence) :
    review check_4c700194e7f5_14 e = .complete ↔ fulfilled check_4c700194e7f5_14 e :=
  complete_iff check_4c700194e7f5_14 e
example : tests check_4c700194e7f5_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第十条（节选）　选举委员会应当及时公布选举信息。
及时办理
-/
def check_8238333422ae_10 : Rule := ⟨.time, "选举委员会", "及时", "公布选举信息"⟩
theorem rule_8238333422ae_10 (e : Evidence) :
    review check_8238333422ae_10 e = .complete ↔ fulfilled check_8238333422ae_10 e :=
  complete_iff check_8238333422ae_10 e
example : tests check_8238333422ae_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第五十八条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_8238333422ae_58 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_8238333422ae_58 (e : Evidence) :
    review check_8238333422ae_58 e = .complete ↔ fulfilled check_8238333422ae_58 e :=
  complete_iff check_8238333422ae_58 e
example : tests check_8238333422ae_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第十七条（节选）　地方金融组织应当及时向所在地地方金融监督管理部门报告影响或者可能影响经营管理、财务状况、风险控制或者资产安全等重大事项及其处置情况。
及时办理
-/
def check_1397b993d278_17 : Rule := ⟨.time, "地方金融组织", "及时", "向所在地地方金融监督管理部门报告影响或者可能影响经营管理、财务状况、风险控制或者资产安全等重大事项及其处置情况"⟩
theorem rule_1397b993d278_17 (e : Evidence) :
    review check_1397b993d278_17 e = .complete ↔ fulfilled check_1397b993d278_17 e :=
  complete_iff check_1397b993d278_17 e
example : tests check_1397b993d278_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第三十八条（节选）　发现涉嫌非法金融活动的信息，应当立即停止传输该信息，
立即办理
-/
def check_1397b993d278_38 : Rule := ⟨.time, "发现涉嫌非法金融活动的信息，", "立即", "停止传输该信息"⟩
theorem rule_1397b993d278_38 (e : Evidence) :
    review check_1397b993d278_38 e = .complete ↔ fulfilled check_1397b993d278_38 e :=
  complete_iff check_1397b993d278_38 e
example : tests check_1397b993d278_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第六条（节选）　设区的市、县（市）人民政府交通运输行政主管部门应当会同住房城乡建设、规划、公安、国土资源等部门根据城市总体规划编制城市公共交通规划，
会同办理
-/
def check_6a7ae0dcc4db_6 : Rule := ⟨.joint, "设区的市、县（市）人民政府交通运输行政主管部门", "会同住房城乡建设、规划、公安、国土资源等部门", "根据城市总体规划编制城市公共交通规划"⟩
theorem rule_6a7ae0dcc4db_6 (e : Evidence) :
    review check_6a7ae0dcc4db_6 e = .complete ↔ fulfilled check_6a7ae0dcc4db_6 e :=
  complete_iff check_6a7ae0dcc4db_6 e
example : tests check_6a7ae0dcc4db_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第三十三条（节选）　设区的市、县级人民政府交通运输行政主管部门应当会同有关部门制定城市公共汽车客运突发事件应急预案，
会同办理
-/
def check_6a7ae0dcc4db_33 : Rule := ⟨.joint, "设区的市、县级人民政府交通运输行政主管部门", "会同有关部门", "制定城市公共汽车客运突发事件应急预案"⟩
theorem rule_6a7ae0dcc4db_33 (e : Evidence) :
    review check_6a7ae0dcc4db_33 e = .complete ↔ fulfilled check_6a7ae0dcc4db_33 e :=
  complete_iff check_6a7ae0dcc4db_33 e
example : tests check_6a7ae0dcc4db_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第五条（节选）　居民委员会每届任期五年，届满应当及时举行换届选举。
及时办理
-/
def check_3dc27f4d1066_5 : Rule := ⟨.time, "居民委员会每届任期五年，届满", "及时", "举行换届选举"⟩
theorem rule_3dc27f4d1066_5 (e : Evidence) :
    review check_3dc27f4d1066_5 e = .complete ↔ fulfilled check_3dc27f4d1066_5 e :=
  complete_iff check_3dc27f4d1066_5 e
example : tests check_3dc27f4d1066_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第二十三条（节选）　居民选举委员会应当当场宣布选举结果并张榜公布。
当场办理
-/
def check_3dc27f4d1066_23 : Rule := ⟨.time, "居民选举委员会", "当场", "宣布选举结果并张榜公布"⟩
theorem rule_3dc27f4d1066_23 (e : Evidence) :
    review check_3dc27f4d1066_23 e = .complete ↔ fulfilled check_3dc27f4d1066_23 e :=
  complete_iff check_3dc27f4d1066_23 e
example : tests check_3dc27f4d1066_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第二十五条（节选）　因国家建设需要，将已设定抵押权的房地产列入拆迁范围的，抵押人应当及时书面通知抵押权人；
及时办理
-/
def check_3134aba95732_25 : Rule := ⟨.time, "因国家建设需要，将已设定抵押权的房地产列入拆迁范围的，抵押人", "及时", "书面通知抵押权人"⟩
theorem rule_3134aba95732_25 (e : Evidence) :
    review check_3134aba95732_25 e = .complete ↔ fulfilled check_3134aba95732_25 e :=
  complete_iff check_3134aba95732_25 e
example : tests check_3134aba95732_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第九条（节选）　市、县人民政府城镇供水行政主管部门应当会同有关部门编制城镇供水专项规划，
会同办理
-/
def check_d8df6690cc69_9 : Rule := ⟨.joint, "市、县人民政府城镇供水行政主管部门", "会同有关部门", "编制城镇供水专项规划"⟩
theorem rule_d8df6690cc69_9 (e : Evidence) :
    review check_d8df6690cc69_9 e = .complete ↔ fulfilled check_d8df6690cc69_9 e :=
  complete_iff check_d8df6690cc69_9 e
example : tests check_d8df6690cc69_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第二十九条（节选）　供水单位发现原水水质不符合国家有关标准的，应当及时采取应急措施，
及时办理
-/
def check_d8df6690cc69_29 : Rule := ⟨.time, "供水单位发现原水水质不符合国家有关标准的，", "及时", "采取应急措施"⟩
theorem rule_d8df6690cc69_29 (e : Evidence) :
    review check_d8df6690cc69_29 e = .complete ↔ fulfilled check_d8df6690cc69_29 e :=
  complete_iff check_d8df6690cc69_29 e
example : tests check_d8df6690cc69_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第十五条（节选）　发生燃气供应严重短缺、供应中断等突发事件，县级以上人民政府应当及时采取动用储备、紧急调度等应急措施，
及时办理
-/
def check_5a97323663a8_15 : Rule := ⟨.time, "发生燃气供应严重短缺、供应中断等突发事件，县级以上人民政府", "及时", "采取动用储备、紧急调度等应急措施"⟩
theorem rule_5a97323663a8_15 (e : Evidence) :
    review check_5a97323663a8_15 e = .complete ↔ fulfilled check_5a97323663a8_15 e :=
  complete_iff check_5a97323663a8_15 e
example : tests check_5a97323663a8_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第二十九条（节选）　省人民政府价格管理部门应当每年对省内天然气管输价格组织开展成本监审，
逐年办理
-/
def check_5a97323663a8_29 : Rule := ⟨.period, "省人民政府价格管理部门", "每年", "对省内天然气管输价格组织开展成本监审"⟩
theorem rule_5a97323663a8_29 (e : Evidence) :
    review check_5a97323663a8_29 e = .complete ↔ fulfilled check_5a97323663a8_29 e :=
  complete_iff check_5a97323663a8_29 e
example : tests check_5a97323663a8_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第四十八条（节选）　燃气安全事故发生后，燃气经营企业应当立即启动本单位燃气安全事故应急预案，
立即办理
-/
def check_5a97323663a8_48 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营企业", "立即", "启动本单位燃气安全事故应急预案"⟩
theorem rule_5a97323663a8_48 (e : Evidence) :
    review check_5a97323663a8_48 e = .complete ↔ fulfilled check_5a97323663a8_48 e :=
  complete_iff check_5a97323663a8_48 e
example : tests check_5a97323663a8_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第三十五条（节选）　当事人明确拒绝调解或者调解不成的，应当及时登记立案，
及时办理
-/
def check_45e59abc919f_35 : Rule := ⟨.time, "当事人明确拒绝调解或者调解不成的，", "及时", "登记立案"⟩
theorem rule_45e59abc919f_35 (e : Evidence) :
    review check_45e59abc919f_35 e = .complete ↔ fulfilled check_45e59abc919f_35 e :=
  complete_iff check_45e59abc919f_35 e
example : tests check_45e59abc919f_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第九条（节选）　公共数据应当按照国家和省公共数据归集规定向江淮大数据中心平台归集，
依指定依据办理
-/
def check_c9e07fee6bf6_9 : Rule := ⟨.basis, "公共数据", "按照国家和省公共数据归集规定", "向江淮大数据中心平台归集"⟩
theorem rule_c9e07fee6bf6_9 (e : Evidence) :
    review check_c9e07fee6bf6_9 e = .complete ↔ fulfilled check_c9e07fee6bf6_9 e :=
  complete_iff check_c9e07fee6bf6_9 e
example : tests check_c9e07fee6bf6_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第三十八条（节选）　学校发现教职工患有精神性疾病、传染性疾病或者其他可能影响学生身心健康的疾病，应当及时采取调整工作岗位等必要措施。
及时办理
-/
def check_1e50f183f091_38 : Rule := ⟨.time, "学校发现教职工患有精神性疾病、传染性疾病或者其他可能影响学生身心健康的疾病，", "及时", "采取调整工作岗位等必要措施"⟩
theorem rule_1e50f183f091_38 (e : Evidence) :
    review check_1e50f183f091_38 e = .complete ↔ fulfilled check_1e50f183f091_38 e :=
  complete_iff check_1e50f183f091_38 e
example : tests check_1e50f183f091_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第四十一条（节选）　接到报告的部门应当及时依法处理。
及时办理
-/
def check_1e50f183f091_41 : Rule := ⟨.time, "接到报告的部门", "及时", "依法处理"⟩
theorem rule_1e50f183f091_41 (e : Evidence) :
    review check_1e50f183f091_41 e = .complete ↔ fulfilled check_1e50f183f091_41 e :=
  complete_iff check_1e50f183f091_41 e
example : tests check_1e50f183f091_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第四十三条（节选）　设区的市、县级人民政府教育行政部门应当会同司法行政部门推进学校安全事故纠纷调解组织建设。
会同办理
-/
def check_1e50f183f091_43 : Rule := ⟨.joint, "设区的市、县级人民政府教育行政部门", "会同司法行政部门", "推进学校安全事故纠纷调解组织建设"⟩
theorem rule_1e50f183f091_43 (e : Evidence) :
    review check_1e50f183f091_43 e = .complete ↔ fulfilled check_1e50f183f091_43 e :=
  complete_iff check_1e50f183f091_43 e
example : tests check_1e50f183f091_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第五十三条（节选）　负有安全生产监督管理职责的部门、乡镇人民政府、街道办事处，以及开发区、工业园区、港区、风景区等接到事故报告后，应当立即按照有关规定上报事故情况。
立即办理
-/
def check_685a58746ce8_53 : Rule := ⟨.time, "负有安全生产监督管理职责的部门、乡镇人民政府、街道办事处，以及开发区、工业园区、港区、风景区等接到事故报告后，", "立即", "按照有关规定上报事故情况"⟩
theorem rule_685a58746ce8_53 (e : Evidence) :
    review check_685a58746ce8_53 e = .complete ↔ fulfilled check_685a58746ce8_53 e :=
  complete_iff check_685a58746ce8_53 e
example : tests check_685a58746ce8_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第五十五条（节选）　事故发生单位应当及时全面落实整改措施，
及时办理
-/
def check_685a58746ce8_55 : Rule := ⟨.time, "事故发生单位", "及时", "全面落实整改措施"⟩
theorem rule_685a58746ce8_55 (e : Evidence) :
    review check_685a58746ce8_55 e = .complete ↔ fulfilled check_685a58746ce8_55 e :=
  complete_iff check_685a58746ce8_55 e
example : tests check_685a58746ce8_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第五十六条（节选）　县级以上人民政府应急管理部门应当定期统计分析本行政区域内发生生产安全事故的情况；
周期办理
-/
def check_685a58746ce8_56 : Rule := ⟨.period, "县级以上人民政府应急管理部门", "定期", "统计分析本行政区域内发生生产安全事故的情况"⟩
theorem rule_685a58746ce8_56 (e : Evidence) :
    review check_685a58746ce8_56 e = .complete ↔ fulfilled check_685a58746ce8_56 e :=
  complete_iff check_685a58746ce8_56 e
example : tests check_685a58746ce8_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第十条（节选）　宗教团体的成立、变更和注销，应当依照国家社会团体管理的有关规定办理登记。
依指定依据办理
-/
def check_761811f510b9_10 : Rule := ⟨.basis, "宗教团体的成立、变更和注销，", "依照国家社会团体管理的有关规定", "办理登记"⟩
theorem rule_761811f510b9_10 (e : Evidence) :
    review check_761811f510b9_10 e = .complete ↔ fulfilled check_761811f510b9_10 e :=
  complete_iff check_761811f510b9_10 e
example : tests check_761811f510b9_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第四十九条（节选）　本省宗教团体、宗教界人士应邀出访或者邀请境外宗教组织、宗教界人士来访，应当按照有关规定办理手续。
依指定依据办理
-/
def check_761811f510b9_49 : Rule := ⟨.basis, "本省宗教团体、宗教界人士应邀出访或者邀请境外宗教组织、宗教界人士来访，", "按照有关规定", "办理手续"⟩
theorem rule_761811f510b9_49 (e : Evidence) :
    review check_761811f510b9_49 e = .complete ↔ fulfilled check_761811f510b9_49 e :=
  complete_iff check_761811f510b9_49 e
example : tests check_761811f510b9_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第十四条（节选）　县级以上人民政府应当定期组织对学校校舍安全进行检查，
周期办理
-/
def check_32660792da83_14 : Rule := ⟨.period, "县级以上人民政府", "定期", "组织对学校校舍安全进行检查"⟩
theorem rule_32660792da83_14 (e : Evidence) :
    review check_32660792da83_14 e = .complete ↔ fulfilled check_32660792da83_14 e :=
  complete_iff check_32660792da83_14 e
example : tests check_32660792da83_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第二十八条（节选）　教师在工作岗位上遇到涉及学生人身安全的紧急情况，应当及时采取措施，
及时办理
-/
def check_32660792da83_28 : Rule := ⟨.time, "教师在工作岗位上遇到涉及学生人身安全的紧急情况，", "及时", "采取措施"⟩
theorem rule_32660792da83_28 (e : Evidence) :
    review check_32660792da83_28 e = .complete ↔ fulfilled check_32660792da83_28 e :=
  complete_iff check_32660792da83_28 e
example : tests check_32660792da83_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第三十一条（节选）　博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆以及影剧院、体育场馆、动物园、公园等场所，应当按照有关规定对义务教育阶段学生免费或者优惠开放，
依指定依据办理
-/
def check_32660792da83_31 : Rule := ⟨.basis, "博物馆、纪念馆、科技馆、展览馆、美术馆、文化馆以及影剧院、体育场馆、动物园、公园等场所，", "按照有关规定", "对义务教育阶段学生免费或者优惠开放"⟩
theorem rule_32660792da83_31 (e : Evidence) :
    review check_32660792da83_31 e = .complete ↔ fulfilled check_32660792da83_31 e :=
  complete_iff check_32660792da83_31 e
example : tests check_32660792da83_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第四十二条（节选）　督导检查结果应当定期向社会公布，
周期办理
-/
def check_32660792da83_42 : Rule := ⟨.period, "督导检查结果", "定期", "向社会公布"⟩
theorem rule_32660792da83_42 (e : Evidence) :
    review check_32660792da83_42 e = .complete ↔ fulfilled check_32660792da83_42 e :=
  complete_iff check_32660792da83_42 e
example : tests check_32660792da83_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国产品质量法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761cf0d35d402e
原文节选
第五条（节选）　组织监督抽查的市场监督管理部门应当按照法律、行政法规有关规定公开监督抽查结果。
依指定依据办理
-/
def check_2ddd2eea2da8_5 : Rule := ⟨.basis, "组织监督抽查的市场监督管理部门", "按照法律、行政法规有关规定", "公开监督抽查结果"⟩
theorem rule_2ddd2eea2da8_5 (e : Evidence) :
    review check_2ddd2eea2da8_5 e = .complete ↔ fulfilled check_2ddd2eea2da8_5 e :=
  complete_iff check_2ddd2eea2da8_5 e
example : tests check_2ddd2eea2da8_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国产品质量法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761cf0d35d402e
原文节选
第九条（节选）　市场监督管理部门依法采取查封或者扣押措施后，应当及时查清事实，
及时办理
-/
def check_2ddd2eea2da8_9 : Rule := ⟨.time, "市场监督管理部门依法采取查封或者扣押措施后，", "及时", "查清事实"⟩
theorem rule_2ddd2eea2da8_9 (e : Evidence) :
    review check_2ddd2eea2da8_9 e = .complete ↔ fulfilled check_2ddd2eea2da8_9 e :=
  complete_iff check_2ddd2eea2da8_9 e
example : tests check_2ddd2eea2da8_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第三十九条（节选）　人民防空主管部门应当定期对群众防空组织的训练情况等进行督促检查。
周期办理
-/
def check_13a30ea78c84_39 : Rule := ⟨.period, "人民防空主管部门", "定期", "对群众防空组织的训练情况等进行督促检查"⟩
theorem rule_13a30ea78c84_39 (e : Evidence) :
    review check_13a30ea78c84_39 e = .complete ↔ fulfilled check_13a30ea78c84_39 e :=
  complete_iff check_13a30ea78c84_39 e
example : tests check_13a30ea78c84_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第二十七条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_18ed021294cb_27 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_18ed021294cb_27 (e : Evidence) :
    review check_18ed021294cb_27 e = .complete ↔ fulfilled check_18ed021294cb_27 e :=
  complete_iff check_18ed021294cb_27 e
example : tests check_18ed021294cb_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第三十二条（节选）　县级以上的地方各级人民代表大会常务委员会，各级人民政府和人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
及时办理
-/
def check_18ed021294cb_32 : Rule := ⟨.time, "县级以上的地方各级人民代表大会常务委员会，各级人民政府和人民法院、人民检察院，", "及时", "向本级人民代表大会代表通报工作情况"⟩
theorem rule_18ed021294cb_32 (e : Evidence) :
    review check_18ed021294cb_32 e = .complete ↔ fulfilled check_18ed021294cb_32 e :=
  complete_iff check_18ed021294cb_32 e
example : tests check_18ed021294cb_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第二十二条（节选）　公共图书馆应当按照国家有关规定向社会公众免费开放。
依指定依据办理
-/
def check_497408186716_22 : Rule := ⟨.basis, "公共图书馆", "按照国家有关规定", "向社会公众免费开放"⟩
theorem rule_497408186716_22 (e : Evidence) :
    review check_497408186716_22 e = .complete ↔ fulfilled check_497408186716_22 e :=
  complete_iff check_497408186716_22 e
example : tests check_497408186716_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第二十四条（节选）　公共图书馆应当定期开展读者需求调查，
周期办理
-/
def check_497408186716_24 : Rule := ⟨.period, "公共图书馆", "定期", "开展读者需求调查"⟩
theorem rule_497408186716_24 (e : Evidence) :
    review check_497408186716_24 e = .complete ↔ fulfilled check_497408186716_24 e :=
  complete_iff check_497408186716_24 e
example : tests check_497408186716_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第七条（节选）　对在农业技术推广工作中取得显著成绩，获得较大经济效益、社会效益和生态效益的单位和个人，应当按照有关规定给予奖励，
依指定依据办理
-/
def check_071f394fdd6b_7 : Rule := ⟨.basis, "对在农业技术推广工作中取得显著成绩，获得较大经济效益、社会效益和生态效益的单位和个人，", "按照有关规定", "给予奖励"⟩
theorem rule_071f394fdd6b_7 (e : Evidence) :
    review check_071f394fdd6b_7 e = .complete ↔ fulfilled check_071f394fdd6b_7 e :=
  complete_iff check_071f394fdd6b_7 e
example : tests check_071f394fdd6b_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第三十八条（节选）　自然资源部门应当按照国家有关规定给予农民专业合作社生产性配套辅助设施用地支持。
依指定依据办理
-/
def check_df2309c455d7_38 : Rule := ⟨.basis, "自然资源部门", "按照国家有关规定", "给予农民专业合作社生产性配套辅助设施用地支持"⟩
theorem rule_df2309c455d7_38 (e : Evidence) :
    review check_df2309c455d7_38 e = .complete ↔ fulfilled check_df2309c455d7_38 e :=
  complete_iff check_df2309c455d7_38 e
example : tests check_df2309c455d7_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第十八条（节选）　任何单位和个人对因病死亡或者死因不明的动物和病害动物产品，应当按照国家有关规定做好无害化处理，
依指定依据办理
-/
def check_5c36008aaeb7_18 : Rule := ⟨.basis, "任何单位和个人对因病死亡或者死因不明的动物和病害动物产品，", "按照国家有关规定", "做好无害化处理"⟩
theorem rule_5c36008aaeb7_18 (e : Evidence) :
    review check_5c36008aaeb7_18 e = .complete ↔ fulfilled check_5c36008aaeb7_18 e :=
  complete_iff check_5c36008aaeb7_18 e
example : tests check_5c36008aaeb7_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第十四条（节选）　居民会议讨论决定的重要问题，必须及时告知全体居民。
及时办理
-/
def check_207c37535c43_14 : Rule := ⟨.time, "居民会议讨论决定的重要问题，", "及时", "告知全体居民"⟩
theorem rule_207c37535c43_14 (e : Evidence) :
    review check_207c37535c43_14 e = .complete ↔ fulfilled check_207c37535c43_14 e :=
  complete_iff check_207c37535c43_14 e
example : tests check_207c37535c43_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第二十条（节选）　慈善组织应当按照国家规定向其登记的民政部门报送年度工作报告和财务会计报告。
依指定依据办理
-/
def check_60c3ae8f77e9_20 : Rule := ⟨.basis, "慈善组织", "按照国家规定", "向其登记的民政部门报送年度工作报告和财务会计报告"⟩
theorem rule_60c3ae8f77e9_20 (e : Evidence) :
    review check_60c3ae8f77e9_20 e = .complete ↔ fulfilled check_60c3ae8f77e9_20 e :=
  complete_iff check_60c3ae8f77e9_20 e
example : tests check_60c3ae8f77e9_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第七条（节选）　省人民政府林业、自然资源部门应当会同有关部门根据全省湿地资源状况、自然变化情况和国家下达的湿地面积总量管控目标要求，
会同办理
-/
def check_cfc8f1578083_7 : Rule := ⟨.joint, "省人民政府林业、自然资源部门", "会同有关部门", "根据全省湿地资源状况、自然变化情况和国家下达的湿地面积总量管控目标要求"⟩
theorem rule_cfc8f1578083_7 (e : Evidence) :
    review check_cfc8f1578083_7 e = .complete ↔ fulfilled check_cfc8f1578083_7 e :=
  complete_iff check_cfc8f1578083_7 e
example : tests check_cfc8f1578083_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第二十四条（节选）　有关行政执法机关和司法机关依法没收的烟草专卖品，应当按照国家规定公开销毁、拍卖或者由烟草企业收购。
依指定依据办理
-/
def check_88171c16cdfe_24 : Rule := ⟨.basis, "有关行政执法机关和司法机关依法没收的烟草专卖品，", "按照国家规定", "公开销毁、拍卖或者由烟草企业收购"⟩
theorem rule_88171c16cdfe_24 (e : Evidence) :
    review check_88171c16cdfe_24 e = .complete ↔ fulfilled check_88171c16cdfe_24 e :=
  complete_iff check_88171c16cdfe_24 e
example : tests check_88171c16cdfe_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第十条（节选）　国家机关、事业单位应当每年至少组织一次献血活动。
逐年办理
-/
def check_b50419df9aef_10 : Rule := ⟨.period, "国家机关、事业单位", "每年", "至少组织一次献血活动"⟩
theorem rule_b50419df9aef_10 (e : Evidence) :
    review check_b50419df9aef_10 e = .complete ↔ fulfilled check_b50419df9aef_10 e :=
  complete_iff check_b50419df9aef_10 e
example : tests check_b50419df9aef_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第四十一条（节选）　供电企业应当及时升级、更换用电计量装置，
及时办理
-/
def check_b06286f3bb1d_41 : Rule := ⟨.time, "供电企业", "及时", "升级、更换用电计量装置"⟩
theorem rule_b06286f3bb1d_41 (e : Evidence) :
    review check_b06286f3bb1d_41 e = .complete ↔ fulfilled check_b06286f3bb1d_41 e :=
  complete_iff check_b06286f3bb1d_41 e
example : tests check_b06286f3bb1d_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第三十七条（节选）　矿山企业发生事故必须立即组织抢救，
立即办理
-/
def check_f641ea2e23fc_37 : Rule := ⟨.time, "矿山企业发生事故", "立即", "组织抢救"⟩
theorem rule_f641ea2e23fc_37 (e : Evidence) :
    review check_f641ea2e23fc_37 e = .complete ↔ fulfilled check_f641ea2e23fc_37 e :=
  complete_iff check_f641ea2e23fc_37 e
example : tests check_f641ea2e23fc_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第二十条（节选）　国家机关、企业事业单位和其他组织等统计调查对象应当按照国家有关规定设置原始记录、统计台账，
依指定依据办理
-/
def check_dcaaf31cb32e_20 : Rule := ⟨.basis, "国家机关、企业事业单位和其他组织等统计调查对象", "按照国家有关规定", "设置原始记录、统计台账"⟩
theorem rule_dcaaf31cb32e_20 (e : Evidence) :
    review check_dcaaf31cb32e_20 e = .complete ↔ fulfilled check_dcaaf31cb32e_20 e :=
  complete_iff check_dcaaf31cb32e_20 e
example : tests check_dcaaf31cb32e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第四十六条（节选）　发生重特大交通事故，当地人民政府应当立即实施应急预案，
立即办理
-/
def check_aef7a980b8d3_46 : Rule := ⟨.time, "发生重特大交通事故，当地人民政府", "立即", "实施应急预案"⟩
theorem rule_aef7a980b8d3_46 (e : Evidence) :
    review check_aef7a980b8d3_46 e = .complete ↔ fulfilled check_aef7a980b8d3_46 e :=
  complete_iff check_aef7a980b8d3_46 e
example : tests check_aef7a980b8d3_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第八条（节选）　县级以上人民政府野生动物保护主管部门和其他有关部门、机关对举报或者控告，应当及时依法处理。
及时办理
-/
def check_ef072dd92fd9_8 : Rule := ⟨.time, "县级以上人民政府野生动物保护主管部门和其他有关部门、机关对举报或者控告，", "及时", "依法处理"⟩
theorem rule_ef072dd92fd9_8 (e : Evidence) :
    review check_ef072dd92fd9_8 e = .complete ↔ fulfilled check_ef072dd92fd9_8 e :=
  complete_iff check_ef072dd92fd9_8 e
example : tests check_ef072dd92fd9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第十八条（节选）　防洪工程建设，应当按照国家有关规定进行设计、施工、监理，
依指定依据办理
-/
def check_e15fc4cfeab0_18 : Rule := ⟨.basis, "防洪工程建设，", "按照国家有关规定", "进行设计、施工、监理"⟩
theorem rule_e15fc4cfeab0_18 (e : Evidence) :
    review check_e15fc4cfeab0_18 e = .complete ↔ fulfilled check_e15fc4cfeab0_18 e :=
  complete_iff check_e15fc4cfeab0_18 e
example : tests check_e15fc4cfeab0_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第二十九条（节选）　国家机关、地方国有和国有资产占控股地位的企业和金融机构、有国有资产的事业单位和社会团体等单位应当按照国家有关规定建立健全内部审计制度，
依指定依据办理
-/
def check_21f3867fc71d_29 : Rule := ⟨.basis, "国家机关、地方国有和国有资产占控股地位的企业和金融机构、有国有资产的事业单位和社会团体等单位", "按照国家有关规定", "建立健全内部审计制度"⟩
theorem rule_21f3867fc71d_29 (e : Evidence) :
    review check_21f3867fc71d_29 e = .complete ↔ fulfilled check_21f3867fc71d_29 e :=
  complete_iff check_21f3867fc71d_29 e
example : tests check_21f3867fc71d_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第四十一条（节选）　公共图书馆、博物馆、文化馆（站）、纪念馆、美术馆、科技馆、青少年宫、儿童之家、青年之家、妇女之家、妇女儿童活动中心、职工之家、工人文化宫、体育场馆等场所，应当定期开展公益性家庭教育指导活动。
周期办理
-/
def check_129b2d25c469_41 : Rule := ⟨.period, "公共图书馆、博物馆、文化馆（站）、纪念馆、美术馆、科技馆、青少年宫、儿童之家、青年之家、妇女之家、妇女儿童活动中心、职工之家、工人文化宫、体育场馆等场所，", "定期", "开展公益性家庭教育指导活动"⟩
theorem rule_129b2d25c469_41 (e : Evidence) :
    review check_129b2d25c469_41 e = .complete ↔ fulfilled check_129b2d25c469_41 e :=
  complete_iff check_129b2d25c469_41 e
example : tests check_129b2d25c469_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第七条（节选）　设立广播电台、电视台，应当按照国家有关规定办理许可证。
依指定依据办理
-/
def check_a6fb4b4326b4_7 : Rule := ⟨.basis, "设立广播电台、电视台，", "按照国家有关规定", "办理许可证"⟩
theorem rule_a6fb4b4326b4_7 (e : Evidence) :
    review check_a6fb4b4326b4_7 e = .complete ↔ fulfilled check_a6fb4b4326b4_7 e :=
  complete_iff check_a6fb4b4326b4_7 e
example : tests check_a6fb4b4326b4_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第三十六条（节选）　引江济淮工程建设运营单位应当按照有关规定落实水环境保护措施。
依指定依据办理
-/
def check_69948308459d_36 : Rule := ⟨.basis, "引江济淮工程建设运营单位", "按照有关规定", "落实水环境保护措施"⟩
theorem rule_69948308459d_36 (e : Evidence) :
    review check_69948308459d_36 e = .complete ↔ fulfilled check_69948308459d_36 e :=
  complete_iff check_69948308459d_36 e
example : tests check_69948308459d_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第二十三条（节选）　志愿服务组织安排志愿者参与志愿服务活动，应当及时将志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等相关信息录入国务院民政部门指定的志愿服务信息系统。
及时办理
-/
def check_66b8747fe55b_23 : Rule := ⟨.time, "志愿服务组织安排志愿者参与志愿服务活动，", "及时", "将志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等相关信息录入国务院民政部门指定的志愿服务信息系统"⟩
theorem rule_66b8747fe55b_23 (e : Evidence) :
    review check_66b8747fe55b_23 e = .complete ↔ fulfilled check_66b8747fe55b_23 e :=
  complete_iff check_66b8747fe55b_23 e
example : tests check_66b8747fe55b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第三十条（节选）　对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，县级以上人民政府或者有关部门应当按照法律、法规和国家、省有关规定予以表彰、奖励。
依指定依据办理
-/
def check_66b8747fe55b_30 : Rule := ⟨.basis, "对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，县级以上人民政府或者有关部门", "按照法律、法规和国家、省有关规定", "予以表彰、奖励"⟩
theorem rule_66b8747fe55b_30 (e : Evidence) :
    review check_66b8747fe55b_30 e = .complete ↔ fulfilled check_66b8747fe55b_30 e :=
  complete_iff check_66b8747fe55b_30 e
example : tests check_66b8747fe55b_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第二十四条（节选）　旱情解除后，应当立即停止截水行为、拆除截水设施，
立即办理
-/
def check_38276d6bed22_24 : Rule := ⟨.time, "旱情解除后，", "立即", "停止截水行为、拆除截水设施"⟩
theorem rule_38276d6bed22_24 (e : Evidence) :
    review check_38276d6bed22_24 e = .complete ↔ fulfilled check_38276d6bed22_24 e :=
  complete_iff check_38276d6bed22_24 e
example : tests check_38276d6bed22_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第八条（节选）　省和设区的市人民政府人力资源社会保障部门应当会同有关部门编制本级社会保障卡居民服务一卡通服务目录，
会同办理
-/
def check_8762c8b02065_8 : Rule := ⟨.joint, "省和设区的市人民政府人力资源社会保障部门", "会同有关部门", "编制本级社会保障卡居民服务一卡通服务目录"⟩
theorem rule_8762c8b02065_8 (e : Evidence) :
    review check_8762c8b02065_8 e = .complete ↔ fulfilled check_8762c8b02065_8 e :=
  complete_iff check_8762c8b02065_8 e
example : tests check_8762c8b02065_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文节选
第十六条（节选）　教育督导机构应当每年对本级人民政府有关部门和下级人民政府履行教育职责情况组织一次综合督导，
逐年办理
-/
def check_96c7bb66ac1e_16 : Rule := ⟨.period, "教育督导机构", "每年", "对本级人民政府有关部门和下级人民政府履行教育职责情况组织一次综合督导"⟩
theorem rule_96c7bb66ac1e_16 (e : Evidence) :
    review check_96c7bb66ac1e_16 e = .complete ↔ fulfilled check_96c7bb66ac1e_16 e :=
  complete_iff check_96c7bb66ac1e_16 e
example : tests check_96c7bb66ac1e_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第四十四条（节选）　景区和当地人民政府应当及时采取措施疏导、分流旅游者。
及时办理
-/
def check_950f5ebbbdd9_44 : Rule := ⟨.time, "景区和当地人民政府", "及时", "采取措施疏导、分流旅游者"⟩
theorem rule_950f5ebbbdd9_44 (e : Evidence) :
    review check_950f5ebbbdd9_44 e = .complete ↔ fulfilled check_950f5ebbbdd9_44 e :=
  complete_iff check_950f5ebbbdd9_44 e
example : tests check_950f5ebbbdd9_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第五十二条（节选）　发生自然灾害、事故灾难、公共卫生事件、社会安全事件或者其他可能危及旅游者人身、财产安全的突发事件后，事发地人民政府及其有关部门和机构应当立即采取措施开展救援，
立即办理
-/
def check_950f5ebbbdd9_52 : Rule := ⟨.time, "发生自然灾害、事故灾难、公共卫生事件、社会安全事件或者其他可能危及旅游者人身、财产安全的突发事件后，事发地人民政府及其有关部门和机构", "立即", "采取措施开展救援"⟩
theorem rule_950f5ebbbdd9_52 (e : Evidence) :
    review check_950f5ebbbdd9_52 e = .complete ↔ fulfilled check_950f5ebbbdd9_52 e :=
  complete_iff check_950f5ebbbdd9_52 e
example : tests check_950f5ebbbdd9_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第五十五条（节选）　突发事件或者旅游安全事故发生后，旅游经营者及其从业人员应当立即采取必要的救助和处置措施，
立即办理
-/
def check_950f5ebbbdd9_55 : Rule := ⟨.time, "突发事件或者旅游安全事故发生后，旅游经营者及其从业人员", "立即", "采取必要的救助和处置措施"⟩
theorem rule_950f5ebbbdd9_55 (e : Evidence) :
    review check_950f5ebbbdd9_55 e = .complete ↔ fulfilled check_950f5ebbbdd9_55 e :=
  complete_iff check_950f5ebbbdd9_55 e
example : tests check_950f5ebbbdd9_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第十五条（节选）　取得无线电频率使用权的单位或者个人应当按照国家有关规定缴纳无线电频率占用费。
依指定依据办理
-/
def check_679c8df46a00_15 : Rule := ⟨.basis, "取得无线电频率使用权的单位或者个人", "按照国家有关规定", "缴纳无线电频率占用费"⟩
theorem rule_679c8df46a00_15 (e : Evidence) :
    review check_679c8df46a00_15 e = .complete ↔ fulfilled check_679c8df46a00_15 e :=
  complete_iff check_679c8df46a00_15 e
example : tests check_679c8df46a00_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第十九条（节选）　设置、使用无线电台（站）的单位和个人应当及时拆除废弃的无线电台（站）、天线、电缆及其他附属设施。
及时办理
-/
def check_679c8df46a00_19 : Rule := ⟨.time, "设置、使用无线电台（站）的单位和个人", "及时", "拆除废弃的无线电台（站）、天线、电缆及其他附属设施"⟩
theorem rule_679c8df46a00_19 (e : Evidence) :
    review check_679c8df46a00_19 e = .complete ↔ fulfilled check_679c8df46a00_19 e :=
  complete_iff check_679c8df46a00_19 e
example : tests check_679c8df46a00_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第三十二条（节选）　设置、使用列入国家规定的电磁辐射建设项目和设备名录的无线电台（站），其设置、使用者应当定期开展电磁辐射的自行监测。
周期办理
-/
def check_679c8df46a00_32 : Rule := ⟨.period, "设置、使用列入国家规定的电磁辐射建设项目和设备名录的无线电台（站），其设置、使用者", "定期", "开展电磁辐射的自行监测"⟩
theorem rule_679c8df46a00_32 (e : Evidence) :
    review check_679c8df46a00_32 e = .complete ↔ fulfilled check_679c8df46a00_32 e :=
  complete_iff check_679c8df46a00_32 e
example : tests check_679c8df46a00_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第三十三条（节选）　对公众健康或者公众的生产、生活质量造成不利影响的电磁辐射污染，生态环境主管部门应当会同有关部门调查处理。
会同办理
-/
def check_679c8df46a00_33 : Rule := ⟨.joint, "对公众健康或者公众的生产、生活质量造成不利影响的电磁辐射污染，生态环境主管部门", "会同有关部门", "调查处理"⟩
theorem rule_679c8df46a00_33 (e : Evidence) :
    review check_679c8df46a00_33 e = .complete ↔ fulfilled check_679c8df46a00_33 e :=
  complete_iff check_679c8df46a00_33 e
example : tests check_679c8df46a00_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第七条（节选）　国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，应当立即向公安、民政、教育等有关部门报告。
立即办理
-/
def check_c64f875be52e_7 : Rule := ⟨.time, "国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形的，", "立即", "向公安、民政、教育等有关部门报告"⟩
theorem rule_c64f875be52e_7 (e : Evidence) :
    review check_c64f875be52e_7 e = .complete ↔ fulfilled check_c64f875be52e_7 e :=
  complete_iff check_c64f875be52e_7 e
example : tests check_c64f875be52e_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第二十二条（节选）　对遭受性侵害、性骚扰的未成年人，学校、幼儿园应当及时采取相关保护措施；
及时办理
-/
def check_c64f875be52e_22 : Rule := ⟨.time, "对遭受性侵害、性骚扰的未成年人，学校、幼儿园", "及时", "采取相关保护措施"⟩
theorem rule_c64f875be52e_22 (e : Evidence) :
    review check_c64f875be52e_22 e = .complete ↔ fulfilled check_c64f875be52e_22 e :=
  complete_iff check_c64f875be52e_22 e
example : tests check_c64f875be52e_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第五十二条（节选）　乡镇人民政府、街道办事处在接到书面通知后应当立即对未成年人进行适当安置；
立即办理
-/
def check_c64f875be52e_52 : Rule := ⟨.time, "乡镇人民政府、街道办事处在接到书面通知后", "立即", "对未成年人进行适当安置"⟩
theorem rule_c64f875be52e_52 (e : Evidence) :
    review check_c64f875be52e_52 e = .complete ↔ fulfilled check_c64f875be52e_52 e :=
  complete_iff check_c64f875be52e_52 e
example : tests check_c64f875be52e_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第三十二条（节选）　县级以上人民政府机关事务管理部门应当会同有关部门加强对机关运行保障工作的监督检查，
会同办理
-/
def check_2aa9dca3357f_32 : Rule := ⟨.joint, "县级以上人民政府机关事务管理部门", "会同有关部门", "加强对机关运行保障工作的监督检查"⟩
theorem rule_2aa9dca3357f_32 (e : Evidence) :
    review check_2aa9dca3357f_32 e = .complete ↔ fulfilled check_2aa9dca3357f_32 e :=
  complete_iff check_2aa9dca3357f_32 e
example : tests check_2aa9dca3357f_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第五条（节选）　村民委员会每届任期五年，届满应当及时举行换届选举。
及时办理
-/
def check_c9e3feb27a86_5 : Rule := ⟨.time, "村民委员会每届任期五年，届满", "及时", "举行换届选举"⟩
theorem rule_c9e3feb27a86_5 (e : Evidence) :
    review check_c9e3feb27a86_5 e = .complete ↔ fulfilled check_c9e3feb27a86_5 e :=
  complete_iff check_c9e3feb27a86_5 e
example : tests check_c9e3feb27a86_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第二十三条（节选）　村民选举委员会应当当场宣布选举结果并张榜公布。
当场办理
-/
def check_c9e3feb27a86_23 : Rule := ⟨.time, "村民选举委员会", "当场", "宣布选举结果并张榜公布"⟩
theorem rule_c9e3feb27a86_23 (e : Evidence) :
    review check_c9e3feb27a86_23 e = .complete ↔ fulfilled check_c9e3feb27a86_23 e :=
  complete_iff check_c9e3feb27a86_23 e
example : tests check_c9e3feb27a86_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第十三条（节选）　单位和个人发现森林植物出现异常情况，应当及时向林业行政主管部门或者林检机构报告；
及时办理
-/
def check_60c97001bf12_13 : Rule := ⟨.time, "单位和个人发现森林植物出现异常情况，", "及时", "向林业行政主管部门或者林检机构报告"⟩
theorem rule_60c97001bf12_13 (e : Evidence) :
    review check_60c97001bf12_13 e = .complete ↔ fulfilled check_60c97001bf12_13 e :=
  complete_iff check_60c97001bf12_13 e
example : tests check_60c97001bf12_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第三十三条（节选）　对新发现和新传入的林业有害生物，县级以上人民政府林业行政主管部门应当及时查清情况，
及时办理
-/
def check_60c97001bf12_33 : Rule := ⟨.time, "对新发现和新传入的林业有害生物，县级以上人民政府林业行政主管部门", "及时", "查清情况"⟩
theorem rule_60c97001bf12_33 (e : Evidence) :
    review check_60c97001bf12_33 e = .complete ↔ fulfilled check_60c97001bf12_33 e :=
  complete_iff check_60c97001bf12_33 e
example : tests check_60c97001bf12_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第二十五条（节选）　残疾人就业保障金接受县级以上人民政府财政、审计部门的监督检查，收支情况应当每年向社会公开。
逐年办理
-/
def check_37b92f9c4313_25 : Rule := ⟨.period, "残疾人就业保障金接受县级以上人民政府财政、审计部门的监督检查，收支情况", "每年", "向社会公开"⟩
theorem rule_37b92f9c4313_25 (e : Evidence) :
    review check_37b92f9c4313_25 e = .complete ↔ fulfilled check_37b92f9c4313_25 e :=
  complete_iff check_37b92f9c4313_25 e
example : tests check_37b92f9c4313_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第二十八条（节选）　情况紧急时，当地人民政府、基层群众自治组织和企业、学校等，应当及时动员并组织受到灾害威胁的人员转移、疏散。
及时办理
-/
def check_bbd810c42320_28 : Rule := ⟨.time, "情况紧急时，当地人民政府、基层群众自治组织和企业、学校等，", "及时", "动员并组织受到灾害威胁的人员转移、疏散"⟩
theorem rule_bbd810c42320_28 (e : Evidence) :
    review check_bbd810c42320_28 e = .complete ↔ fulfilled check_bbd810c42320_28 e :=
  complete_iff check_bbd810c42320_28 e
example : tests check_bbd810c42320_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第十五条（节选）　对气象台站临时发布的灾害性天气警报和补充或者订正的气象预报，应当及时增播或者插播。
及时办理
-/
def check_76b96af48ee4_15 : Rule := ⟨.time, "对气象台站临时发布的灾害性天气警报和补充或者订正的气象预报，", "及时", "增播或者插播"⟩
theorem rule_76b96af48ee4_15 (e : Evidence) :
    review check_76b96af48ee4_15 e = .complete ↔ fulfilled check_76b96af48ee4_15 e :=
  complete_iff check_76b96af48ee4_15 e
example : tests check_76b96af48ee4_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第二十七条（节选）　海事管理机构接到水上险情报告，应当立即组织救助，
立即办理
-/
def check_43af8a84b3e8_27 : Rule := ⟨.time, "海事管理机构接到水上险情报告，", "立即", "组织救助"⟩
theorem rule_43af8a84b3e8_27 (e : Evidence) :
    review check_43af8a84b3e8_27 e = .complete ↔ fulfilled check_43af8a84b3e8_27 e :=
  complete_iff check_43af8a84b3e8_27 e
example : tests check_43af8a84b3e8_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第十九条（节选）　固定超限超载检测站点、公路稽查站和公路收费站使用的检测装置应当定期进行检定；
周期办理
-/
def check_63873c4e4175_19 : Rule := ⟨.period, "固定超限超载检测站点、公路稽查站和公路收费站使用的检测装置", "定期", "进行检定"⟩
theorem rule_63873c4e4175_19 (e : Evidence) :
    review check_63873c4e4175_19 e = .complete ↔ fulfilled check_63873c4e4175_19 e :=
  complete_iff check_63873c4e4175_19 e
example : tests check_63873c4e4175_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第十四条（节选）　消费者人身、财产安全遇到危险的，经营者应当及时给予救助。
及时办理
-/
def check_eb3019d1c5c5_14 : Rule := ⟨.time, "消费者人身、财产安全遇到危险的，经营者", "及时", "给予救助"⟩
theorem rule_eb3019d1c5c5_14 (e : Evidence) :
    review check_eb3019d1c5c5_14 e = .complete ↔ fulfilled check_eb3019d1c5c5_14 e :=
  complete_iff check_eb3019d1c5c5_14 e
example : tests check_eb3019d1c5c5_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第十九条（节选）　网络交易平台提供者应当按照国家有关规定对进入平台销售商品或者提供服务的经营者进行身份信息审查和登记，
依指定依据办理
-/
def check_eb3019d1c5c5_19 : Rule := ⟨.basis, "网络交易平台提供者", "按照国家有关规定", "对进入平台销售商品或者提供服务的经营者进行身份信息审查和登记"⟩
theorem rule_eb3019d1c5c5_19 (e : Evidence) :
    review check_eb3019d1c5c5_19 e = .complete ↔ fulfilled check_eb3019d1c5c5_19 e :=
  complete_iff check_eb3019d1c5c5_19 e
example : tests check_eb3019d1c5c5_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第三十五条（节选）　经消防设计审查、消防验收、备案的建设工程，住房和城乡建设部门应当及时将消防验收、备案和抽查情况告知消防救援机构，
及时办理
-/
def check_797aea3f5e44_35 : Rule := ⟨.time, "经消防设计审查、消防验收、备案的建设工程，住房和城乡建设部门", "及时", "将消防验收、备案和抽查情况告知消防救援机构"⟩
theorem rule_797aea3f5e44_35 (e : Evidence) :
    review check_797aea3f5e44_35 e = .complete ↔ fulfilled check_797aea3f5e44_35 e :=
  complete_iff check_797aea3f5e44_35 e
example : tests check_797aea3f5e44_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第四十七条（节选）　县级以上人民政府应当按照国家规定建立国家综合性消防救援队、专职消防队；
依指定依据办理
-/
def check_797aea3f5e44_47 : Rule := ⟨.basis, "县级以上人民政府", "按照国家规定", "建立国家综合性消防救援队、专职消防队"⟩
theorem rule_797aea3f5e44_47 (e : Evidence) :
    review check_797aea3f5e44_47 e = .complete ↔ fulfilled check_797aea3f5e44_47 e :=
  complete_iff check_797aea3f5e44_47 e
example : tests check_797aea3f5e44_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第五十五条（节选）　国家综合性消防救援队、专职消防队实行二十四小时值勤，接到火警后应当立即赶赴火灾现场，
立即办理
-/
def check_797aea3f5e44_55 : Rule := ⟨.time, "国家综合性消防救援队、专职消防队实行二十四小时值勤，接到火警后", "立即", "赶赴火灾现场"⟩
theorem rule_797aea3f5e44_55 (e : Evidence) :
    review check_797aea3f5e44_55 e = .complete ↔ fulfilled check_797aea3f5e44_55 e :=
  complete_iff check_797aea3f5e44_55 e
example : tests check_797aea3f5e44_55 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第三十九条（节选）　爱卫会应当定期向社会公布监督考核结果。
周期办理
-/
def check_e5f7a5454c9e_39 : Rule := ⟨.period, "爱卫会", "定期", "向社会公布监督考核结果"⟩
theorem rule_e5f7a5454c9e_39 (e : Evidence) :
    review check_e5f7a5454c9e_39 e = .complete ↔ fulfilled check_e5f7a5454c9e_39 e :=
  complete_iff check_e5f7a5454c9e_39 e
example : tests check_e5f7a5454c9e_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第四十二条（节选）　对举报投诉事项应当及时调查处理，
及时办理
-/
def check_e5f7a5454c9e_42 : Rule := ⟨.time, "对举报投诉事项", "及时", "调查处理"⟩
theorem rule_e5f7a5454c9e_42 (e : Evidence) :
    review check_e5f7a5454c9e_42 e = .complete ↔ fulfilled check_e5f7a5454c9e_42 e :=
  complete_iff check_e5f7a5454c9e_42 e
example : tests check_e5f7a5454c9e_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第二十五条（节选）　成立业主大会的条件具备后，应当及时成立业主大会，
及时办理
-/
def check_4e5abe519af4_25 : Rule := ⟨.time, "成立业主大会的条件具备后，", "及时", "成立业主大会"⟩
theorem rule_4e5abe519af4_25 (e : Evidence) :
    review check_4e5abe519af4_25 e = .complete ↔ fulfilled check_4e5abe519af4_25 e :=
  complete_iff check_4e5abe519af4_25 e
example : tests check_4e5abe519af4_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第八十五条（节选）　物业存在安全隐患，危及公共利益及他人合法权益时，责任人应当及时维修养护，
及时办理
-/
def check_4e5abe519af4_85 : Rule := ⟨.time, "物业存在安全隐患，危及公共利益及他人合法权益时，责任人", "及时", "维修养护"⟩
theorem rule_4e5abe519af4_85 (e : Evidence) :
    review check_4e5abe519af4_85 e = .complete ↔ fulfilled check_4e5abe519af4_85 e :=
  complete_iff check_4e5abe519af4_85 e
example : tests check_4e5abe519af4_85 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第八十九条（节选）　物业服务企业发现充电设施的建设、使用不符合规定的，应当及时告知理由并劝阻，
及时办理
-/
def check_4e5abe519af4_89 : Rule := ⟨.time, "物业服务企业发现充电设施的建设、使用不符合规定的，", "及时", "告知理由并劝阻"⟩
theorem rule_4e5abe519af4_89 (e : Evidence) :
    review check_4e5abe519af4_89 e = .complete ↔ fulfilled check_4e5abe519af4_89 e :=
  complete_iff check_4e5abe519af4_89 e
example : tests check_4e5abe519af4_89 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第十五条（节选）　以个人为服务对象的特种行业，从业人员应当如实登记服务对象的姓名、身份证件种类和号码以及服务时间等信息；
如实提供
-/
def check_87282fd196db_15 : Rule := ⟨.truthful, "以个人为服务对象的特种行业，从业人员", "如实", "登记服务对象的姓名、身份证件种类和号码以及服务时间等信息"⟩
theorem rule_87282fd196db_15 (e : Evidence) :
    review check_87282fd196db_15 e = .complete ↔ fulfilled check_87282fd196db_15 e :=
  complete_iff check_87282fd196db_15 e
example : tests check_87282fd196db_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第二十条（节选）　特种行业的从业人员在经营过程中，发现涉嫌违法犯罪行为、违禁物品或者公安机关通报协查的人员、物品的，应当立即向公安机关报告。
立即办理
-/
def check_87282fd196db_20 : Rule := ⟨.time, "特种行业的从业人员在经营过程中，发现涉嫌违法犯罪行为、违禁物品或者公安机关通报协查的人员、物品的，", "立即", "向公安机关报告"⟩
theorem rule_87282fd196db_20 (e : Evidence) :
    review check_87282fd196db_20 e = .complete ↔ fulfilled check_87282fd196db_20 e :=
  complete_iff check_87282fd196db_20 e
example : tests check_87282fd196db_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第二十条（节选）　县级以上人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况，
逐年办理
-/
def check_9818ce7a0287_20 : Rule := ⟨.period, "县级以上人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况"⟩
theorem rule_9818ce7a0287_20 (e : Evidence) :
    review check_9818ce7a0287_20 e = .complete ↔ fulfilled check_9818ce7a0287_20 e :=
  complete_iff check_9818ce7a0287_20 e
example : tests check_9818ce7a0287_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第三十九条（节选）　重点排污单位应当如实向社会公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况，
如实提供
-/
def check_9818ce7a0287_39 : Rule := ⟨.truthful, "重点排污单位", "如实", "向社会公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况"⟩
theorem rule_9818ce7a0287_39 (e : Evidence) :
    review check_9818ce7a0287_39 e = .complete ↔ fulfilled check_9818ce7a0287_39 e :=
  complete_iff check_9818ce7a0287_39 e
example : tests check_9818ce7a0287_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第二十八条（节选）　厨余垃圾、其他垃圾实行每日定时定点收集、运输，因特殊情况确需及时收集、运输的，应当及时收集、运输。
及时办理
-/
def check_10eb88f5813f_28 : Rule := ⟨.time, "厨余垃圾、其他垃圾实行每日定时定点收集、运输，因特殊情况确需及时收集、运输的，", "及时", "收集、运输"⟩
theorem rule_10eb88f5813f_28 (e : Evidence) :
    review check_10eb88f5813f_28 e = .complete ↔ fulfilled check_10eb88f5813f_28 e :=
  complete_iff check_10eb88f5813f_28 e
example : tests check_10eb88f5813f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第二十四条（节选）　供电企业应当按照国家规定对其进行检查、校验或者更换。
依指定依据办理
-/
def check_d623e5a040e0_24 : Rule := ⟨.basis, "供电企业", "按照国家规定", "对其进行检查、校验或者更换"⟩
theorem rule_d623e5a040e0_24 (e : Evidence) :
    review check_d623e5a040e0_24 e = .complete ↔ fulfilled check_d623e5a040e0_24 e :=
  complete_iff check_d623e5a040e0_24 e
example : tests check_d623e5a040e0_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第十条（节选）　省人民政府市场监督管理部门应当向社会公开电动自行车获得强制性产品认证相关信息的查询途径。
社会公开
-/
def check_8b0b2a698710_10 : Rule := ⟨.publicNotice, "省人民政府市场监督管理部门", "向社会", "公开电动自行车获得强制性产品认证相关信息的查询途径"⟩
theorem rule_8b0b2a698710_10 (e : Evidence) :
    review check_8b0b2a698710_10 e = .complete ↔ fulfilled check_8b0b2a698710_10 e :=
  complete_iff check_8b0b2a698710_10 e
example : tests check_8b0b2a698710_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第三十七条（节选）　开采矿产资源造成地质环境破坏或引发地质灾害的，应当及时向当地地质矿产主管部门报告并采取必要的措施进行恢复和治理，
及时办理
-/
def check_a5e857bb1b65_37 : Rule := ⟨.time, "开采矿产资源造成地质环境破坏或引发地质灾害的，", "及时", "向当地地质矿产主管部门报告并采取必要的措施进行恢复和治理"⟩
theorem rule_a5e857bb1b65_37 (e : Evidence) :
    review check_a5e857bb1b65_37 e = .complete ↔ fulfilled check_a5e857bb1b65_37 e :=
  complete_iff check_a5e857bb1b65_37 e
example : tests check_a5e857bb1b65_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第九条（节选）　新建矿山应当按照绿色矿山标准和国家及本省有关绿色矿山的规定进行规划、设计、建设和运营管理。
依指定依据办理
-/
def check_113bc7058f59_9 : Rule := ⟨.basis, "新建矿山", "按照绿色矿山标准和国家及本省有关绿色矿山的规定", "进行规划、设计、建设和运营管理"⟩
theorem rule_113bc7058f59_9 (e : Evidence) :
    review check_113bc7058f59_9 e = .complete ↔ fulfilled check_113bc7058f59_9 e :=
  complete_iff check_113bc7058f59_9 e
example : tests check_113bc7058f59_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
