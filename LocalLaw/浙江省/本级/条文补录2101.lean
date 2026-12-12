import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第三十六条（节选）　县级以上人民政府可以采取技术指导、财政补贴等措施，支持各类农事服务组织为农业生产提供市场化服务。
许可条件与方式
-/
def check_d8a1775960fc_36 : Rule := ⟨.may, none, some "县级以上人民政府", .method "采取技术指导、财政补贴等措施", "支持各类农事服务组织为农业生产提供市场化服务"⟩
theorem rule_d8a1775960fc_36 (e : Evidence) :
    review check_d8a1775960fc_36 e = .allowed ↔ established check_d8a1775960fc_36 e :=
  established_iff check_d8a1775960fc_36 e
example : tests check_d8a1775960fc_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门可以统筹各类资源对民族村和山区海岛县、革命老区县所属村庄发展给予专项帮扶，因地施策协助推进乡村产业发展和资源开发利用。
许可条件与完整事项
-/
def check_d8a1775960fc_37 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", .none, "统筹各类资源对民族村和山区海岛县、革命老区县所属村庄发展给予专项帮扶，因地施策协助推进乡村产业发展和资源开发利用"⟩
theorem rule_d8a1775960fc_37 (e : Evidence) :
    review check_d8a1775960fc_37 e = .allowed ↔ established check_d8a1775960fc_37 e :=
  established_iff check_d8a1775960fc_37 e
example : tests check_d8a1775960fc_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第十四条（节选）　乡镇人民代表大会会议根据大会会议议程需要，可以设立财政预算审查委员会。
许可条件与完整事项
-/
def check_9b4fa6d2f573_14 : Rule := ⟨.may, some "乡镇人民代表大会会议根据大会会议议程需要", none, .none, "设立财政预算审查委员会"⟩
theorem rule_9b4fa6d2f573_14 (e : Evidence) :
    review check_9b4fa6d2f573_14 e = .allowed ↔ established check_9b4fa6d2f573_14 e :=
  established_iff check_9b4fa6d2f573_14 e
example : tests check_9b4fa6d2f573_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第十七条（节选）　县级以上工商行政管理部门根据产品质量监督工作的需要，可以按照国家有关规定对流通领域可能危及人体健康和人身、财产安全的产品，以及消费者、有关组织反映强烈的产品实施质量监测。
许可条件与完整事项
-/
def check_1987789056d3_17 : Rule := ⟨.may, some "县级以上工商行政管理部门根据产品质量监督工作的需要", none, .none, "按照国家有关规定对流通领域可能危及人体健康和人身、财产安全的产品，以及消费者、有关组织反映强烈的产品实施质量监测"⟩
theorem rule_1987789056d3_17 (e : Evidence) :
    review check_1987789056d3_17 e = .allowed ↔ established check_1987789056d3_17 e :=
  established_iff check_1987789056d3_17 e
example : tests check_1987789056d3_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第十一条（节选）　省、市、县（市、区）和乡镇、街道、社区、村（居）民委员会以及企业事业单位可以成立计划生育协会，协助做好人口与计划生育工作。
许可条件与完整事项
-/
def check_d62b7261030a_11 : Rule := ⟨.may, none, some "省、市、县（市、区）和乡镇、街道、社区、村（居）民委员会以及企业事业单位", .none, "成立计划生育协会，协助做好人口与计划生育工作"⟩
theorem rule_d62b7261030a_11 (e : Evidence) :
    review check_d62b7261030a_11 e = .allowed ↔ established check_d62b7261030a_11 e :=
  established_iff check_d62b7261030a_11 e
example : tests check_d62b7261030a_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第二十二条（节选）　用人单位根据具体情况，可以给予其他优惠待遇；
许可条件与完整事项
-/
def check_d62b7261030a_22 : Rule := ⟨.may, some "用人单位根据具体情况", none, .none, "给予其他优惠待遇"⟩
theorem rule_d62b7261030a_22 (e : Evidence) :
    review check_d62b7261030a_22 e = .allowed ↔ established check_d62b7261030a_22 e :=
  established_iff check_d62b7261030a_22 e
example : tests check_d62b7261030a_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第二十六条（节选）　机关、团体、企业事业单位和其他组织职工已持有《独生子女父母光荣证》的，可以领取每年不低于一百元的独生子女父母奖励费，从领取《独生子女父母光荣证》当年起至子女十四周岁止。
许可条件与完整事项
-/
def check_d62b7261030a_26 : Rule := ⟨.may, some "机关、团体、企业事业单位和其他组织职工已持有《独生子女父母光荣证》的", none, .none, "领取每年不低于一百元的独生子女父母奖励费，从领取《独生子女父母光荣证》当年起至子女十四周岁止"⟩
theorem rule_d62b7261030a_26 (e : Evidence) :
    review check_d62b7261030a_26 e = .allowed ↔ established check_d62b7261030a_26 e :=
  established_iff check_d62b7261030a_26 e
example : tests check_d62b7261030a_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第三十二条（节选）　省人民代表大会常务委员会代表工作机构可以会同省人民代表大会有关专门委员会和代表原选举单位召开专题会议，听取代表意见和承办单位办理情况汇报，研究提出处理意见。
许可条件与完整事项
-/
def check_79caa0aa885c_32 : Rule := ⟨.may, none, some "省人民代表大会常务委员会代表工作机构", .none, "会同省人民代表大会有关专门委员会和代表原选举单位召开专题会议，听取代表意见和承办单位办理情况汇报，研究提出处理意见"⟩
theorem rule_79caa0aa885c_32 (e : Evidence) :
    review check_79caa0aa885c_32 e = .allowed ↔ established check_79caa0aa885c_32 e :=
  established_iff check_79caa0aa885c_32 e
example : tests check_79caa0aa885c_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第五条（节选）　代理的人选不是副省长的，可以由省人大常委会主任会议提名，决定任命为副省长后，决定其代理省长的职务；
许可条件与完整事项
-/
def check_17a953c60732_5 : Rule := ⟨.may, some "代理的人选不是副省长的", none, .none, "由省人大常委会主任会议提名，决定任命为副省长后，决定其代理省长的职务"⟩
theorem rule_17a953c60732_5 (e : Evidence) :
    review check_17a953c60732_5 e = .allowed ↔ established check_17a953c60732_5 e :=
  established_iff check_17a953c60732_5 e
example : tests check_17a953c60732_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第七条（节选）　代理的人选不是省高级人民法院副院长的，可以由省人大常委会主任会议提名，任命为省高级人民法院副院长后，决定其代理院长的职务；
许可条件与完整事项
-/
def check_17a953c60732_7 : Rule := ⟨.may, some "代理的人选不是省高级人民法院副院长的", none, .none, "由省人大常委会主任会议提名，任命为省高级人民法院副院长后，决定其代理院长的职务"⟩
theorem rule_17a953c60732_7 (e : Evidence) :
    review check_17a953c60732_7 e = .allowed ↔ established check_17a953c60732_7 e :=
  established_iff check_17a953c60732_7 e
example : tests check_17a953c60732_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第八条（节选）　代理的人选不是省人民检察院副检察长的，可以由省人大常委会主任会议提名，任命为省人民检察院副检察长后，决定其代理检察长的职务；
许可条件与完整事项
-/
def check_17a953c60732_8 : Rule := ⟨.may, some "代理的人选不是省人民检察院副检察长的", none, .none, "由省人大常委会主任会议提名，任命为省人民检察院副检察长后，决定其代理检察长的职务"⟩
theorem rule_17a953c60732_8 (e : Evidence) :
    review check_17a953c60732_8 e = .allowed ↔ established check_17a953c60732_8 e :=
  established_iff check_17a953c60732_8 e
example : tests check_17a953c60732_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第四条（节选）　遇有特殊情况，常务委员会会议可以采取视频会议方式举行。
许可条件与完整事项
-/
def check_47248d851c8c_4 : Rule := ⟨.may, some "遇有特殊情况", some "常务委员会会议", .none, "采取视频会议方式举行"⟩
theorem rule_47248d851c8c_4 (e : Evidence) :
    review check_47248d851c8c_4 e = .allowed ↔ established check_47248d851c8c_4 e :=
  established_iff check_47248d851c8c_4 e
example : tests check_47248d851c8c_4 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第十六条（节选）　经主任会议决定，可以对常务委员会全体会议、联组会议进行视频直播。
许可条件与完整事项
-/
def check_47248d851c8c_16 : Rule := ⟨.may, some "经主任会议决定", none, .none, "对常务委员会全体会议、联组会议进行视频直播"⟩
theorem rule_47248d851c8c_16 (e : Evidence) :
    review check_47248d851c8c_16 e = .allowed ↔ established check_47248d851c8c_16 e :=
  established_iff check_47248d851c8c_16 e
example : tests check_47248d851c8c_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第二十三条（节选）　省人民代表大会全体会议可以通过广播、电视、网络等进行公开转播。
许可条件与完整事项
-/
def check_c378060d1ceb_23 : Rule := ⟨.may, none, some "省人民代表大会全体会议", .none, "通过广播、电视、网络等进行公开转播"⟩
theorem rule_c378060d1ceb_23 (e : Evidence) :
    review check_c378060d1ceb_23 e = .allowed ↔ established check_c378060d1ceb_23 e :=
  established_iff check_c378060d1ceb_23 e
example : tests check_c378060d1ceb_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第十三条（节选）　原前置许可实质审批事项不变且在有效期内的，可以先办理变更登记，再办理相关许可的变更。
许可条件与完整事项
-/
def check_fd3f4ddfd8a6_13 : Rule := ⟨.may, some "原前置许可实质审批事项不变且在有效期内的", none, .none, "先办理变更登记，再办理相关许可的变更"⟩
theorem rule_fd3f4ddfd8a6_13 (e : Evidence) :
    review check_fd3f4ddfd8a6_13 e = .allowed ↔ established check_fd3f4ddfd8a6_13 e :=
  established_iff check_fd3f4ddfd8a6_13 e
example : tests check_fd3f4ddfd8a6_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第九十一条（节选）　各级人民政府及有关部门可以根据需要，建立优化营商环境咨询委员会以及优化营商环境监督员、观察员、体验官等制度，组织市场主体经营者、人大代表、政协委员、专家学者、新闻媒体记者等对营商环境进行监督。
许可条件与完整事项
-/
def check_fd3f4ddfd8a6_91 : Rule := ⟨.may, none, some "各级人民政府及有关部门", .none, "根据需要，建立优化营商环境咨询委员会以及优化营商环境监督员、观察员、体验官等制度，组织市场主体经营者、人大代表、政协委员、专家学者、新闻媒体记者等对营商环境进行监督"⟩
theorem rule_fd3f4ddfd8a6_91 (e : Evidence) :
    review check_fd3f4ddfd8a6_91 e = .allowed ↔ established check_fd3f4ddfd8a6_91 e :=
  established_iff check_fd3f4ddfd8a6_91 e
example : tests check_fd3f4ddfd8a6_91 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第十条（节选）　省、设区的市人民政府散装水泥主管部门可以根据本行政区域国民经济和社会发展规划、国土空间规划，会同发展改革、住房城乡建设、自然资源、生态环境等部门，按照统一规划、合理布局、方便需求、鼓励竞争、有利环保的原则，编制散装水泥、预拌混凝土和预拌砂浆发展规划。
许可条件与依据
-/
def check_dfafabc849dc_10 : Rule := ⟨.may, none, some "省、设区的市人民政府散装水泥主管部门", .basis "根据本行政区域国民经济和社会发展规划、国土空间规划", "会同发展改革、住房城乡建设、自然资源、生态环境等部门，按照统一规划、合理布局、方便需求、鼓励竞争、有利环保的原则，编制散装水泥、预拌混凝土和预拌砂浆发展规划"⟩
theorem rule_dfafabc849dc_10 (e : Evidence) :
    review check_dfafabc849dc_10 e = .allowed ↔ established check_dfafabc849dc_10 e :=
  established_iff check_dfafabc849dc_10 e
example : tests check_dfafabc849dc_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第二十五条（节选）　县级以上人民政府可以通过政府首购、订购等非招标采购方式，采购新产品、新技术、新服务，支持科技成果转化。
许可条件与方式
-/
def check_5ba7229fe39b_25 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过政府首购、订购等非招标采购方式", "采购新产品、新技术、新服务，支持科技成果转化"⟩
theorem rule_5ba7229fe39b_25 (e : Evidence) :
    review check_5ba7229fe39b_25 e = .allowed ↔ established check_5ba7229fe39b_25 e :=
  established_iff check_5ba7229fe39b_25 e
example : tests check_5ba7229fe39b_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第三十二条（节选）　县级以上人民政府可以从研究开发机构、高等院校、职业技术学校等单位中选派科技特派员，为农业科技创新、农村科技创业、农业技术推广提供指导和服务，开展农村科技创业，加快科技成果转化、推广和产业化。
许可条件与完整事项
-/
def check_5ba7229fe39b_32 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "从研究开发机构、高等院校、职业技术学校等单位中选派科技特派员，为农业科技创新、农村科技创业、农业技术推广提供指导和服务，开展农村科技创业，加快科技成果转化、推广和产业化"⟩
theorem rule_5ba7229fe39b_32 (e : Evidence) :
    review check_5ba7229fe39b_32 e = .allowed ↔ established check_5ba7229fe39b_32 e :=
  established_iff check_5ba7229fe39b_32 e
example : tests check_5ba7229fe39b_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第十一条（节选）　本省有关行政机关可以就示范区规划统筹、标准统一、项目合作、设施共建、平台互通、信息共享等事项，与上海市、江苏省有关行政机关签署相关合作协议。
许可条件与完整事项
-/
def check_e6b96dfa6709_11 : Rule := ⟨.may, none, some "本省有关行政机关", .none, "就示范区规划统筹、标准统一、项目合作、设施共建、平台互通、信息共享等事项，与上海市、江苏省有关行政机关签署相关合作协议"⟩
theorem rule_e6b96dfa6709_11 (e : Evidence) :
    review check_e6b96dfa6709_11 e = .allowed ↔ established check_e6b96dfa6709_11 e :=
  established_iff check_e6b96dfa6709_11 e
example : tests check_e6b96dfa6709_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第十二条（节选）　本省有关行政机关可以与上海市、江苏省有关行政机关建立区域合作机制，根据需要对示范区内开发建设、生态环境保护、市场监督管理、城市管理、渔业渔政等方面的事项进行协同管理。
许可条件与完整事项
-/
def check_e6b96dfa6709_12 : Rule := ⟨.may, none, some "本省有关行政机关", .none, "与上海市、江苏省有关行政机关建立区域合作机制，根据需要对示范区内开发建设、生态环境保护、市场监督管理、城市管理、渔业渔政等方面的事项进行协同管理"⟩
theorem rule_e6b96dfa6709_12 (e : Evidence) :
    review check_e6b96dfa6709_12 e = .allowed ↔ established check_e6b96dfa6709_12 e :=
  established_iff check_e6b96dfa6709_12 e
example : tests check_e6b96dfa6709_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第五十八条（节选）　嘉善县人民政府及其有关部门可以根据示范区一体化高质量发展的需要，在法定范围内对相关行政裁量权基准适用的条件、种类、幅度、时限等予以合理细化量化。
许可条件与依据
-/
def check_e6b96dfa6709_58 : Rule := ⟨.may, none, some "嘉善县人民政府及其有关部门", .basis "根据示范区一体化高质量发展的需要", "在法定范围内对相关行政裁量权基准适用的条件、种类、幅度、时限等予以合理细化量化"⟩
theorem rule_e6b96dfa6709_58 (e : Evidence) :
    review check_e6b96dfa6709_58 e = .allowed ↔ established check_e6b96dfa6709_58 e :=
  established_iff check_e6b96dfa6709_58 e
example : tests check_e6b96dfa6709_58 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第十七条（节选）　省、设区的市商事登记主管部门可以会同有关部门根据国家编制的目录，制定补充目录，并向社会公布。
许可条件与完整事项
-/
def check_75335300d542_17 : Rule := ⟨.may, none, some "省、设区的市商事登记主管部门", .none, "会同有关部门根据国家编制的目录，制定补充目录，并向社会公布"⟩
theorem rule_75335300d542_17 (e : Evidence) :
    review check_75335300d542_17 e = .allowed ↔ established check_75335300d542_17 e :=
  established_iff check_75335300d542_17 e
example : tests check_75335300d542_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第二十六条（节选）　向全民健身事业捐赠资金、设施和器材的，可以根据《中华人民共和国公益事业捐赠法》的规定留名纪念，享受有关税收等优惠。
许可条件与完整事项
-/
def check_b7d210d21da6_26 : Rule := ⟨.may, some "向全民健身事业捐赠资金、设施和器材的", none, .none, "根据《中华人民共和国公益事业捐赠法》的规定留名纪念，享受有关税收等优惠"⟩
theorem rule_b7d210d21da6_26 (e : Evidence) :
    review check_b7d210d21da6_26 e = .allowed ↔ established check_b7d210d21da6_26 e :=
  established_iff check_b7d210d21da6_26 e
example : tests check_b7d210d21da6_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第十四条（节选）　县（市、区）、乡（镇）人民政府可以通过购买服务等方式，利用民间文化机构、文化人才，提高乡（镇）、街道基层综合性文化服务中心的服务能力。
许可条件与方式
-/
def check_32640ccc1c9a_14 : Rule := ⟨.may, none, some "县（市、区）、乡（镇）人民政府", .method "通过购买服务等方式", "利用民间文化机构、文化人才，提高乡（镇）、街道基层综合性文化服务中心的服务能力"⟩
theorem rule_32640ccc1c9a_14 (e : Evidence) :
    review check_32640ccc1c9a_14 e = .allowed ↔ established check_32640ccc1c9a_14 e :=
  established_iff check_32640ccc1c9a_14 e
example : tests check_32640ccc1c9a_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第十五条（节选）　设区的市人民政府可以结合本地实际，确定高于省人民政府规定标准的本行政区域的具体标准。
许可条件与依据
-/
def check_27f7e175cdb4_15 : Rule := ⟨.may, none, some "设区的市人民政府", .basis "结合本地实际", "确定高于省人民政府规定标准的本行政区域的具体标准"⟩
theorem rule_27f7e175cdb4_15 (e : Evidence) :
    review check_27f7e175cdb4_15 e = .allowed ↔ established check_27f7e175cdb4_15 e :=
  established_iff check_27f7e175cdb4_15 e
example : tests check_27f7e175cdb4_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第二十条（节选）　县级以上人民政府司法行政部门可以会同工商业联合会、有关协会等单位，组织律师事务所、公证机构、基层法律服务所等法律服务机构为有需求的市场主体提供法治体检、合规辅导等服务，帮助市场主体完善内部治理结构、健全管理制度、防范法律风险。
许可条件与完整事项
-/
def check_27f7e175cdb4_20 : Rule := ⟨.may, none, some "县级以上人民政府司法行政部门", .none, "会同工商业联合会、有关协会等单位，组织律师事务所、公证机构、基层法律服务所等法律服务机构为有需求的市场主体提供法治体检、合规辅导等服务，帮助市场主体完善内部治理结构、健全管理制度、防范法律风险"⟩
theorem rule_27f7e175cdb4_20 (e : Evidence) :
    review check_27f7e175cdb4_20 e = .allowed ↔ established check_27f7e175cdb4_20 e :=
  established_iff check_27f7e175cdb4_20 e
example : tests check_27f7e175cdb4_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第三十九条（节选）　省司法行政部门可以根据平台建设、服务供给、服务质效、群众满意度等情况，对设区的市、县（市、区）开展公共法律服务指数评价。
许可条件与依据
-/
def check_27f7e175cdb4_39 : Rule := ⟨.may, none, some "省司法行政部门", .basis "根据平台建设、服务供给、服务质效、群众满意度等情况", "对设区的市、县（市、区）开展公共法律服务指数评价"⟩
theorem rule_27f7e175cdb4_39 (e : Evidence) :
    review check_27f7e175cdb4_39 e = .allowed ↔ established check_27f7e175cdb4_39 e :=
  established_iff check_27f7e175cdb4_39 e
example : tests check_27f7e175cdb4_39 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第三十八条（节选）　农业机械服务组织可以根据农民和农业生产经营组织的需要，提供农业机械示范推广、实用技术培训、维修、信息、中介等社会化服务。
许可条件与依据
-/
def check_a49a5e793ab8_38 : Rule := ⟨.may, none, some "农业机械服务组织", .basis "根据农民和农业生产经营组织的需要", "提供农业机械示范推广、实用技术培训、维修、信息、中介等社会化服务"⟩
theorem rule_a49a5e793ab8_38 (e : Evidence) :
    review check_a49a5e793ab8_38 e = .allowed ↔ established check_a49a5e793ab8_38 e :=
  established_iff check_a49a5e793ab8_38 e
example : tests check_a49a5e793ab8_38 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第三十九条（节选）　县级以上人民政府可以通过政府购买服务的方式，支持农事服务组织、农业机械服务组织提供普惠性农业机械作业和维修等服务。
许可条件与方式
-/
def check_a49a5e793ab8_39 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过政府购买服务的方式", "支持农事服务组织、农业机械服务组织提供普惠性农业机械作业和维修等服务"⟩
theorem rule_a49a5e793ab8_39 (e : Evidence) :
    review check_a49a5e793ab8_39 e = .allowed ↔ established check_a49a5e793ab8_39 e :=
  established_iff check_a49a5e793ab8_39 e
example : tests check_a49a5e793ab8_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第二十六条（节选）　村集体经济组织可以通过股份合作形式，明确其成员对农村集体资产股份占有和收益分配权利。
许可条件与方式
-/
def check_5d5bd3105c82_26 : Rule := ⟨.may, none, some "村集体经济组织", .method "通过股份合作形式", "明确其成员对农村集体资产股份占有和收益分配权利"⟩
theorem rule_5d5bd3105c82_26 (e : Evidence) :
    review check_5d5bd3105c82_26 e = .allowed ↔ established check_5d5bd3105c82_26 e :=
  established_iff check_5d5bd3105c82_26 e
example : tests check_5d5bd3105c82_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第十九条（节选）　华侨学生可以按照国家和省有关规定报考本省联合招收华侨、香港和澳门特别行政区、台湾地区学生的普通高等学校。
许可条件与完整事项
-/
def check_eeb3a9097f59_19 : Rule := ⟨.may, none, some "华侨学生", .none, "按照国家和省有关规定报考本省联合招收华侨、香港和澳门特别行政区、台湾地区学生的普通高等学校"⟩
theorem rule_eeb3a9097f59_19 (e : Evidence) :
    review check_eeb3a9097f59_19 e = .allowed ↔ established check_eeb3a9097f59_19 e :=
  established_iff check_eeb3a9097f59_19 e
example : tests check_eeb3a9097f59_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第二十三条（节选）　华侨在本省灵活就业的，可以凭本人的护照，按照国家和省有关规定参加社会保险。
许可条件与完整事项
-/
def check_eeb3a9097f59_23 : Rule := ⟨.may, some "华侨在本省灵活就业的", none, .none, "凭本人的护照，按照国家和省有关规定参加社会保险"⟩
theorem rule_eeb3a9097f59_23 (e : Evidence) :
    review check_eeb3a9097f59_23 e = .allowed ↔ established check_eeb3a9097f59_23 e :=
  established_iff check_eeb3a9097f59_23 e
example : tests check_eeb3a9097f59_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第四十条（节选）　选民居住比较集中的，可以召开选举大会，进行选举；
许可条件与完整事项
-/
def check_9ec180083ac7_40 : Rule := ⟨.may, some "选民居住比较集中的", none, .none, "召开选举大会，进行选举"⟩
theorem rule_9ec180083ac7_40 (e : Evidence) :
    review check_9ec180083ac7_40 e = .allowed ↔ established check_9ec180083ac7_40 e :=
  established_iff check_9ec180083ac7_40 e
example : tests check_9ec180083ac7_40 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第五十四条（节选）　选民有权罢免自己选出的代表。
行使条件与完整事项
-/
def check_9ec180083ac7_54 : Rule := ⟨.right, none, some "选民", .none, "罢免自己选出的代表"⟩
theorem rule_9ec180083ac7_54 (e : Evidence) :
    review check_9ec180083ac7_54 e = .entitled ↔ established check_9ec180083ac7_54 e :=
  established_iff check_9ec180083ac7_54 e
example : tests check_9ec180083ac7_54 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第三条（节选）　县（市、区）人民政府可以建立本行政区域反不正当竞争工作协调机制，协调处理本行政区域内跨部门反不正当竞争执法等工作。
许可条件与完整事项
-/
def check_72fef06329bb_3 : Rule := ⟨.may, none, some "县（市、区）人民政府", .none, "建立本行政区域反不正当竞争工作协调机制，协调处理本行政区域内跨部门反不正当竞争执法等工作"⟩
theorem rule_72fef06329bb_3 (e : Evidence) :
    review check_72fef06329bb_3 e = .allowed ↔ established check_72fef06329bb_3 e :=
  established_iff check_72fef06329bb_3 e
example : tests check_72fef06329bb_3 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第六条（节选）　台湾同胞在本省投资的，可以根据国家和省有关规定，享受本省扶持民营企业和外商投资企业经营发展的有关待遇。
许可条件与依据
-/
def check_68e78f9bb642_6 : Rule := ⟨.may, some "台湾同胞在本省投资的", none, .basis "根据国家和省有关规定", "享受本省扶持民营企业和外商投资企业经营发展的有关待遇"⟩
theorem rule_68e78f9bb642_6 (e : Evidence) :
    review check_68e78f9bb642_6 e = .allowed ↔ established check_68e78f9bb642_6 e :=
  established_iff check_68e78f9bb642_6 e
example : tests check_68e78f9bb642_6 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第二十八条（节选）　台湾事务主管部门可以通过聘请法律顾问、设立公职律师等，加强台湾同胞投资的法律宣传与咨询、投诉受理和纠纷解决等工作。
许可条件与完整事项
-/
def check_68e78f9bb642_28 : Rule := ⟨.may, none, some "台湾事务主管部门", .none, "通过聘请法律顾问、设立公职律师等，加强台湾同胞投资的法律宣传与咨询、投诉受理和纠纷解决等工作"⟩
theorem rule_68e78f9bb642_28 (e : Evidence) :
    review check_68e78f9bb642_28 e = .allowed ↔ established check_68e78f9bb642_28 e :=
  established_iff check_68e78f9bb642_28 e
example : tests check_68e78f9bb642_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第十七条（节选）　司法鉴定机构可以根据省有关规定，聘任专职司法鉴定人助理，从事司法鉴定辅助业务。
许可条件与依据
-/
def check_e4ea9ff0f7c0_17 : Rule := ⟨.may, none, some "司法鉴定机构", .basis "根据省有关规定", "聘任专职司法鉴定人助理，从事司法鉴定辅助业务"⟩
theorem rule_e4ea9ff0f7c0_17 (e : Evidence) :
    review check_e4ea9ff0f7c0_17 e = .allowed ↔ established check_e4ea9ff0f7c0_17 e :=
  established_iff check_e4ea9ff0f7c0_17 e
example : tests check_e4ea9ff0f7c0_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第十三条（节选）　省、设区的市人民代表大会常务委员会可以与下级人民代表大会常务委员会，就同一专项工作，在各自职权范围内联动听取和审议专项工作报告。
许可条件与完整事项
-/
def check_7dd7269b174e_13 : Rule := ⟨.may, none, some "省、设区的市人民代表大会常务委员会", .none, "与下级人民代表大会常务委员会，就同一专项工作，在各自职权范围内联动听取和审议专项工作报告"⟩
theorem rule_7dd7269b174e_13 (e : Evidence) :
    review check_7dd7269b174e_13 e = .allowed ↔ established check_7dd7269b174e_13 e :=
  established_iff check_7dd7269b174e_13 e
example : tests check_7dd7269b174e_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第三十条（节选）　省、设区的市人民代表大会常务委员会根据需要，可以与下级人民代表大会常务委员会联动开展执法检查。
许可条件与完整事项
-/
def check_7dd7269b174e_30 : Rule := ⟨.may, some "省、设区的市人民代表大会常务委员会根据需要", none, .none, "与下级人民代表大会常务委员会联动开展执法检查"⟩
theorem rule_7dd7269b174e_30 (e : Evidence) :
    review check_7dd7269b174e_30 e = .allowed ↔ established check_7dd7269b174e_30 e :=
  established_iff check_7dd7269b174e_30 e
example : tests check_7dd7269b174e_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第三十二条（节选）　执法检查组根据工作需要，可以邀请专家学者提供专业咨询意见，协助执法检查工作。
许可条件与完整事项
-/
def check_7dd7269b174e_32 : Rule := ⟨.may, some "执法检查组根据工作需要", none, .none, "邀请专家学者提供专业咨询意见，协助执法检查工作"⟩
theorem rule_7dd7269b174e_32 (e : Evidence) :
    review check_7dd7269b174e_32 e = .allowed ↔ established check_7dd7269b174e_32 e :=
  established_iff check_7dd7269b174e_32 e
example : tests check_7dd7269b174e_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第二十一条（节选）　设区的市、县（市、区）人民代表大会常务委员会可以根据本规定，结合本地实际作出具体规定。
许可条件与完整事项
-/
def check_3c66e5e410a9_21 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民代表大会常务委员会", .none, "根据本规定，结合本地实际作出具体规定"⟩
theorem rule_3c66e5e410a9_21 (e : Evidence) :
    review check_3c66e5e410a9_21 e = .allowed ↔ established check_3c66e5e410a9_21 e :=
  established_iff check_3c66e5e410a9_21 e
example : tests check_3c66e5e410a9_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第十四条（节选）　县（市、区）人民政府可以决定以若干相邻乡镇为范围组织编制乡镇国土空间总体规划，经本级人民代表大会常务委员会审议后，报省人民政府授权的设区的市人民政府批准。
许可条件与完整事项
-/
def check_60cad60d0f0b_14 : Rule := ⟨.may, none, some "县（市、区）人民政府", .none, "决定以若干相邻乡镇为范围组织编制乡镇国土空间总体规划，经本级人民代表大会常务委员会审议后，报省人民政府授权的设区的市人民政府批准"⟩
theorem rule_60cad60d0f0b_14 (e : Evidence) :
    review check_60cad60d0f0b_14 e = .allowed ↔ established check_60cad60d0f0b_14 e :=
  established_iff check_60cad60d0f0b_14 e
example : tests check_60cad60d0f0b_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第八条（节选）　景宁畲族自治县人民代表大会有权依照《中华人民共和国立法法》《中华人民共和国民族区域自治法》的规定，制定自治条例和单行条例，报省人民代表大会常务委员会批准后生效。
行使条件与依据
-/
def check_c36d7bfedabb_8 : Rule := ⟨.right, none, some "景宁畲族自治县人民代表大会", .basis "依照《中华人民共和国立法法》《中华人民共和国民族区域自治法》的规定", "制定自治条例和单行条例，报省人民代表大会常务委员会批准后生效"⟩
theorem rule_c36d7bfedabb_8 (e : Evidence) :
    review check_c36d7bfedabb_8 e = .entitled ↔ established check_c36d7bfedabb_8 e :=
  established_iff check_c36d7bfedabb_8 e
example : tests check_c36d7bfedabb_8 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第三十三条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_c36d7bfedabb_33 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_c36d7bfedabb_33 (e : Evidence) :
    review check_c36d7bfedabb_33 e = .allowed ↔ established check_c36d7bfedabb_33 e :=
  established_iff check_c36d7bfedabb_33 e
example : tests check_c36d7bfedabb_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第七十四条（节选）　主任会议可以建议设区的市人民代表大会常务委员会撤回报请批准的地方性法规。
许可条件与完整事项
-/
def check_c36d7bfedabb_74 : Rule := ⟨.may, none, some "主任会议", .none, "建议设区的市人民代表大会常务委员会撤回报请批准的地方性法规"⟩
theorem rule_c36d7bfedabb_74 (e : Evidence) :
    review check_c36d7bfedabb_74 e = .allowed ↔ established check_c36d7bfedabb_74 e :=
  established_iff check_c36d7bfedabb_74 e
example : tests check_c36d7bfedabb_74 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第十三条（节选）　地方金融组织可以在依法合规、风险可控的前提下，开展业务创新。
许可条件与完整事项
-/
def check_2aa226d2ee0f_13 : Rule := ⟨.may, none, some "地方金融组织", .none, "在依法合规、风险可控的前提下，开展业务创新"⟩
theorem rule_2aa226d2ee0f_13 (e : Evidence) :
    review check_2aa226d2ee0f_13 e = .allowed ↔ established check_2aa226d2ee0f_13 e :=
  established_iff check_2aa226d2ee0f_13 e
example : tests check_2aa226d2ee0f_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第十八条（节选）　城市、县人民政府可以制定政策措施，鼓励和引导其他建设项目配置公共环境艺术品。
许可条件与完整事项
-/
def check_13650b78b3d6_18 : Rule := ⟨.may, none, some "城市、县人民政府", .none, "制定政策措施，鼓励和引导其他建设项目配置公共环境艺术品"⟩
theorem rule_13650b78b3d6_18 (e : Evidence) :
    review check_13650b78b3d6_18 e = .allowed ↔ established check_13650b78b3d6_18 e :=
  established_iff check_13650b78b3d6_18 e
example : tests check_13650b78b3d6_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第二十四条（节选）　实施城镇社区更新涉及城中村改造的，可以对建筑密度大、基础设施薄弱、生态环境差的城中村采取拆除新建、整治提升、拆整结合等方式进行改造提升，改善居住环境，消除安全隐患，提高土地利用效率。
许可条件与完整事项
-/
def check_a369c3f6ba6e_24 : Rule := ⟨.may, some "实施城镇社区更新涉及城中村改造的", none, .none, "对建筑密度大、基础设施薄弱、生态环境差的城中村采取拆除新建、整治提升、拆整结合等方式进行改造提升，改善居住环境，消除安全隐患，提高土地利用效率"⟩
theorem rule_a369c3f6ba6e_24 (e : Evidence) :
    review check_a369c3f6ba6e_24 e = .allowed ↔ established check_a369c3f6ba6e_24 e :=
  established_iff check_a369c3f6ba6e_24 e
example : tests check_a369c3f6ba6e_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第三十七条（节选）　各级工会组织有权监督用人单位按照规定缴纳失业保险费，对失业保险基金的收支、管理、使用情况提出意见和建议。
行使条件与完整事项
-/
def check_42b2993ab379_37 : Rule := ⟨.right, none, some "各级工会组织", .none, "监督用人单位按照规定缴纳失业保险费，对失业保险基金的收支、管理、使用情况提出意见和建议"⟩
theorem rule_42b2993ab379_37 (e : Evidence) :
    review check_42b2993ab379_37 e = .entitled ↔ established check_42b2993ab379_37 e :=
  established_iff check_42b2993ab379_37 e
example : tests check_42b2993ab379_37 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第二十五条（节选）　工会可以组织、代表劳动者与用人单位、互联网平台企业等就新就业形态女性劳动者的特殊权益保护开展集体协商。
许可条件与完整事项
-/
def check_a5c2b52a8d2a_25 : Rule := ⟨.may, none, some "工会", .none, "组织、代表劳动者与用人单位、互联网平台企业等就新就业形态女性劳动者的特殊权益保护开展集体协商"⟩
theorem rule_a5c2b52a8d2a_25 (e : Evidence) :
    review check_a5c2b52a8d2a_25 e = .allowed ↔ established check_a5c2b52a8d2a_25 e :=
  established_iff check_a5c2b52a8d2a_25 e
example : tests check_a5c2b52a8d2a_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第四十五条（节选）　负有安全生产监督管理职责的部门可以会同有关协会组织，推动建立相关指导、评价和公开机制，及时通报安全生产服务机构的行政监管和服务评价信息。
许可条件与完整事项
-/
def check_b5167ffa0dff_45 : Rule := ⟨.may, none, some "负有安全生产监督管理职责的部门", .none, "会同有关协会组织，推动建立相关指导、评价和公开机制，及时通报安全生产服务机构的行政监管和服务评价信息"⟩
theorem rule_b5167ffa0dff_45 (e : Evidence) :
    review check_b5167ffa0dff_45 e = .allowed ↔ established check_b5167ffa0dff_45 e :=
  established_iff check_b5167ffa0dff_45 e
example : tests check_b5167ffa0dff_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第二十一条（节选）　银行业金融机构、非银行支付机构为客户提供结算服务时以及与客户业务关系存续期间，有权根据客户银行账户、支付账户历史交易和风险状况变化等情况，按照规定动态调整客户风险等级，相应采取降低非柜面支付限额、暂停非柜面业务等风险管理措施。
行使条件与依据
-/
def check_45d0e196758b_21 : Rule := ⟨.right, some "银行业金融机构、非银行支付机构为客户提供结算服务时以及与客户业务关系存续期间", none, .basis "根据客户银行账户、支付账户历史交易和风险状况变化等情况", "按照规定动态调整客户风险等级，相应采取降低非柜面支付限额、暂停非柜面业务等风险管理措施"⟩
theorem rule_45d0e196758b_21 (e : Evidence) :
    review check_45d0e196758b_21 e = .entitled ↔ established check_45d0e196758b_21 e :=
  established_iff check_45d0e196758b_21 e
example : tests check_45d0e196758b_21 =
    [.entitled, .outside, .outside, .outside, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第三十四条（节选）　情况紧急时，有权要求立即停止作业，从危险区撤出作业人员。
行使条件与完整事项
-/
def check_faaa796157c7_34 : Rule := ⟨.right, some "情况紧急时", none, .none, "要求立即停止作业，从危险区撤出作业人员"⟩
theorem rule_faaa796157c7_34 (e : Evidence) :
    review check_faaa796157c7_34 e = .entitled ↔ established check_faaa796157c7_34 e :=
  established_iff check_faaa796157c7_34 e
example : tests check_faaa796157c7_34 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第二十一条（节选）　设区的市人民政府可以根据道路交通状况，限定一定区域，对人力三轮车、摩托车实行总量控制。
许可条件与依据
-/
def check_8466f6c8c5a3_21 : Rule := ⟨.may, none, some "设区的市人民政府", .basis "根据道路交通状况", "限定一定区域，对人力三轮车、摩托车实行总量控制"⟩
theorem rule_8466f6c8c5a3_21 (e : Evidence) :
    review check_8466f6c8c5a3_21 e = .allowed ↔ established check_8466f6c8c5a3_21 e :=
  established_iff check_8466f6c8c5a3_21 e
example : tests check_8466f6c8c5a3_21 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第四十条（节选）　非机动车、行人遇本道被占用无法正常通行时，可以在受阻路段借用相邻车道通行，并在通过被占用路段后迅速返回本道。
许可条件与完整事项
-/
def check_8466f6c8c5a3_40 : Rule := ⟨.may, some "非机动车、行人遇本道被占用无法正常通行时", none, .none, "在受阻路段借用相邻车道通行，并在通过被占用路段后迅速返回本道"⟩
theorem rule_8466f6c8c5a3_40 (e : Evidence) :
    review check_8466f6c8c5a3_40 e = .allowed ↔ established check_8466f6c8c5a3_40 e :=
  established_iff check_8466f6c8c5a3_40 e
example : tests check_8466f6c8c5a3_40 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第十条（节选）　审计机关可以依法对预算管理，国有资源、国有资产管理、配置、使用，政府性基金征收、使用、管理等与财政收支有关的特定事项进行专项审计调查。
许可条件与完整事项
-/
def check_0c47ceb99515_10 : Rule := ⟨.may, none, some "审计机关", .none, "依法对预算管理，国有资源、国有资产管理、配置、使用，政府性基金征收、使用、管理等与财政收支有关的特定事项进行专项审计调查"⟩
theorem rule_0c47ceb99515_10 (e : Evidence) :
    review check_0c47ceb99515_10 e = .allowed ↔ established check_0c47ceb99515_10 e :=
  established_iff check_0c47ceb99515_10 e
example : tests check_0c47ceb99515_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第十九条（节选）　审计机关有权要求被审计单位依照法律、法规和审计机关规定的期限以及有关要求，提供审计所需的财务、会计资料以及与财政收支、财务收支有关的业务、管理等资料，包括电子数据和有关文档。
行使条件与完整事项
-/
def check_0c47ceb99515_19 : Rule := ⟨.right, none, some "审计机关", .none, "要求被审计单位依照法律、法规和审计机关规定的期限以及有关要求，提供审计所需的财务、会计资料以及与财政收支、财务收支有关的业务、管理等资料，包括电子数据和有关文档"⟩
theorem rule_0c47ceb99515_19 (e : Evidence) :
    review check_0c47ceb99515_19 e = .entitled ↔ established check_0c47ceb99515_19 e :=
  established_iff check_0c47ceb99515_19 e
example : tests check_0c47ceb99515_19 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第五十二条（节选）　被审计单位可以根据工作需要，通过招标投标等方式，委托符合规定条件的社会审计机构开展内部审计工作。
许可条件与依据
-/
def check_0c47ceb99515_52 : Rule := ⟨.may, none, some "被审计单位", .basis "根据工作需要", "通过招标投标等方式，委托符合规定条件的社会审计机构开展内部审计工作"⟩
theorem rule_0c47ceb99515_52 (e : Evidence) :
    review check_0c47ceb99515_52 e = .allowed ↔ established check_0c47ceb99515_52 e :=
  established_iff check_0c47ceb99515_52 e
example : tests check_0c47ceb99515_52 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第三十七条（节选）　省人民政府可以比照西部大开发有关政策，对自治县经济社会发展予以扶持。
许可条件与完整事项
-/
def check_adda88e9c657_37 : Rule := ⟨.may, none, some "省人民政府", .none, "比照西部大开发有关政策，对自治县经济社会发展予以扶持"⟩
theorem rule_adda88e9c657_37 (e : Evidence) :
    review check_adda88e9c657_37 e = .allowed ↔ established check_adda88e9c657_37 e :=
  established_iff check_adda88e9c657_37 e
example : tests check_adda88e9c657_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第七条（节选）　行业协会、商会等社会组织可以向各级人民政府及有关部门反映本行业在招聘用工、职业培训、稳定岗位等方面的需求和信息，并根据需要为用人单位提供有关就业服务。
许可条件与完整事项
-/
def check_14fe127ce9b8_7 : Rule := ⟨.may, none, some "行业协会、商会等社会组织", .none, "向各级人民政府及有关部门反映本行业在招聘用工、职业培训、稳定岗位等方面的需求和信息，并根据需要为用人单位提供有关就业服务"⟩
theorem rule_14fe127ce9b8_7 (e : Evidence) :
    review check_14fe127ce9b8_7 e = .allowed ↔ established check_14fe127ce9b8_7 e :=
  established_iff check_14fe127ce9b8_7 e
example : tests check_14fe127ce9b8_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第十九条（节选）　设区的市劳动能力鉴定委员会根据工作需要，可以委托县（市、区）社会保险行政部门组织开展劳动能力和与劳动能力相关事项鉴定工作。
许可条件与完整事项
-/
def check_01e6c2befb13_19 : Rule := ⟨.may, some "设区的市劳动能力鉴定委员会根据工作需要", none, .none, "委托县（市、区）社会保险行政部门组织开展劳动能力和与劳动能力相关事项鉴定工作"⟩
theorem rule_01e6c2befb13_19 (e : Evidence) :
    review check_01e6c2befb13_19 e = .allowed ↔ established check_01e6c2befb13_19 e :=
  established_iff check_01e6c2befb13_19 e
example : tests check_01e6c2befb13_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第二十三条（节选）　业主与被监理单位因工程建设发生争议的，可以由监理单位进行协调。
许可条件与完整事项
-/
def check_7de2d199d388_23 : Rule := ⟨.may, some "业主与被监理单位因工程建设发生争议的", none, .none, "由监理单位进行协调"⟩
theorem rule_7de2d199d388_23 (e : Evidence) :
    review check_7de2d199d388_23 e = .allowed ↔ established check_7de2d199d388_23 e :=
  established_iff check_7de2d199d388_23 e
example : tests check_7de2d199d388_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第二十二条（节选）　民政部门可以会同有关部门和单位制定并实施对志愿服务组织负责人和志愿者的培训计划，组织开展相关法律法规、专门知识和技能等免费培训。
许可条件与完整事项
-/
def check_9333a2f21fd9_22 : Rule := ⟨.may, none, some "民政部门", .none, "会同有关部门和单位制定并实施对志愿服务组织负责人和志愿者的培训计划，组织开展相关法律法规、专门知识和技能等免费培训"⟩
theorem rule_9333a2f21fd9_22 (e : Evidence) :
    review check_9333a2f21fd9_22 e = .allowed ↔ established check_9333a2f21fd9_22 e :=
  established_iff check_9333a2f21fd9_22 e
example : tests check_9333a2f21fd9_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第五十条（节选）　政府采购的采购人经依法批准，可以通过非公开招标方式，采购达到公开招标限额标准的首台（套）装备、首批次产品、首版次软件，支持数字技术产品和服务的应用推广。
许可条件与方式
-/
def check_8874c67ea657_50 : Rule := ⟨.may, some "政府采购的采购人经依法批准", none, .method "通过非公开招标方式", "采购达到公开招标限额标准的首台（套）装备、首批次产品、首版次软件，支持数字技术产品和服务的应用推广"⟩
theorem rule_8874c67ea657_50 (e : Evidence) :
    review check_8874c67ea657_50 e = .allowed ↔ established check_8874c67ea657_50 e :=
  established_iff check_8874c67ea657_50 e
example : tests check_8874c67ea657_50 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第十五条（节选）　有条件的设区的市文物行政部门可以设立文物鉴定组织，受省文物鉴定机构委托，承担相关文物鉴定工作。
许可条件与完整事项
-/
def check_50e39c7537f2_15 : Rule := ⟨.may, none, some "有条件的设区的市文物行政部门", .none, "设立文物鉴定组织，受省文物鉴定机构委托，承担相关文物鉴定工作"⟩
theorem rule_50e39c7537f2_15 (e : Evidence) :
    review check_50e39c7537f2_15 e = .allowed ↔ established check_50e39c7537f2_15 e :=
  established_iff check_50e39c7537f2_15 e
example : tests check_50e39c7537f2_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第二十二条（节选）　根据文物保护需要，可以在文物保护单位的周围划定建设控制地带。
许可条件与完整事项
-/
def check_50e39c7537f2_22 : Rule := ⟨.may, some "根据文物保护需要", none, .none, "在文物保护单位的周围划定建设控制地带"⟩
theorem rule_50e39c7537f2_22 (e : Evidence) :
    review check_50e39c7537f2_22 e = .allowed ↔ established check_50e39c7537f2_22 e :=
  established_iff check_50e39c7537f2_22 e
example : tests check_50e39c7537f2_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第十条（节选）　设区的市人民政府可以根据城市发展规模和大气环境质量状况，采取相应措施合理控制机动车保有量。
许可条件与依据
-/
def check_77ad534b25e0_10 : Rule := ⟨.may, none, some "设区的市人民政府", .basis "根据城市发展规模和大气环境质量状况", "采取相应措施合理控制机动车保有量"⟩
theorem rule_77ad534b25e0_10 (e : Evidence) :
    review check_77ad534b25e0_10 e = .allowed ↔ established check_77ad534b25e0_10 e :=
  established_iff check_77ad534b25e0_10 e
example : tests check_77ad534b25e0_10 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第二十二条（节选）　县级以上人民政府根据机动车排气污染防治工作的需要，可以在城市主要出入口和主要交通干道设置机动车排气污染自动检测系统。
许可条件与完整事项
-/
def check_77ad534b25e0_22 : Rule := ⟨.may, some "县级以上人民政府根据机动车排气污染防治工作的需要", none, .none, "在城市主要出入口和主要交通干道设置机动车排气污染自动检测系统"⟩
theorem rule_77ad534b25e0_22 (e : Evidence) :
    review check_77ad534b25e0_22 e = .allowed ↔ established check_77ad534b25e0_22 e :=
  established_iff check_77ad534b25e0_22 e
example : tests check_77ad534b25e0_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第二十二条（节选）　因文盲和病残等不能填写选票的，可以由村民选举委员会确定的代写员填写。
许可条件与完整事项
-/
def check_0a37f9b61e1a_22 : Rule := ⟨.may, some "因文盲和病残等不能填写选票的", none, .none, "由村民选举委员会确定的代写员填写"⟩
theorem rule_0a37f9b61e1a_22 (e : Evidence) :
    review check_0a37f9b61e1a_22 e = .allowed ↔ established check_0a37f9b61e1a_22 e :=
  established_iff check_0a37f9b61e1a_22 e
example : tests check_0a37f9b61e1a_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第五条（节选）　设区的市、县级人民政府可以根据工作需要，建立标准化协调机制，协调本行政区域标准化工作重大事项。
许可条件与依据
-/
def check_93dc882ded32_5 : Rule := ⟨.may, none, some "设区的市、县级人民政府", .basis "根据工作需要", "建立标准化协调机制，协调本行政区域标准化工作重大事项"⟩
theorem rule_93dc882ded32_5 (e : Evidence) :
    review check_93dc882ded32_5 e = .allowed ↔ established check_93dc882ded32_5 e :=
  established_iff check_93dc882ded32_5 e
example : tests check_93dc882ded32_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第三十八条（节选）　林业行政主管部门可以根据森林资源和火险区划标准等，确定森林消防重点单位。
许可条件与完整事项
-/
def check_d5c92af4539d_38 : Rule := ⟨.may, none, some "林业行政主管部门", .none, "根据森林资源和火险区划标准等，确定森林消防重点单位"⟩
theorem rule_d5c92af4539d_38 (e : Evidence) :
    review check_d5c92af4539d_38 e = .allowed ↔ established check_d5c92af4539d_38 e :=
  established_iff check_d5c92af4539d_38 e
example : tests check_d5c92af4539d_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第四十三条（节选）　县级以上人民政府可以通过购买服务方式，将有关搜救事项交由符合条件的水上搜救社会力量承担。
许可条件与方式
-/
def check_b99909327e05_43 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过购买服务方式", "将有关搜救事项交由符合条件的水上搜救社会力量承担"⟩
theorem rule_b99909327e05_43 (e : Evidence) :
    review check_b99909327e05_43 e = .allowed ↔ established check_b99909327e05_43 e :=
  established_iff check_b99909327e05_43 e
example : tests check_b99909327e05_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第十七条（节选）　县级以上人民政府可以根据管理能力和实际需要，决定本行政区域内国有的水利工程由一个水利工程管理单位进行集中管理。
许可条件与依据
-/
def check_5235ea733c1f_17 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据管理能力和实际需要", "决定本行政区域内国有的水利工程由一个水利工程管理单位进行集中管理"⟩
theorem rule_5235ea733c1f_17 (e : Evidence) :
    review check_5235ea733c1f_17 e = .allowed ↔ established check_5235ea733c1f_17 e :=
  established_iff check_5235ea733c1f_17 e
example : tests check_5235ea733c1f_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第三十条（节选）　省人民政府可以根据水环境质量状况和水污染防治工作的需要，对国家重点水污染物之外的其他水污染物排放实行总量控制。
许可条件与依据
-/
def check_f995474ca4e9_30 : Rule := ⟨.may, none, some "省人民政府", .basis "根据水环境质量状况和水污染防治工作的需要", "对国家重点水污染物之外的其他水污染物排放实行总量控制"⟩
theorem rule_f995474ca4e9_30 (e : Evidence) :
    review check_f995474ca4e9_30 e = .allowed ↔ established check_f995474ca4e9_30 e :=
  established_iff check_f995474ca4e9_30 e
example : tests check_f995474ca4e9_30 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第三十六条（节选）　城镇污水集中处理设施的运营单位发现纳管水质超过纳管标准时，可以采取关闭超标排污单位的纳管设备、阀门等有效措施防止总排口出水水质超标，并及时报告所在地生态环境主管部门和住房城乡建设主管部门。
许可条件与完整事项
-/
def check_f995474ca4e9_36 : Rule := ⟨.may, some "城镇污水集中处理设施的运营单位发现纳管水质超过纳管标准时", none, .none, "采取关闭超标排污单位的纳管设备、阀门等有效措施防止总排口出水水质超标，并及时报告所在地生态环境主管部门和住房城乡建设主管部门"⟩
theorem rule_f995474ca4e9_36 (e : Evidence) :
    review check_f995474ca4e9_36 e = .allowed ↔ established check_f995474ca4e9_36 e :=
  established_iff check_f995474ca4e9_36 e
example : tests check_f995474ca4e9_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第三十八条（节选）　水环境质量因严重干旱等不可抗力原因达不到功能区水质要求时，县级以上人民政府可以根据排污单位水污染物排放情况，对排污单位采取限制生产、停产等强制措施，确保功能区的水环境质量。
许可条件与依据
-/
def check_f995474ca4e9_38 : Rule := ⟨.may, some "水环境质量因严重干旱等不可抗力原因达不到功能区水质要求时", some "县级以上人民政府", .basis "根据排污单位水污染物排放情况", "对排污单位采取限制生产、停产等强制措施，确保功能区的水环境质量"⟩
theorem rule_f995474ca4e9_38 (e : Evidence) :
    review check_f995474ca4e9_38 e = .allowed ↔ established check_f995474ca4e9_38 e :=
  established_iff check_f995474ca4e9_38 e
example : tests check_f995474ca4e9_38 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第三十条（节选）　设区的市、县（市、区）水行政主管部门可以根据河湖砂石资源情况，会同自然资源、交通运输等部门编制采砂规划，报本级人民政府同意后实施。
许可条件与依据
-/
def check_0f4c5c2f849f_30 : Rule := ⟨.may, none, some "设区的市、县（市、区）水行政主管部门", .basis "根据河湖砂石资源情况", "会同自然资源、交通运输等部门编制采砂规划，报本级人民政府同意后实施"⟩
theorem rule_0f4c5c2f849f_30 (e : Evidence) :
    review check_0f4c5c2f849f_30 e = .allowed ↔ established check_0f4c5c2f849f_30 e :=
  established_iff check_0f4c5c2f849f_30 e
example : tests check_0f4c5c2f849f_30 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第十条（节选）　县级以上人民政府可以按照特许经营方式依法确定港口设施的建设经营单位，并与其签订特许经营协议，明确港口设施的建设要求、经营期限、维护责任、期限届满后设施的处理以及公共服务义务、保证措施、违约责任等事项。
许可条件与完整事项
-/
def check_8c2858cb0fb8_10 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "按照特许经营方式依法确定港口设施的建设经营单位，并与其签订特许经营协议，明确港口设施的建设要求、经营期限、维护责任、期限届满后设施的处理以及公共服务义务、保证措施、违约责任等事项"⟩
theorem rule_8c2858cb0fb8_10 (e : Evidence) :
    review check_8c2858cb0fb8_10 e = .allowed ↔ established check_8c2858cb0fb8_10 e :=
  established_iff check_8c2858cb0fb8_10 e
example : tests check_8c2858cb0fb8_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第三十三条（节选）　物业服务人可以根据业主的委托提供物业服务合同约定以外的服务项目，服务报酬由双方协商确定。
许可条件与完整事项
-/
def check_5c9164b4ade8_33 : Rule := ⟨.may, none, some "物业服务人", .none, "根据业主的委托提供物业服务合同约定以外的服务项目，服务报酬由双方协商确定"⟩
theorem rule_5c9164b4ade8_33 (e : Evidence) :
    review check_5c9164b4ade8_33 e = .allowed ↔ established check_5c9164b4ade8_33 e :=
  established_iff check_5c9164b4ade8_33 e
example : tests check_5c9164b4ade8_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第九条（节选）　县级以上人民政府电力管理部门可以根据全省电力发展规划，组织编制电力设施空间布局专项规划，经同级自然资源主管部门审查后，报本级人民政府批准。
许可条件与依据
-/
def check_db3c70e51283_9 : Rule := ⟨.may, none, some "县级以上人民政府电力管理部门", .basis "根据全省电力发展规划", "组织编制电力设施空间布局专项规划，经同级自然资源主管部门审查后，报本级人民政府批准"⟩
theorem rule_db3c70e51283_9 (e : Evidence) :
    review check_db3c70e51283_9 e = .allowed ↔ established check_db3c70e51283_9 e :=
  established_iff check_db3c70e51283_9 e
example : tests check_db3c70e51283_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第三十一条（节选）　分布式光伏发电、分散式风能发电等电力生产企业可以与周边用户按照规定直接交易，具体办法由省电力管理部门制定，报省人民政府批准。
许可条件与完整事项
-/
def check_db3c70e51283_31 : Rule := ⟨.may, none, some "分布式光伏发电、分散式风能发电等电力生产企业", .none, "与周边用户按照规定直接交易，具体办法由省电力管理部门制定，报省人民政府批准"⟩
theorem rule_db3c70e51283_31 (e : Evidence) :
    review check_db3c70e51283_31 e = .allowed ↔ established check_db3c70e51283_31 e :=
  established_iff check_db3c70e51283_31 e
example : tests check_db3c70e51283_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第二十七条（节选）　县级以上人民政府可以根据经济社会发展情况和本地实际，增加教育救助的具体措施。
许可条件与依据
-/
def check_f99aa438d81a_27 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据经济社会发展情况和本地实际", "增加教育救助的具体措施"⟩
theorem rule_f99aa438d81a_27 (e : Evidence) :
    review check_f99aa438d81a_27 e = .allowed ↔ established check_f99aa438d81a_27 e :=
  established_iff check_f99aa438d81a_27 e
example : tests check_f99aa438d81a_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第六十二条（节选）　县级以上人民政府可以根据本地实际，对持有浙江省居住证的人员提供相关社会救助。
许可条件与依据
-/
def check_f99aa438d81a_62 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据本地实际", "对持有浙江省居住证的人员提供相关社会救助"⟩
theorem rule_f99aa438d81a_62 (e : Evidence) :
    review check_f99aa438d81a_62 e = .allowed ↔ established check_f99aa438d81a_62 e :=
  established_iff check_f99aa438d81a_62 e
example : tests check_f99aa438d81a_62 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第四十四条（节选）　各级人民政府以及有关部门可以通过委托、购买服务等方式，引导、培育社会组织和社会工作者开展禁毒宣传教育、工作培训、戒毒康复指导等专业服务。
许可条件与方式
-/
def check_45cded9256a2_44 : Rule := ⟨.may, none, some "各级人民政府以及有关部门", .method "通过委托、购买服务等方式", "引导、培育社会组织和社会工作者开展禁毒宣传教育、工作培训、戒毒康复指导等专业服务"⟩
theorem rule_45cded9256a2_44 (e : Evidence) :
    review check_45cded9256a2_44 e = .allowed ↔ established check_45cded9256a2_44 e :=
  established_iff check_45cded9256a2_44 e
example : tests check_45cded9256a2_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第三十六条（节选）　村（居）民委员会可以通过举办科普讲座和设立科普画廊、科普宣传栏、科普活动室等方式，开展生态环境保护、能源资源节约、绿色生产、防灾减灾救灾、卫生健康、移风易俗等方面的科普活动。
许可条件与方式
-/
def check_3d9c7892e2ec_36 : Rule := ⟨.may, none, some "村（居）民委员会", .method "通过举办科普讲座和设立科普画廊、科普宣传栏、科普活动室等方式", "开展生态环境保护、能源资源节约、绿色生产、防灾减灾救灾、卫生健康、移风易俗等方面的科普活动"⟩
theorem rule_3d9c7892e2ec_36 (e : Evidence) :
    review check_3d9c7892e2ec_36 e = .allowed ↔ established check_3d9c7892e2ec_36 e :=
  established_iff check_3d9c7892e2ec_36 e
example : tests check_3d9c7892e2ec_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第三十二条（节选）　地方储备粮承储企业可以利用现有仓储设施和技术，按照国家有关规定提供粮食加工、仓储保管和粮食配送等服务。
许可条件与完整事项
-/
def check_eb63b04da706_32 : Rule := ⟨.may, none, some "地方储备粮承储企业", .none, "利用现有仓储设施和技术，按照国家有关规定提供粮食加工、仓储保管和粮食配送等服务"⟩
theorem rule_eb63b04da706_32 (e : Evidence) :
    review check_eb63b04da706_32 e = .allowed ↔ established check_eb63b04da706_32 e :=
  established_iff check_eb63b04da706_32 e
example : tests check_eb63b04da706_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第三十四条（节选）　具备条件的，可以发展粮食产业园区，构建粮食加工转化产业体系。
许可条件与完整事项
-/
def check_eb63b04da706_34 : Rule := ⟨.may, some "具备条件的", none, .none, "发展粮食产业园区，构建粮食加工转化产业体系"⟩
theorem rule_eb63b04da706_34 (e : Evidence) :
    review check_eb63b04da706_34 e = .allowed ↔ established check_eb63b04da706_34 e :=
  established_iff check_eb63b04da706_34 e
example : tests check_eb63b04da706_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第七条（节选）　乡镇（街道）、村（社区）和学校、医疗卫生机构、企业等单位以及其他组织根据需要，可以依照中国红十字会章程建立红十字会基层组织。
许可条件与完整事项
-/
def check_2f95ac4c9517_7 : Rule := ⟨.may, some "乡镇（街道）、村（社区）和学校、医疗卫生机构、企业等单位以及其他组织根据需要", none, .none, "依照中国红十字会章程建立红十字会基层组织"⟩
theorem rule_2f95ac4c9517_7 (e : Evidence) :
    review check_2f95ac4c9517_7 e = .allowed ↔ established check_2f95ac4c9517_7 e :=
  established_iff check_2f95ac4c9517_7 e
example : tests check_2f95ac4c9517_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省统计工作监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1
原文节选
第十三条（节选）　县级以上人民政府各部门根据统计工作监督管理需要，可以向本部门、本系统的企业事业组织发出《统计检查查询书》《统计调查表催报单》。
许可条件与完整事项
-/
def check_c35b945643f9_13 : Rule := ⟨.may, some "县级以上人民政府各部门根据统计工作监督管理需要", none, .none, "向本部门、本系统的企业事业组织发出《统计检查查询书》《统计调查表催报单》"⟩
theorem rule_c35b945643f9_13 (e : Evidence) :
    review check_c35b945643f9_13 e = .allowed ↔ established check_c35b945643f9_13 e :=
  established_iff check_c35b945643f9_13 e
example : tests check_c35b945643f9_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第二十四条（节选）　设区的市、县（市、区）人民政府可以建立跨部门、跨区域、跨层级的行政执法法制审核协作机制，整合和共享有关行政执法机关的法制审核力量，通过数字化行政执法平台开展线上协同法制审核。
许可条件与完整事项
-/
def check_b411474446e1_24 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .none, "建立跨部门、跨区域、跨层级的行政执法法制审核协作机制，整合和共享有关行政执法机关的法制审核力量，通过数字化行政执法平台开展线上协同法制审核"⟩
theorem rule_b411474446e1_24 (e : Evidence) :
    review check_b411474446e1_24 e = .allowed ↔ established check_b411474446e1_24 e :=
  established_iff check_b411474446e1_24 e
example : tests check_b411474446e1_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第十一条（节选）　省人民政府可以根据本省实际，对城镇个体劳动者的缴费标准进行调整。
许可条件与依据
-/
def check_e81b1a594a42_11 : Rule := ⟨.may, none, some "省人民政府", .basis "根据本省实际", "对城镇个体劳动者的缴费标准进行调整"⟩
theorem rule_e81b1a594a42_11 (e : Evidence) :
    review check_e81b1a594a42_11 e = .allowed ↔ established check_e81b1a594a42_11 e :=
  established_iff check_e81b1a594a42_11 e
example : tests check_e81b1a594a42_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第四十七条（节选）　基本养老保险基金监督委员会有权听取劳动保障、财政、审计、地方税务、监察等部门对基本养老保险基金的筹集、使用、管理情况和预算、决算编制情况以及审计情况的汇报，对基本养老保险基金的筹集、使用、保值增值和管理进行监督。
行使条件与完整事项
-/
def check_e81b1a594a42_47 : Rule := ⟨.right, none, some "基本养老保险基金监督委员会", .none, "听取劳动保障、财政、审计、地方税务、监察等部门对基本养老保险基金的筹集、使用、管理情况和预算、决算编制情况以及审计情况的汇报，对基本养老保险基金的筹集、使用、保值增值和管理进行监督"⟩
theorem rule_e81b1a594a42_47 (e : Evidence) :
    review check_e81b1a594a42_47 e = .entitled ↔ established check_e81b1a594a42_47 e :=
  established_iff check_e81b1a594a42_47 e
example : tests check_e81b1a594a42_47 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第五十七条（节选）　省人民政府可以根据社会经济发展水平，对规模较小且盈利水平低的用人单位及其职工，规定其在一定时期内养老保险费的征缴比例、个人账户记账比例和基本养老金的计发标准。
许可条件与依据
-/
def check_e81b1a594a42_57 : Rule := ⟨.may, none, some "省人民政府", .basis "根据社会经济发展水平", "对规模较小且盈利水平低的用人单位及其职工，规定其在一定时期内养老保险费的征缴比例、个人账户记账比例和基本养老金的计发标准"⟩
theorem rule_e81b1a594a42_57 (e : Evidence) :
    review check_e81b1a594a42_57 e = .allowed ↔ established check_e81b1a594a42_57 e :=
  established_iff check_e81b1a594a42_57 e
example : tests check_e81b1a594a42_57 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第十七条（节选）　经省人民政府批准，可以建设收费航道。
许可条件与完整事项
-/
def check_ca370df2a79b_17 : Rule := ⟨.may, some "经省人民政府批准", none, .none, "建设收费航道"⟩
theorem rule_ca370df2a79b_17 (e : Evidence) :
    review check_ca370df2a79b_17 e = .allowed ↔ established check_ca370df2a79b_17 e :=
  established_iff check_ca370df2a79b_17 e
example : tests check_ca370df2a79b_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第三十九条（节选）　航道主管部门执法人员可以在水上检查站、航道、码头、锚地以及施工作业场所，对航道保护以及航道内施工作业等情况实施监督检查。
许可条件与完整事项
-/
def check_ca370df2a79b_39 : Rule := ⟨.may, none, some "航道主管部门执法人员", .none, "在水上检查站、航道、码头、锚地以及施工作业场所，对航道保护以及航道内施工作业等情况实施监督检查"⟩
theorem rule_ca370df2a79b_39 (e : Evidence) :
    review check_ca370df2a79b_39 e = .allowed ↔ established check_ca370df2a79b_39 e :=
  established_iff check_ca370df2a79b_39 e
example : tests check_ca370df2a79b_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第三十一条（节选）　省人民政府防汛防台抗旱指挥机构可以根据需要，建立防汛防台抗旱风险管控力评价机制，发布有关风险管控力指数，并加强评价结果运用。
许可条件与完整事项
-/
def check_95084866da84_31 : Rule := ⟨.may, none, some "省人民政府防汛防台抗旱指挥机构", .none, "根据需要，建立防汛防台抗旱风险管控力评价机制，发布有关风险管控力指数，并加强评价结果运用"⟩
theorem rule_95084866da84_31 (e : Evidence) :
    review check_95084866da84_31 e = .allowed ↔ established check_95084866da84_31 e :=
  established_iff check_95084866da84_31 e
example : tests check_95084866da84_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第四十一条（节选）　根据重大洪涝、台风、干旱等自然灾害处置需要，县级以上人民政府防汛防台抗旱指挥机构可以设立应急救援现场指挥部。
许可条件与完整事项
-/
def check_95084866da84_41 : Rule := ⟨.may, some "根据重大洪涝、台风、干旱等自然灾害处置需要", some "县级以上人民政府防汛防台抗旱指挥机构", .none, "设立应急救援现场指挥部"⟩
theorem rule_95084866da84_41 (e : Evidence) :
    review check_95084866da84_41 e = .allowed ↔ established check_95084866da84_41 e :=
  established_iff check_95084866da84_41 e
example : tests check_95084866da84_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第四十一条（节选）　省、设区的市卫生健康主管部门可以根据院前医疗急救机构服务质效和群众满意度等情况，对设区的市、县（市、区）院前医疗急救服务质量进行评价。
许可条件与依据
-/
def check_eadb481e1c82_41 : Rule := ⟨.may, none, some "省、设区的市卫生健康主管部门", .basis "根据院前医疗急救机构服务质效和群众满意度等情况", "对设区的市、县（市、区）院前医疗急救服务质量进行评价"⟩
theorem rule_eadb481e1c82_41 (e : Evidence) :
    review check_eadb481e1c82_41 e = .allowed ↔ established check_eadb481e1c82_41 e :=
  established_iff check_eadb481e1c82_41 e
example : tests check_eadb481e1c82_41 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第五条（节选）　常务委员会进行初步审查前，可以先交财政经济委员会研究，提出意见。
许可条件与完整事项
-/
def check_010f64d20836_5 : Rule := ⟨.may, some "常务委员会进行初步审查前", none, .none, "先交财政经济委员会研究，提出意见"⟩
theorem rule_010f64d20836_5 (e : Evidence) :
    review check_010f64d20836_5 e = .allowed ↔ established check_010f64d20836_5 e :=
  established_iff check_010f64d20836_5 e
example : tests check_010f64d20836_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第三十四条（节选）　因干旱、洪水以及突发事件等造成饮用水水源水质达不到国家规定水质标准的，县级以上人民政府可以对相关区域的排污单位依法采取停产、限产等措施，减少污染物排放，确保饮用水安全。
许可条件与完整事项
-/
def check_438db5583ffe_34 : Rule := ⟨.may, some "因干旱、洪水以及突发事件等造成饮用水水源水质达不到国家规定水质标准的", some "县级以上人民政府", .none, "对相关区域的排污单位依法采取停产、限产等措施，减少污染物排放，确保饮用水安全"⟩
theorem rule_438db5583ffe_34 (e : Evidence) :
    review check_438db5583ffe_34 e = .allowed ↔ established check_438db5583ffe_34 e :=
  established_iff check_438db5583ffe_34 e
example : tests check_438db5583ffe_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
