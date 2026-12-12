import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第九条（节选）　自治区人民代表大会常务委员会根据工作需要，可以委托下一级人民代表大会常务委员会对有关法律、法规在本行政区域内的实施情况进行检查。
许可条件与完整事项
-/
def check_f30a440b444a_9 : Rule := ⟨.may, some "自治区人民代表大会常务委员会根据工作需要", none, .none, "委托下一级人民代表大会常务委员会对有关法律、法规在本行政区域内的实施情况进行检查"⟩
theorem rule_f30a440b444a_9 (e : Evidence) :
    review check_f30a440b444a_9 e = .allowed ↔ established check_f30a440b444a_9 e :=
  established_iff check_f30a440b444a_9 e
example : tests check_f30a440b444a_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第十七条（节选）　主任会议根据工作需要，可以委托常务委员会工作机构、办公厅拟订有关议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_fa0928595963_17 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会工作机构、办公厅拟订有关议案草案，并向常务委员会会议作说明"⟩
theorem rule_fa0928595963_17 (e : Evidence) :
    review check_fa0928595963_17 e = .allowed ↔ established check_fa0928595963_17 e :=
  established_iff check_fa0928595963_17 e
example : tests check_fa0928595963_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第十六条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_e0f536742ce6_16 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_e0f536742ce6_16 (e : Evidence) :
    review check_e0f536742ce6_16 e = .allowed ↔ established check_e0f536742ce6_16 e :=
  established_iff check_e0f536742ce6_16 e
example : tests check_e0f536742ce6_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第十九条（节选）　大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_e0f536742ce6_19 : Rule := ⟨.may, none, some "大会全体会议", .none, "设旁听席"⟩
theorem rule_e0f536742ce6_19 (e : Evidence) :
    review check_e0f536742ce6_19 e = .allowed ↔ established check_e0f536742ce6_19 e :=
  established_iff check_e0f536742ce6_19 e
example : tests check_e0f536742ce6_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第二十条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_e0f536742ce6_20 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_e0f536742ce6_20 (e : Evidence) :
    review check_e0f536742ce6_20 e = .allowed ↔ established check_e0f536742ce6_20 e :=
  established_iff check_e0f536742ce6_20 e
example : tests check_e0f536742ce6_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第十九条（节选）　县级以上人民政府司法行政部门可以设立人民调解中心，统筹本行政区域内的人民调解资源。
许可条件与完整事项
-/
def check_396b79cd5006_19 : Rule := ⟨.may, none, some "县级以上人民政府司法行政部门", .none, "设立人民调解中心，统筹本行政区域内的人民调解资源"⟩
theorem rule_396b79cd5006_19 (e : Evidence) :
    review check_396b79cd5006_19 e = .allowed ↔ established check_396b79cd5006_19 e :=
  established_iff check_396b79cd5006_19 e
example : tests check_396b79cd5006_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第二十五条（节选）　县级以上人民政府司法行政部门可以根据调解纠纷需要，会同相关行业主管部门建立人民调解咨询专家库，为人民调解组织调解疑难复杂纠纷提供专业支持。
许可条件与依据
-/
def check_396b79cd5006_25 : Rule := ⟨.may, none, some "县级以上人民政府司法行政部门", .basis "根据调解纠纷需要", "会同相关行业主管部门建立人民调解咨询专家库，为人民调解组织调解疑难复杂纠纷提供专业支持"⟩
theorem rule_396b79cd5006_25 (e : Evidence) :
    review check_396b79cd5006_25 e = .allowed ↔ established check_396b79cd5006_25 e :=
  established_iff check_396b79cd5006_25 e
example : tests check_396b79cd5006_25 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第十八条（节选）　自治区各级人民代表大会常务委员会可以组织常委会组成人员或代表同本级人民政府、人民法院、人民检察院的负责人举行座谈，上述机关的负责人应认真听取意见。
许可条件与完整事项
-/
def check_89497bbd3ef3_18 : Rule := ⟨.may, none, some "自治区各级人民代表大会常务委员会", .none, "组织常委会组成人员或代表同本级人民政府、人民法院、人民检察院的负责人举行座谈，上述机关的负责人应认真听取意见"⟩
theorem rule_89497bbd3ef3_18 (e : Evidence) :
    review check_89497bbd3ef3_18 e = .allowed ↔ established check_89497bbd3ef3_18 e :=
  established_iff check_89497bbd3ef3_18 e
example : tests check_89497bbd3ef3_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第二十四条（节选）　县级人民政府及其有关部门可以通过线上线下公共服务平台，采取采办分离、分级分类、平台主导的方式，做好居民意见建议的收集、处理和反馈工作。
许可条件与完整事项
-/
def check_c4abc0ad9c84_24 : Rule := ⟨.may, none, some "县级人民政府及其有关部门", .none, "通过线上线下公共服务平台，采取采办分离、分级分类、平台主导的方式，做好居民意见建议的收集、处理和反馈工作"⟩
theorem rule_c4abc0ad9c84_24 (e : Evidence) :
    review check_c4abc0ad9c84_24 e = .allowed ↔ established check_c4abc0ad9c84_24 e :=
  established_iff check_c4abc0ad9c84_24 e
example : tests check_c4abc0ad9c84_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第十条（节选）　县级以上人民政府可以按照国家规定，对在宗教工作中做出突出贡献的组织和个人给予表彰、奖励。
许可条件与依据
-/
def check_72b689561d53_10 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "按照国家规定", "对在宗教工作中做出突出贡献的组织和个人给予表彰、奖励"⟩
theorem rule_72b689561d53_10 (e : Evidence) :
    review check_72b689561d53_10 e = .allowed ↔ established check_72b689561d53_10 e :=
  established_iff check_72b689561d53_10 e
example : tests check_72b689561d53_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第七十一条（节选）　民俗宗教服务人员可以提供服务，满足信教公民的需求。
许可条件与完整事项
-/
def check_72b689561d53_71 : Rule := ⟨.may, none, some "民俗宗教服务人员", .none, "提供服务，满足信教公民的需求"⟩
theorem rule_72b689561d53_71 (e : Evidence) :
    review check_72b689561d53_71 e = .allowed ↔ established check_72b689561d53_71 e :=
  established_iff check_72b689561d53_71 e
example : tests check_72b689561d53_71 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第三十一条（节选）　县级以上人民政府可以从研究开发机构、高等院校、职业院校等单位中选派科技特派员，为农牧业科技创新、农牧区科技创业、农牧业技术推广提供指导和服务，促进科技成果转化、推广和产业化。
许可条件与完整事项
-/
def check_62a7c8aac3fc_31 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "从研究开发机构、高等院校、职业院校等单位中选派科技特派员，为农牧业科技创新、农牧区科技创业、农牧业技术推广提供指导和服务，促进科技成果转化、推广和产业化"⟩
theorem rule_62a7c8aac3fc_31 (e : Evidence) :
    review check_62a7c8aac3fc_31 e = .allowed ↔ established check_62a7c8aac3fc_31 e :=
  established_iff check_62a7c8aac3fc_31 e
example : tests check_62a7c8aac3fc_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第七条（节选）　提出议案的代表可以受邀请列席人民代表大会专门委员会审议议案的会议，并发表意见。
许可条件与完整事项
-/
def check_0dd80e945d31_7 : Rule := ⟨.may, none, some "提出议案的代表", .none, "受邀请列席人民代表大会专门委员会审议议案的会议，并发表意见"⟩
theorem rule_0dd80e945d31_7 (e : Evidence) :
    review check_0dd80e945d31_7 e = .allowed ↔ established check_0dd80e945d31_7 e :=
  established_iff check_0dd80e945d31_7 e
example : tests check_0dd80e945d31_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第九条（节选）　代表有权依法联名提出质询案、罢免案和提议组织关于特定问题的调查委员会，其程序和处理依照有关法律法规执行。
行使条件与完整事项
-/
def check_0dd80e945d31_9 : Rule := ⟨.right, none, some "代表", .none, "依法联名提出质询案、罢免案和提议组织关于特定问题的调查委员会，其程序和处理依照有关法律法规执行"⟩
theorem rule_0dd80e945d31_9 (e : Evidence) :
    review check_0dd80e945d31_9 e = .entitled ↔ established check_0dd80e945d31_9 e :=
  established_iff check_0dd80e945d31_9 e
example : tests check_0dd80e945d31_9 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第十二条（节选）　市辖区、县选举委员会根据工作需要，可以在乡（镇）街道和较大的企业、事业、机关、学校等单位设立选举工作组。
许可条件与完整事项
-/
def check_758e72528b0c_12 : Rule := ⟨.may, some "市辖区、县选举委员会根据工作需要", none, .none, "在乡（镇）街道和较大的企业、事业、机关、学校等单位设立选举工作组"⟩
theorem rule_758e72528b0c_12 (e : Evidence) :
    review check_758e72528b0c_12 e = .allowed ↔ established check_758e72528b0c_12 e :=
  established_iff check_758e72528b0c_12 e
example : tests check_758e72528b0c_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第十四条（节选）　主任会议可以决定将报告交人大有关专门委员会审议。
许可条件与完整事项
-/
def check_f88e84215aea_14 : Rule := ⟨.may, none, some "主任会议", .none, "决定将报告交人大有关专门委员会审议"⟩
theorem rule_f88e84215aea_14 (e : Evidence) :
    review check_f88e84215aea_14 e = .allowed ↔ established check_f88e84215aea_14 e :=
  established_iff check_f88e84215aea_14 e
example : tests check_f88e84215aea_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第三十条（节选）　执法检查组根据工作需要，可以邀请有关专业人员提供专业咨询意见，协助执法检查工作。
许可条件与完整事项
-/
def check_f88e84215aea_30 : Rule := ⟨.may, some "执法检查组根据工作需要", none, .none, "邀请有关专业人员提供专业咨询意见，协助执法检查工作"⟩
theorem rule_f88e84215aea_30 (e : Evidence) :
    review check_f88e84215aea_30 e = .allowed ↔ established check_f88e84215aea_30 e :=
  established_iff check_f88e84215aea_30 e
example : tests check_f88e84215aea_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第三十一条（节选）　上级人大常委会根据需要，可以与下级人大常委会联动开展执法检查。
许可条件与完整事项
-/
def check_f88e84215aea_31 : Rule := ⟨.may, some "上级人大常委会根据需要", none, .none, "与下级人大常委会联动开展执法检查"⟩
theorem rule_f88e84215aea_31 (e : Evidence) :
    review check_f88e84215aea_31 e = .allowed ↔ established check_f88e84215aea_31 e :=
  established_iff check_f88e84215aea_31 e
example : tests check_f88e84215aea_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第四十条（节选）　询问人经主持人同意，可以就同一问题补充询问。
许可条件与完整事项
-/
def check_f88e84215aea_40 : Rule := ⟨.may, some "询问人经主持人同意", none, .none, "就同一问题补充询问"⟩
theorem rule_f88e84215aea_40 (e : Evidence) :
    review check_f88e84215aea_40 e = .allowed ↔ established check_f88e84215aea_40 e :=
  established_iff check_f88e84215aea_40 e
example : tests check_f88e84215aea_40 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第二十三条（节选）　自治区国防教育工作机构可以结合自治区实际，组织编写藏汉两种文字的国防教育基础知识教材。
许可条件与依据
-/
def check_0d8d622ac03a_23 : Rule := ⟨.may, none, some "自治区国防教育工作机构", .basis "结合自治区实际", "组织编写藏汉两种文字的国防教育基础知识教材"⟩
theorem rule_0d8d622ac03a_23 (e : Evidence) :
    review check_0d8d622ac03a_23 e = .allowed ↔ established check_0d8d622ac03a_23 e :=
  established_iff check_0d8d622ac03a_23 e
example : tests check_0d8d622ac03a_23 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第二十一条（节选）　居民委员会根据实际需要，可以兴办集体公益事业。
许可条件与完整事项
-/
def check_67c994c5df06_21 : Rule := ⟨.may, some "居民委员会根据实际需要", none, .none, "兴办集体公益事业"⟩
theorem rule_67c994c5df06_21 (e : Evidence) :
    review check_67c994c5df06_21 e = .allowed ↔ established check_67c994c5df06_21 e :=
  established_iff check_67c994c5df06_21 e
example : tests check_67c994c5df06_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第二十四条（节选）　经居民会议同意，可以从居民委员会的经济收入中给予适当补助。
许可条件与完整事项
-/
def check_67c994c5df06_24 : Rule := ⟨.may, some "经居民会议同意", none, .none, "从居民委员会的经济收入中给予适当补助"⟩
theorem rule_67c994c5df06_24 (e : Evidence) :
    review check_67c994c5df06_24 e = .allowed ↔ established check_67c994c5df06_24 e :=
  established_iff check_67c994c5df06_24 e
example : tests check_67c994c5df06_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第三十八条（节选）　取得社会团体法人资格的工会组织可以依法兴办为职工服务的工人疗休养院、工人文化宫等企业、事业单位。
许可条件与完整事项
-/
def check_6b3e1c481ee2_38 : Rule := ⟨.may, none, some "取得社会团体法人资格的工会组织", .none, "依法兴办为职工服务的工人疗休养院、工人文化宫等企业、事业单位"⟩
theorem rule_6b3e1c481ee2_38 (e : Evidence) :
    review check_6b3e1c481ee2_38 e = .allowed ↔ established check_6b3e1c481ee2_38 e :=
  established_iff check_6b3e1c481ee2_38 e
example : tests check_6b3e1c481ee2_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第二十五条（节选）　各级人民政府可以建立教师奖励基金，鼓励区内外组织和个人向依法成立的教师奖励基金组织提供捐助。
许可条件与完整事项
-/
def check_6ebbc5830e5a_25 : Rule := ⟨.may, none, some "各级人民政府", .none, "建立教师奖励基金，鼓励区内外组织和个人向依法成立的教师奖励基金组织提供捐助"⟩
theorem rule_6ebbc5830e5a_25 (e : Evidence) :
    review check_6ebbc5830e5a_25 e = .allowed ↔ established check_6ebbc5830e5a_25 e :=
  established_iff check_6ebbc5830e5a_25 e
example : tests check_6ebbc5830e5a_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第九条（节选）　各级人民政府、有关部门可以通过政府购买服务、孵化扶持、鼓励公益事业单位设置社会工作专业岗位等方式，培育和发展未成年人保护领域社会组织，加强社会工作专业队伍建设，支持开展有利于未成年人健康成长的社会活动和服务。
许可条件与方式
-/
def check_4bf38e4a815f_9 : Rule := ⟨.may, none, some "各级人民政府、有关部门", .method "通过政府购买服务、孵化扶持、鼓励公益事业单位设置社会工作专业岗位等方式", "培育和发展未成年人保护领域社会组织，加强社会工作专业队伍建设，支持开展有利于未成年人健康成长的社会活动和服务"⟩
theorem rule_4bf38e4a815f_9 (e : Evidence) :
    review check_4bf38e4a815f_9 e = .allowed ↔ established check_4bf38e4a815f_9 e :=
  established_iff check_4bf38e4a815f_9 e
example : tests check_4bf38e4a815f_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第四十五条（节选）　县级以上人民政府林业草原主管部门可以进入木材经营加工等生产经营场所，对木材、疫木及其制品的运输及经营加工等依法进行监督检查。
许可条件与完整事项
-/
def check_e48b5233847f_45 : Rule := ⟨.may, none, some "县级以上人民政府林业草原主管部门", .none, "进入木材经营加工等生产经营场所，对木材、疫木及其制品的运输及经营加工等依法进行监督检查"⟩
theorem rule_e48b5233847f_45 (e : Evidence) :
    review check_e48b5233847f_45 e = .allowed ↔ established check_e48b5233847f_45 e :=
  established_iff check_e48b5233847f_45 e
example : tests check_e48b5233847f_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第十二条（节选）　有条件的设区的市（地区）人民政府（行署）结合本地区经济社会实际情况和发展需要，可以设立自然科学基金，支持基础研究。
许可条件与完整事项
-/
def check_54079843570b_12 : Rule := ⟨.may, some "有条件的设区的市（地区）人民政府（行署）结合本地区经济社会实际情况和发展需要", none, .none, "设立自然科学基金，支持基础研究"⟩
theorem rule_54079843570b_12 (e : Evidence) :
    review check_54079843570b_12 e = .allowed ↔ established check_54079843570b_12 e :=
  established_iff check_54079843570b_12 e
example : tests check_54079843570b_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第八条（节选）　县级以上人民政府林业草原主管部门可以根据实际需要，会同有关部门组织编制草原保护修复利用等相关专项规划。
许可条件与依据
-/
def check_8d22e6f31869_8 : Rule := ⟨.may, none, some "县级以上人民政府林业草原主管部门", .basis "根据实际需要", "会同有关部门组织编制草原保护修复利用等相关专项规划"⟩
theorem rule_8d22e6f31869_8 (e : Evidence) :
    review check_8d22e6f31869_8 e = .allowed ↔ established check_8d22e6f31869_8 e :=
  established_iff check_8d22e6f31869_8 e
example : tests check_8d22e6f31869_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第六十八条（节选）　县级以上人民政府可以通过购买服务、提供补助等方式，引导社会组织参与社区禁毒、反邪教、社区矫正、社会帮教、精神障碍患者服务管理等平安建设工作。
许可条件与方式
-/
def check_80f33d97f99c_68 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过购买服务、提供补助等方式", "引导社会组织参与社区禁毒、反邪教、社区矫正、社会帮教、精神障碍患者服务管理等平安建设工作"⟩
theorem rule_80f33d97f99c_68 (e : Evidence) :
    review check_80f33d97f99c_68 e = .allowed ↔ established check_80f33d97f99c_68 e :=
  established_iff check_80f33d97f99c_68 e
example : tests check_80f33d97f99c_68 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第二十条（节选）　在野生动物危及人身安全的紧急情况下，可以依法进行处置。
许可条件与完整事项
-/
def check_c480ad08e44b_20 : Rule := ⟨.may, some "在野生动物危及人身安全的紧急情况下", none, .none, "依法进行处置"⟩
theorem rule_c480ad08e44b_20 (e : Evidence) :
    review check_c480ad08e44b_20 e = .allowed ↔ established check_c480ad08e44b_20 e :=
  established_iff check_c480ad08e44b_20 e
example : tests check_c480ad08e44b_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第十二条（节选）　自治区人民政府无线电主管部门按照国家和自治区相关规定，可以依法对商用无线电频率以招标、拍卖的方式实施无线电频率使用许可。
许可条件与完整事项
-/
def check_0bb85db506d1_12 : Rule := ⟨.may, some "自治区人民政府无线电主管部门按照国家和自治区相关规定", none, .none, "依法对商用无线电频率以招标、拍卖的方式实施无线电频率使用许可"⟩
theorem rule_0bb85db506d1_12 (e : Evidence) :
    review check_0bb85db506d1_12 e = .allowed ↔ established check_0bb85db506d1_12 e :=
  established_iff check_0bb85db506d1_12 e
example : tests check_0bb85db506d1_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第二十八条（节选）　水利工程管理单位可以按照国家和自治区有关规定，向用水单位和个人计收水费。
许可条件与依据
-/
def check_f40b13485c62_28 : Rule := ⟨.may, none, some "水利工程管理单位", .basis "按照国家和自治区有关规定", "向用水单位和个人计收水费"⟩
theorem rule_f40b13485c62_28 (e : Evidence) :
    review check_f40b13485c62_28 e = .allowed ↔ established check_f40b13485c62_28 e :=
  established_iff check_f40b13485c62_28 e
example : tests check_f40b13485c62_28 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第三十三条（节选）　居住证持有人符合落户条件的，可以根据本人意愿，将常住户口由原户口所在地迁入居住地。
许可条件与完整事项
-/
def check_485bb695aa8b_33 : Rule := ⟨.may, some "居住证持有人符合落户条件的", none, .none, "根据本人意愿，将常住户口由原户口所在地迁入居住地"⟩
theorem rule_485bb695aa8b_33 (e : Evidence) :
    review check_485bb695aa8b_33 e = .allowed ↔ established check_485bb695aa8b_33 e :=
  established_iff check_485bb695aa8b_33 e
example : tests check_485bb695aa8b_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第三十一条（节选）　根据扑救火灾的需要，可以调动指挥专职消防队参加火灾扑救工作。
许可条件与完整事项
-/
def check_a62c00e7ea04_31 : Rule := ⟨.may, some "根据扑救火灾的需要", none, .none, "调动指挥专职消防队参加火灾扑救工作"⟩
theorem rule_a62c00e7ea04_31 (e : Evidence) :
    review check_a62c00e7ea04_31 e = .allowed ↔ established check_a62c00e7ea04_31 e :=
  established_iff check_a62c00e7ea04_31 e
example : tests check_a62c00e7ea04_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第十三条（节选）　自治区人民政府根据当地自然资源状况、生态保护和公共安全等需要，可以作出禁登规定，并向社会公布。
许可条件与完整事项
-/
def check_f134837770a5_13 : Rule := ⟨.may, some "自治区人民政府根据当地自然资源状况、生态保护和公共安全等需要", none, .none, "作出禁登规定，并向社会公布"⟩
theorem rule_f134837770a5_13 (e : Evidence) :
    review check_f134837770a5_13 e = .allowed ↔ established check_f134837770a5_13 e :=
  established_iff check_f134837770a5_13 e
example : tests check_f134837770a5_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第十条（节选）　自治区人民代表大会可以依照自治区的政治、经济和文化特点，制定自治条例和单行条例。
许可条件与依据
-/
def check_53969ad9ee78_10 : Rule := ⟨.may, none, some "自治区人民代表大会", .basis "依照自治区的政治、经济和文化特点", "制定自治条例和单行条例"⟩
theorem rule_53969ad9ee78_10 (e : Evidence) :
    review check_53969ad9ee78_10 e = .allowed ↔ established check_53969ad9ee78_10 e :=
  established_iff check_53969ad9ee78_10 e
example : tests check_53969ad9ee78_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第三十二条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_53969ad9ee78_32 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_53969ad9ee78_32 (e : Evidence) :
    review check_53969ad9ee78_32 e = .allowed ↔ established check_53969ad9ee78_32 e :=
  established_iff check_53969ad9ee78_32 e
example : tests check_53969ad9ee78_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第三十七条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员和常务委员会工作机构人员列席会议，发表意见。
许可条件与完整事项
-/
def check_53969ad9ee78_37 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员和常务委员会工作机构人员列席会议，发表意见"⟩
theorem rule_53969ad9ee78_37 (e : Evidence) :
    review check_53969ad9ee78_37 e = .allowed ↔ established check_53969ad9ee78_37 e :=
  established_iff check_53969ad9ee78_37 e
example : tests check_53969ad9ee78_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第二十三条（节选）　县级以上人民政府可以根据需要聘任行政执法特邀监督员，协助行政执法监督工作。
许可条件与完整事项
-/
def check_d6e4d08b4c84_23 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "根据需要聘任行政执法特邀监督员，协助行政执法监督工作"⟩
theorem rule_d6e4d08b4c84_23 (e : Evidence) :
    review check_d6e4d08b4c84_23 e = .allowed ↔ established check_d6e4d08b4c84_23 e :=
  established_iff check_d6e4d08b4c84_23 e
example : tests check_d6e4d08b4c84_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第二十三条（节选）　邮电部门根据需要，可以委托其它单位或个人根据合同代办部分邮电业务。
许可条件与完整事项
-/
def check_c351da1cef2c_23 : Rule := ⟨.may, some "邮电部门根据需要", none, .none, "委托其它单位或个人根据合同代办部分邮电业务"⟩
theorem rule_c351da1cef2c_23 (e : Evidence) :
    review check_c351da1cef2c_23 e = .allowed ↔ established check_c351da1cef2c_23 e :=
  established_iff check_c351da1cef2c_23 e
example : tests check_c351da1cef2c_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
