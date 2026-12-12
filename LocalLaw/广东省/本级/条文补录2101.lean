import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第十九条（节选）　省自贸试验区工作办公室、自贸试验区片区管理机构可以组织市场主体、专业机构对省人民政府相关部门、自贸试验区片区所在市人民政府相关部门支持自贸试验区改革创新工作进行评估，评估情况纳入对政府部门的年度考核。
许可条件与完整事项
-/
def check_15853e7aa7af_19 : Rule := ⟨.may, none, some "省自贸试验区工作办公室、自贸试验区片区管理机构", .none, "组织市场主体、专业机构对省人民政府相关部门、自贸试验区片区所在市人民政府相关部门支持自贸试验区改革创新工作进行评估，评估情况纳入对政府部门的年度考核"⟩
theorem rule_15853e7aa7af_19 (e : Evidence) :
    review check_15853e7aa7af_19 e = .allowed ↔ established check_15853e7aa7af_19 e :=
  established_iff check_15853e7aa7af_19 e
example : tests check_15853e7aa7af_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第十条（节选）　乡镇人民代表大会举行会议时，可以设立预算审查委员会、议案审查委员会，在主席团领导下承担预算决算审查、议案审查的具体工作，提出审查意见。
许可条件与完整事项
-/
def check_771f7932214d_10 : Rule := ⟨.may, some "乡镇人民代表大会举行会议时", none, .none, "设立预算审查委员会、议案审查委员会，在主席团领导下承担预算决算审查、议案审查的具体工作，提出审查意见"⟩
theorem rule_771f7932214d_10 (e : Evidence) :
    review check_771f7932214d_10 e = .allowed ↔ established check_771f7932214d_10 e :=
  established_iff check_771f7932214d_10 e
example : tests check_771f7932214d_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第二十八条（节选）　县级以上人民政府可以按照有关规定，制定具体措施，吸引非公有制经济组织和社会组织中的优秀人才进入国家机关、国有企业事业单位。
许可条件与依据
-/
def check_e065a9c9c60c_28 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "按照有关规定", "制定具体措施，吸引非公有制经济组织和社会组织中的优秀人才进入国家机关、国有企业事业单位"⟩
theorem rule_e065a9c9c60c_28 (e : Evidence) :
    review check_e065a9c9c60c_28 e = .allowed ↔ established check_e065a9c9c60c_28 e :=
  established_iff check_e065a9c9c60c_28 e
example : tests check_e065a9c9c60c_28 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第五条（节选）　遇有特殊情况，可以临时召集会议。
许可条件与完整事项
-/
def check_b244498400a5_5 : Rule := ⟨.may, some "遇有特殊情况", none, .none, "临时召集会议"⟩
theorem rule_b244498400a5_5 (e : Evidence) :
    review check_b244498400a5_5 e = .allowed ↔ established check_b244498400a5_5 e :=
  established_iff check_b244498400a5_5 e
example : tests check_b244498400a5_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第十二条（节选）　根据会议议程的需要，可以邀请省人民政府有关部门的负责人、省人民代表大会代表和我省选出的全国人民代表大会代表以及其他有关人员列席会议。
许可条件与完整事项
-/
def check_b244498400a5_12 : Rule := ⟨.may, some "根据会议议程的需要", none, .none, "邀请省人民政府有关部门的负责人、省人民代表大会代表和我省选出的全国人民代表大会代表以及其他有关人员列席会议"⟩
theorem rule_b244498400a5_12 (e : Evidence) :
    review check_b244498400a5_12 e = .allowed ↔ established check_b244498400a5_12 e :=
  established_iff check_b244498400a5_12 e
example : tests check_b244498400a5_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第十三条（节选）　常务委员会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_b244498400a5_13 : Rule := ⟨.may, none, some "常务委员会全体会议", .none, "设旁听席"⟩
theorem rule_b244498400a5_13 (e : Evidence) :
    review check_b244498400a5_13 e = .allowed ↔ established check_b244498400a5_13 e :=
  established_iff check_b244498400a5_13 e
example : tests check_b244498400a5_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第十八条（节选）　主任会议根据工作需要，可以委托常务委员会的办事机构、工作机构起草有关议案草案，并经主任会议决定向常务委员会会议作说明。
许可条件与完整事项
-/
def check_b244498400a5_18 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会的办事机构、工作机构起草有关议案草案，并经主任会议决定向常务委员会会议作说明"⟩
theorem rule_b244498400a5_18 (e : Evidence) :
    review check_b244498400a5_18 e = .allowed ↔ established check_b244498400a5_18 e :=
  established_iff check_b244498400a5_18 e
example : tests check_b244498400a5_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第三十一条（节选）　常务委员会全体会议听取报告后，可以由分组会议和联组会议进行审议。
许可条件与完整事项
-/
def check_b244498400a5_31 : Rule := ⟨.may, some "常务委员会全体会议听取报告后", none, .none, "由分组会议和联组会议进行审议"⟩
theorem rule_b244498400a5_31 (e : Evidence) :
    review check_b244498400a5_31 e = .allowed ↔ established check_b244498400a5_31 e :=
  established_iff check_b244498400a5_31 e
example : tests check_b244498400a5_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第三十九条（节选）　质询案在专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_b244498400a5_39 : Rule := ⟨.right, some "质询案在专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_b244498400a5_39 (e : Evidence) :
    review check_b244498400a5_39 e = .entitled ↔ established check_b244498400a5_39 e :=
  established_iff check_b244498400a5_39 e
example : tests check_b244498400a5_39 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第四十二条（节选）　主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议。
许可条件与完整事项
-/
def check_b244498400a5_42 : Rule := ⟨.may, none, some "主任会议", .none, "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议"⟩
theorem rule_b244498400a5_42 (e : Evidence) :
    review check_b244498400a5_42 e = .allowed ↔ established check_b244498400a5_42 e :=
  established_iff check_b244498400a5_42 e
example : tests check_b244498400a5_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第九条（节选）　代表团可以视代表人数分设若干代表小组，代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_716516e12e56_9 : Rule := ⟨.may, none, some "代表团", .none, "视代表人数分设若干代表小组，代表小组会议推选小组召集人"⟩
theorem rule_716516e12e56_9 (e : Evidence) :
    review check_716516e12e56_9 e = .allowed ↔ established check_716516e12e56_9 e :=
  established_iff check_716516e12e56_9 e
example : tests check_716516e12e56_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第十九条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_716516e12e56_19 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_716516e12e56_19 (e : Evidence) :
    review check_716516e12e56_19 e = .allowed ↔ established check_716516e12e56_19 e :=
  established_iff check_716516e12e56_19 e
example : tests check_716516e12e56_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第五十条（节选）　在主席团会议和专门委员会会议上答复的，提出质询案的代表有权列席会议，发表意见。
行使条件与完整事项
-/
def check_716516e12e56_50 : Rule := ⟨.right, some "在主席团会议和专门委员会会议上答复的", some "提出质询案的代表", .none, "列席会议，发表意见"⟩
theorem rule_716516e12e56_50 (e : Evidence) :
    review check_716516e12e56_50 e = .entitled ↔ established check_716516e12e56_50 e :=
  established_iff check_716516e12e56_50 e
example : tests check_716516e12e56_50 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第十七条（节选）　职工方与企业可以提出集体协商要求，依法进行平等协商。
许可条件与完整事项
-/
def check_bc12a371715c_17 : Rule := ⟨.may, none, some "职工方与企业", .none, "提出集体协商要求，依法进行平等协商"⟩
theorem rule_bc12a371715c_17 (e : Evidence) :
    review check_bc12a371715c_17 e = .allowed ↔ established check_bc12a371715c_17 e :=
  established_iff check_bc12a371715c_17 e
example : tests check_bc12a371715c_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第十一条（节选）　港澳青年在内地九市就业后失业的，可以按照规定在常住地、就业地、参保地进行失业登记，并享受促进再就业等服务。
许可条件与完整事项
-/
def check_7f7d8a5744a6_11 : Rule := ⟨.may, some "港澳青年在内地九市就业后失业的", none, .none, "按照规定在常住地、就业地、参保地进行失业登记，并享受促进再就业等服务"⟩
theorem rule_7f7d8a5744a6_11 (e : Evidence) :
    review check_7f7d8a5744a6_11 e = .allowed ↔ established check_7f7d8a5744a6_11 e :=
  established_iff check_7f7d8a5744a6_11 e
example : tests check_7f7d8a5744a6_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第十八条（节选）　省和内地九市金融机构可以应用港澳征信产品和征信服务，在风险可控的前提下参考港澳青年在香港、澳门的征信查询结果。
许可条件与完整事项
-/
def check_7f7d8a5744a6_18 : Rule := ⟨.may, none, some "省和内地九市金融机构", .none, "应用港澳征信产品和征信服务，在风险可控的前提下参考港澳青年在香港、澳门的征信查询结果"⟩
theorem rule_7f7d8a5744a6_18 (e : Evidence) :
    review check_7f7d8a5744a6_18 e = .allowed ↔ established check_7f7d8a5744a6_18 e :=
  established_iff check_7f7d8a5744a6_18 e
example : tests check_7f7d8a5744a6_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第二十一条（节选）　省和内地九市人力资源社会保障部门可以通过政府购买服务的方式，在公共就业服务机构、普通高等学校、港澳青年创新创业基地等引入社会服务机构，为港澳青年提供政策咨询、岗位推介、联络对接等就业创业相关服务。
许可条件与方式
-/
def check_7f7d8a5744a6_21 : Rule := ⟨.may, none, some "省和内地九市人力资源社会保障部门", .method "通过政府购买服务的方式", "在公共就业服务机构、普通高等学校、港澳青年创新创业基地等引入社会服务机构，为港澳青年提供政策咨询、岗位推介、联络对接等就业创业相关服务"⟩
theorem rule_7f7d8a5744a6_21 (e : Evidence) :
    review check_7f7d8a5744a6_21 e = .allowed ↔ established check_7f7d8a5744a6_21 e :=
  established_iff check_7f7d8a5744a6_21 e
example : tests check_7f7d8a5744a6_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第三十二条（节选）　省和地级以上市人民政府可以采取财政后补助等方式对企业实行普惠性财政补助，落实研发费用加计扣除政策，支持和引导企业增加研发投入，开展科学技术研究开发、成果转化等相关活动。
许可条件与完整事项
-/
def check_2f3252d08cc9_32 : Rule := ⟨.may, none, some "省和地级以上市人民政府", .none, "采取财政后补助等方式对企业实行普惠性财政补助，落实研发费用加计扣除政策，支持和引导企业增加研发投入，开展科学技术研究开发、成果转化等相关活动"⟩
theorem rule_2f3252d08cc9_32 (e : Evidence) :
    review check_2f3252d08cc9_32 e = .allowed ↔ established check_2f3252d08cc9_32 e :=
  established_iff check_2f3252d08cc9_32 e
example : tests check_2f3252d08cc9_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省促进粤港澳大湾区消费者权益保护协作规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210a15f200687
原文节选
第六条（节选）　省和粤港澳大湾区内地九市消费者委员会可以与香港特别行政区消费者委员会、澳门特别行政区政府消费者委员会通过放心消费商家、诚信店培育活动等方式开展跨境消费诚信共建和互认，加强在培育与管理、社会推广、信息交流等方面的合作，协同构建跨境放心消费环境，提升跨境消费体验。
许可条件与完整事项
-/
def check_d5a8fe351d7d_6 : Rule := ⟨.may, none, some "省和粤港澳大湾区内地九市消费者委员会", .none, "与香港特别行政区消费者委员会、澳门特别行政区政府消费者委员会通过放心消费商家、诚信店培育活动等方式开展跨境消费诚信共建和互认，加强在培育与管理、社会推广、信息交流等方面的合作，协同构建跨境放心消费环境，提升跨境消费体验"⟩
theorem rule_d5a8fe351d7d_6 (e : Evidence) :
    review check_d5a8fe351d7d_6 e = .allowed ↔ established check_d5a8fe351d7d_6 e :=
  established_iff check_d5a8fe351d7d_6 e
example : tests check_d5a8fe351d7d_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第十条（节选）　经批准，保税区企业可以开展租赁等服务贸易业务。
许可条件与完整事项
-/
def check_10d60a1ac5a5_10 : Rule := ⟨.may, some "经批准", some "保税区企业", .none, "开展租赁等服务贸易业务"⟩
theorem rule_10d60a1ac5a5_10 (e : Evidence) :
    review check_10d60a1ac5a5_10 e = .allowed ↔ established check_10d60a1ac5a5_10 e :=
  established_iff check_10d60a1ac5a5_10 e
example : tests check_10d60a1ac5a5_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d24018170ace2184f2c
原文节选
第八条（节选）　各级人民政府绿化委员会及有条件的单位可以因地制宜，建立义务植树基地。
许可条件与完整事项
-/
def check_e41fec5872eb_8 : Rule := ⟨.may, none, some "各级人民政府绿化委员会及有条件的单位", .none, "因地制宜，建立义务植树基地"⟩
theorem rule_e41fec5872eb_8 (e : Evidence) :
    review check_e41fec5872eb_8 e = .allowed ↔ established check_e41fec5872eb_8 e :=
  established_iff check_e41fec5872eb_8 e
example : tests check_e41fec5872eb_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第三十四条（节选）　各级人民政府可以通过政府购买、项目补贴、以奖代补等方式，鼓励和支持社会力量开展公益性阅读推广活动，提供公益性阅读推广服务。
许可条件与方式
-/
def check_ef7378746420_34 : Rule := ⟨.may, none, some "各级人民政府", .method "通过政府购买、项目补贴、以奖代补等方式", "鼓励和支持社会力量开展公益性阅读推广活动，提供公益性阅读推广服务"⟩
theorem rule_ef7378746420_34 (e : Evidence) :
    review check_ef7378746420_34 e = .allowed ↔ established check_ef7378746420_34 e :=
  established_iff check_ef7378746420_34 e
example : tests check_ef7378746420_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第二十七条（节选）　公共文化设施管理单位可以通过购买服务、合作运营、服务置换等方式，引导社会力量参与公共文化设施运营管理。
许可条件与方式
-/
def check_984b277318d8_27 : Rule := ⟨.may, none, some "公共文化设施管理单位", .method "通过购买服务、合作运营、服务置换等方式", "引导社会力量参与公共文化设施运营管理"⟩
theorem rule_984b277318d8_27 (e : Evidence) :
    review check_984b277318d8_27 e = .allowed ↔ established check_984b277318d8_27 e :=
  established_iff check_984b277318d8_27 e
example : tests check_984b277318d8_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第十六条（节选）　县级人民政府可以建立农村供水技术服务队伍，为农村供水工程提供专业化服务。
许可条件与完整事项
-/
def check_941dbcbe1aaf_16 : Rule := ⟨.may, none, some "县级人民政府", .none, "建立农村供水技术服务队伍，为农村供水工程提供专业化服务"⟩
theorem rule_941dbcbe1aaf_16 (e : Evidence) :
    review check_941dbcbe1aaf_16 e = .allowed ↔ established check_941dbcbe1aaf_16 e :=
  established_iff check_941dbcbe1aaf_16 e
example : tests check_941dbcbe1aaf_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第三十条（节选）　农村集体经济组织可以聘请管理人员，参与集体资产经营管理。
许可条件与完整事项
-/
def check_4726bd58a5b3_30 : Rule := ⟨.may, none, some "农村集体经济组织", .none, "聘请管理人员，参与集体资产经营管理"⟩
theorem rule_4726bd58a5b3_30 (e : Evidence) :
    review check_4726bd58a5b3_30 e = .allowed ↔ established check_4726bd58a5b3_30 e :=
  established_iff check_4726bd58a5b3_30 e
example : tests check_4726bd58a5b3_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第三十四条（节选）　根据监督需要，可以委托第三方审计机构，依法对农村集体经济组织的资产、财务收支等情况进行审计。
许可条件与完整事项
-/
def check_4726bd58a5b3_34 : Rule := ⟨.may, some "根据监督需要", none, .none, "委托第三方审计机构，依法对农村集体经济组织的资产、财务收支等情况进行审计"⟩
theorem rule_4726bd58a5b3_34 (e : Evidence) :
    review check_4726bd58a5b3_34 e = .allowed ↔ established check_4726bd58a5b3_34 e :=
  established_iff check_4726bd58a5b3_34 e
example : tests check_4726bd58a5b3_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第三十七条（节选）　各级人民政府可以对农村集体经济组织发展股份合作进行指导，建立健全股权流转机制，探索农村集体经济组织成员对所持有集体资产股份占有、收益、有偿退出及抵押、担保、继承权的更多有效实现形式。
许可条件与完整事项
-/
def check_4726bd58a5b3_37 : Rule := ⟨.may, none, some "各级人民政府", .none, "对农村集体经济组织发展股份合作进行指导，建立健全股权流转机制，探索农村集体经济组织成员对所持有集体资产股份占有、收益、有偿退出及抵押、担保、继承权的更多有效实现形式"⟩
theorem rule_4726bd58a5b3_37 (e : Evidence) :
    review check_4726bd58a5b3_37 e = .allowed ↔ established check_4726bd58a5b3_37 e :=
  established_iff check_4726bd58a5b3_37 e
example : tests check_4726bd58a5b3_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第三十三条（节选）　城市、县人民政府可以依托历史文化资源发展特色产业，推动适度开展文化旅游以及与传统文化保护传承相协调的传统工艺、传统技艺加工制作等经营活动。
许可条件与完整事项
-/
def check_4d2c208bd80d_33 : Rule := ⟨.may, none, some "城市、县人民政府", .none, "依托历史文化资源发展特色产业，推动适度开展文化旅游以及与传统文化保护传承相协调的传统工艺、传统技艺加工制作等经营活动"⟩
theorem rule_4d2c208bd80d_33 (e : Evidence) :
    review check_4d2c208bd80d_33 e = .allowed ↔ established check_4d2c208bd80d_33 e :=
  established_iff check_4d2c208bd80d_33 e
example : tests check_4d2c208bd80d_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第三十四条（节选）　地级以上市、县级人民政府可以采用微改造方式改善历史文化街区、历史地段整体风貌，增加公共开放空间；
许可条件与完整事项
-/
def check_4d2c208bd80d_34 : Rule := ⟨.may, none, some "地级以上市、县级人民政府", .none, "采用微改造方式改善历史文化街区、历史地段整体风貌，增加公共开放空间"⟩
theorem rule_4d2c208bd80d_34 (e : Evidence) :
    review check_4d2c208bd80d_34 e = .allowed ↔ established check_4d2c208bd80d_34 e :=
  established_iff check_4d2c208bd80d_34 e
example : tests check_4d2c208bd80d_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第三十五条（节选）　历史建筑保护责任人可以在确保建筑安全、保持原有外观风貌和典型构件的基础上，通过添加、更新和完善相关设备设施等方式适应现代生产生活需要。
许可条件与完整事项
-/
def check_4d2c208bd80d_35 : Rule := ⟨.may, none, some "历史建筑保护责任人", .none, "在确保建筑安全、保持原有外观风貌和典型构件的基础上，通过添加、更新和完善相关设备设施等方式适应现代生产生活需要"⟩
theorem rule_4d2c208bd80d_35 (e : Evidence) :
    review check_4d2c208bd80d_35 e = .allowed ↔ established check_4d2c208bd80d_35 e :=
  established_iff check_4d2c208bd80d_35 e
example : tests check_4d2c208bd80d_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第三十七条（节选）　省人民政府住房城乡建设主管部门可以根据实际建立历史文化保护传承专家库、历史建筑修缮设计和施工企业名录并动态更新，为历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑的保护与利用提供专业技术指导和服务。
许可条件与完整事项
-/
def check_4d2c208bd80d_37 : Rule := ⟨.may, none, some "省人民政府住房城乡建设主管部门", .none, "根据实际建立历史文化保护传承专家库、历史建筑修缮设计和施工企业名录并动态更新，为历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑的保护与利用提供专业技术指导和服务"⟩
theorem rule_4d2c208bd80d_37 (e : Evidence) :
    review check_4d2c208bd80d_37 e = .allowed ↔ established check_4d2c208bd80d_37 e :=
  established_iff check_4d2c208bd80d_37 e
example : tests check_4d2c208bd80d_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第十五条（节选）　县级以上反走私综合治理工作机构可以组织有关执法部门建立反走私联勤指挥机制，加强反走私情报、指挥、行动协作。
许可条件与完整事项
-/
def check_88046a98248f_15 : Rule := ⟨.may, none, some "县级以上反走私综合治理工作机构", .none, "组织有关执法部门建立反走私联勤指挥机制，加强反走私情报、指挥、行动协作"⟩
theorem rule_88046a98248f_15 (e : Evidence) :
    review check_88046a98248f_15 e = .allowed ↔ established check_88046a98248f_15 e :=
  established_iff check_88046a98248f_15 e
example : tests check_88046a98248f_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第四十一条（节选）　人民代表大会常务委员会可以根据代表建议、批评和意见集中反映的问题，听取和审议本级人民政府、监察委员会、人民法院和人民检察院有关专项工作报告，组织对有关法律法规的实施情况进行执法检查。
许可条件与完整事项
-/
def check_80a74871a5b7_41 : Rule := ⟨.may, none, some "人民代表大会常务委员会", .none, "根据代表建议、批评和意见集中反映的问题，听取和审议本级人民政府、监察委员会、人民法院和人民检察院有关专项工作报告，组织对有关法律法规的实施情况进行执法检查"⟩
theorem rule_80a74871a5b7_41 (e : Evidence) :
    review check_80a74871a5b7_41 e = .allowed ↔ established check_80a74871a5b7_41 e :=
  established_iff check_80a74871a5b7_41 e
example : tests check_80a74871a5b7_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第三十九条（节选）　县级以上人民代表大会常务委员会可以建立委托第三方研究和专家咨询论证工作机制，委托具备专业能力和条件的高等学校、科研机构、行业协会、智库等对规范性文件进行研究，邀请专家学者、实务工作者等参与备案审查咨询论证工作，为备案审查工作提供参考意见。
许可条件与完整事项
-/
def check_b392c501fc4c_39 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .none, "建立委托第三方研究和专家咨询论证工作机制，委托具备专业能力和条件的高等学校、科研机构、行业协会、智库等对规范性文件进行研究，邀请专家学者、实务工作者等参与备案审查咨询论证工作，为备案审查工作提供参考意见"⟩
theorem rule_b392c501fc4c_39 (e : Evidence) :
    review check_b392c501fc4c_39 e = .allowed ↔ established check_b392c501fc4c_39 e :=
  established_iff check_b392c501fc4c_39 e
example : tests check_b392c501fc4c_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第十二条（节选）　人大常委会可以安排人大代表列席人大常委会会议，对提请审议的重大事项提出意见。
许可条件与完整事项
-/
def check_5feec32a7dcd_12 : Rule := ⟨.may, none, some "人大常委会", .none, "安排人大代表列席人大常委会会议，对提请审议的重大事项提出意见"⟩
theorem rule_5feec32a7dcd_12 (e : Evidence) :
    review check_5feec32a7dcd_12 e = .allowed ↔ established check_5feec32a7dcd_12 e :=
  established_iff check_5feec32a7dcd_12 e
example : tests check_5feec32a7dcd_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第二十一条（节选）　市、县（区）人大常委会可以根据本规定，结合本地实际，作出具体规定。
许可条件与完整事项
-/
def check_5feec32a7dcd_21 : Rule := ⟨.may, none, some "市、县（区）人大常委会", .none, "根据本规定，结合本地实际，作出具体规定"⟩
theorem rule_5feec32a7dcd_21 (e : Evidence) :
    review check_5feec32a7dcd_21 e = .allowed ↔ established check_5feec32a7dcd_21 e :=
  established_iff check_5feec32a7dcd_21 e
example : tests check_5feec32a7dcd_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第二十七条（节选）　县级以上人民政府可以按照国家有关规定，对在地方志工作中做出突出成绩和贡献的单位和个人，给予表彰和奖励。
许可条件与依据
-/
def check_86e00acbdc40_27 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "按照国家有关规定", "对在地方志工作中做出突出成绩和贡献的单位和个人，给予表彰和奖励"⟩
theorem rule_86e00acbdc40_27 (e : Evidence) :
    review check_86e00acbdc40_27 e = .allowed ↔ established check_86e00acbdc40_27 e :=
  established_iff check_86e00acbdc40_27 e
example : tests check_86e00acbdc40_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第二十六条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_a9ef6a47ad76_26 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_a9ef6a47ad76_26 (e : Evidence) :
    review check_a9ef6a47ad76_26 e = .allowed ↔ established check_a9ef6a47ad76_26 e :=
  established_iff check_a9ef6a47ad76_26 e
example : tests check_a9ef6a47ad76_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第五十三条（节选）　根据审议需要，可以由工作人员宣读地方性法规草案、草案修改稿、草案表决稿。
许可条件与完整事项
-/
def check_a9ef6a47ad76_53 : Rule := ⟨.may, some "根据审议需要", none, .none, "由工作人员宣读地方性法规草案、草案修改稿、草案表决稿"⟩
theorem rule_a9ef6a47ad76_53 (e : Evidence) :
    review check_a9ef6a47ad76_53 e = .allowed ↔ established check_a9ef6a47ad76_53 e :=
  established_iff check_a9ef6a47ad76_53 e
example : tests check_a9ef6a47ad76_53 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第五十四条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_a9ef6a47ad76_54 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_a9ef6a47ad76_54 (e : Evidence) :
    review check_a9ef6a47ad76_54 e = .allowed ↔ established check_a9ef6a47ad76_54 e :=
  established_iff check_a9ef6a47ad76_54 e
example : tests check_a9ef6a47ad76_54 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第九十一条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院、省人民代表大会各专门委员会以及设区的市的人民代表大会常务委员会可以向省人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_a9ef6a47ad76_91 : Rule := ⟨.may, none, some "省人民政府、省监察委员会、省高级人民法院、省人民检察院、省人民代表大会各专门委员会以及设区的市的人民代表大会常务委员会", .none, "向省人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_a9ef6a47ad76_91 (e : Evidence) :
    review check_a9ef6a47ad76_91 e = .allowed ↔ established check_a9ef6a47ad76_91 e :=
  established_iff check_a9ef6a47ad76_91 e
example : tests check_a9ef6a47ad76_91 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百一十一条（节选）　主任会议可以委托常务委员会工作机构对法规草案的必要性、可行性、合法性等提出初步审查意见，印发常务委员会会议。
许可条件与完整事项
-/
def check_a9ef6a47ad76_111 : Rule := ⟨.may, none, some "主任会议", .none, "委托常务委员会工作机构对法规草案的必要性、可行性、合法性等提出初步审查意见，印发常务委员会会议"⟩
theorem rule_a9ef6a47ad76_111 (e : Evidence) :
    review check_a9ef6a47ad76_111 e = .allowed ↔ established check_a9ef6a47ad76_111 e :=
  established_iff check_a9ef6a47ad76_111 e
example : tests check_a9ef6a47ad76_111 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百一十六条（节选）　法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_a9ef6a47ad76_116 : Rule := ⟨.may, some "法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_a9ef6a47ad76_116 (e : Evidence) :
    review check_a9ef6a47ad76_116 e = .allowed ↔ established check_a9ef6a47ad76_116 e :=
  established_iff check_a9ef6a47ad76_116 e
example : tests check_a9ef6a47ad76_116 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第四十八条（节选）　监管单位对举报的违法行为进行查实并依法处理后，可以根据举报人的贡献大小，给予相应奖励。
许可条件与完整事项
-/
def check_f58a6e422c0b_48 : Rule := ⟨.may, some "监管单位对举报的违法行为进行查实并依法处理后", none, .none, "根据举报人的贡献大小，给予相应奖励"⟩
theorem rule_f58a6e422c0b_48 (e : Evidence) :
    review check_f58a6e422c0b_48 e = .allowed ↔ established check_f58a6e422c0b_48 e :=
  established_iff check_f58a6e422c0b_48 e
example : tests check_f58a6e422c0b_48 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第三十一条（节选）　地级以上市人民政府可以根据大气污染防治需要，采取限制通行、经济补偿等措施逐步淘汰高排放车辆。
许可条件与依据
-/
def check_2365ca7868c5_31 : Rule := ⟨.may, none, some "地级以上市人民政府", .basis "根据大气污染防治需要", "采取限制通行、经济补偿等措施逐步淘汰高排放车辆"⟩
theorem rule_2365ca7868c5_31 (e : Evidence) :
    review check_2365ca7868c5_31 e = .allowed ↔ established check_2365ca7868c5_31 e :=
  established_iff check_2365ca7868c5_31 e
example : tests check_2365ca7868c5_31 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第二十二条（节选）　参加失业保险的失业人员可以按照省人民政府的规定，享受免费的职业介绍和减免费的职业培训。
许可条件与依据
-/
def check_9a248f14b8e5_22 : Rule := ⟨.may, none, some "参加失业保险的失业人员", .basis "按照省人民政府的规定", "享受免费的职业介绍和减免费的职业培训"⟩
theorem rule_9a248f14b8e5_22 (e : Evidence) :
    review check_9a248f14b8e5_22 e = .allowed ↔ established check_9a248f14b8e5_22 e :=
  established_iff check_9a248f14b8e5_22 e
example : tests check_9a248f14b8e5_22 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第七条（节选）　各级人民政府可以采取购买服务等方式，支持学校加强安全人员配备，开展日常安全管理工作。
许可条件与方式
-/
def check_1f6be3fb7d81_7 : Rule := ⟨.may, none, some "各级人民政府", .method "采取购买服务等方式", "支持学校加强安全人员配备，开展日常安全管理工作"⟩
theorem rule_1f6be3fb7d81_7 (e : Evidence) :
    review check_1f6be3fb7d81_7 e = .allowed ↔ established check_1f6be3fb7d81_7 e :=
  established_iff check_1f6be3fb7d81_7 e
example : tests check_1f6be3fb7d81_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第十条（节选）　村民委员会、居民委员会和企业事业单位的人民调解委员会根据需要，可以在自然村、小区（楼院）、车间等设立人民调解小组，聘任人民调解员，开展调解工作。
许可条件与完整事项
-/
def check_7bba3c8420ee_10 : Rule := ⟨.may, some "村民委员会、居民委员会和企业事业单位的人民调解委员会根据需要", none, .none, "在自然村、小区（楼院）、车间等设立人民调解小组，聘任人民调解员，开展调解工作"⟩
theorem rule_7bba3c8420ee_10 (e : Evidence) :
    review check_7bba3c8420ee_10 e = .allowed ↔ established check_7bba3c8420ee_10 e :=
  established_iff check_7bba3c8420ee_10 e
example : tests check_7bba3c8420ee_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第三十五条（节选）　人民调解委员会可以根据纠纷的不同情况和特点，采取灵活多样的方式和程序调解纠纷。
许可条件与依据
-/
def check_7bba3c8420ee_35 : Rule := ⟨.may, none, some "人民调解委员会", .basis "根据纠纷的不同情况和特点", "采取灵活多样的方式和程序调解纠纷"⟩
theorem rule_7bba3c8420ee_35 (e : Evidence) :
    review check_7bba3c8420ee_35 e = .allowed ↔ established check_7bba3c8420ee_35 e :=
  established_iff check_7bba3c8420ee_35 e
example : tests check_7bba3c8420ee_35 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第三十三条（节选）　政府可以依法设立价格调节基金，调控价格，稳定市场。
许可条件与完整事项
-/
def check_a286ee24b324_33 : Rule := ⟨.may, none, some "政府", .none, "依法设立价格调节基金，调控价格，稳定市场"⟩
theorem rule_a286ee24b324_33 (e : Evidence) :
    review check_a286ee24b324_33 e = .allowed ↔ established check_a286ee24b324_33 e :=
  established_iff check_a286ee24b324_33 e
example : tests check_a286ee24b324_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第三十四条（节选）　县级以上人民政府可以建立重要商品储备制度，保障重要商品的供应，调控价格，稳定市场。
许可条件与完整事项
-/
def check_a286ee24b324_34 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "建立重要商品储备制度，保障重要商品的供应，调控价格，稳定市场"⟩
theorem rule_a286ee24b324_34 (e : Evidence) :
    review check_a286ee24b324_34 e = .allowed ↔ established check_a286ee24b324_34 e :=
  established_iff check_a286ee24b324_34 e
example : tests check_a286ee24b324_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第四十四条（节选）　各级人民政府、人民团体可以通过购买服务、项目合作、志愿服务等方式，鼓励支持符合条件的社会工作服务机构、法律服务机构等社会组织，为家庭暴力受害人提供临时庇护、心理疏导、法律咨询、婚姻家庭关系调适等救助服务。
许可条件与方式
-/
def check_ba712d508c39_44 : Rule := ⟨.may, none, some "各级人民政府、人民团体", .method "通过购买服务、项目合作、志愿服务等方式", "鼓励支持符合条件的社会工作服务机构、法律服务机构等社会组织，为家庭暴力受害人提供临时庇护、心理疏导、法律咨询、婚姻家庭关系调适等救助服务"⟩
theorem rule_ba712d508c39_44 (e : Evidence) :
    review check_ba712d508c39_44 e = .allowed ↔ established check_ba712d508c39_44 e :=
  established_iff check_ba712d508c39_44 e
example : tests check_ba712d508c39_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第六条（节选）　居民委员会可以根据实际需要聘用若干人，办理日常工作。
许可条件与完整事项
-/
def check_abc328e3d9af_6 : Rule := ⟨.may, none, some "居民委员会", .none, "根据实际需要聘用若干人，办理日常工作"⟩
theorem rule_abc328e3d9af_6 (e : Evidence) :
    review check_abc328e3d9af_6 e = .allowed ↔ established check_abc328e3d9af_6 e :=
  established_iff check_abc328e3d9af_6 e
example : tests check_abc328e3d9af_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第九条（节选）　经居民会议同意，可以从居民委员会的经济收入中提取部分予以补充。
许可条件与完整事项
-/
def check_abc328e3d9af_9 : Rule := ⟨.may, some "经居民会议同意", none, .none, "从居民委员会的经济收入中提取部分予以补充"⟩
theorem rule_abc328e3d9af_9 (e : Evidence) :
    review check_abc328e3d9af_9 e = .allowed ↔ established check_abc328e3d9af_9 e :=
  established_iff check_abc328e3d9af_9 e
example : tests check_abc328e3d9af_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第四条（节选）　县级以上人民政府可以根据需要，成立由专家、企业和劳动者代表组成的就业政策咨询委员会，为政府制定就业政策和促进就业具体措施提供咨询。
许可条件与完整事项
-/
def check_2445601d2c54_4 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "根据需要，成立由专家、企业和劳动者代表组成的就业政策咨询委员会，为政府制定就业政策和促进就业具体措施提供咨询"⟩
theorem rule_2445601d2c54_4 (e : Evidence) :
    review check_2445601d2c54_4 e = .allowed ↔ established check_2445601d2c54_4 e :=
  established_iff check_2445601d2c54_4 e
example : tests check_2445601d2c54_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第二十三条（节选）　企业、事业单位、社会组织管理人员对职工殴打、体罚、搜身、限制人身自由、侮辱人格、扣押身份证件等侵犯人身权利的，工会有权制止，并要求本单位采取措施处理；
行使条件与完整事项
-/
def check_9aa041a76dfb_23 : Rule := ⟨.right, some "企业、事业单位、社会组织管理人员对职工殴打、体罚、搜身、限制人身自由、侮辱人格、扣押身份证件等侵犯人身权利的", some "工会", .none, "制止，并要求本单位采取措施处理"⟩
theorem rule_9aa041a76dfb_23 (e : Evidence) :
    review check_9aa041a76dfb_23 e = .entitled ↔ established check_9aa041a76dfb_23 e :=
  established_iff check_9aa041a76dfb_23 e
example : tests check_9aa041a76dfb_23 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第二十五条（节选）　乡镇（街道）以及村（社区）工会和产业工会可以会同有关方面的代表建立劳动争议调解组织。
许可条件与完整事项
-/
def check_9aa041a76dfb_25 : Rule := ⟨.may, none, some "乡镇（街道）以及村（社区）工会和产业工会", .none, "会同有关方面的代表建立劳动争议调解组织"⟩
theorem rule_9aa041a76dfb_25 (e : Evidence) :
    review check_9aa041a76dfb_25 e = .allowed ↔ established check_9aa041a76dfb_25 e :=
  established_iff check_9aa041a76dfb_25 e
example : tests check_9aa041a76dfb_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第二十八条（节选）　征信机构可以按照法律、行政法规的规定，对招标投标信用信息进行采集、整理和加工、分析，并提供信用评价服务。
许可条件与依据
-/
def check_5a53884468f0_28 : Rule := ⟨.may, none, some "征信机构", .basis "按照法律、行政法规的规定", "对招标投标信用信息进行采集、整理和加工、分析，并提供信用评价服务"⟩
theorem rule_5a53884468f0_28 (e : Evidence) :
    review check_5a53884468f0_28 e = .allowed ↔ established check_5a53884468f0_28 e :=
  established_iff check_5a53884468f0_28 e
example : tests check_5a53884468f0_28 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第三十二条（节选）　火灾现场总指挥根据扑救火灾的需要，有权决定调动供水、供电、供气、通信、医疗救护、交通运输、生态环境保护等有关单位协助灭火救援；
行使条件与完整事项
-/
def check_376e2d9f083a_32 : Rule := ⟨.right, some "火灾现场总指挥根据扑救火灾的需要", none, .none, "决定调动供水、供电、供气、通信、医疗救护、交通运输、生态环境保护等有关单位协助灭火救援"⟩
theorem rule_376e2d9f083a_32 (e : Evidence) :
    review check_376e2d9f083a_32 e = .entitled ↔ established check_376e2d9f083a_32 e :=
  established_iff check_376e2d9f083a_32 e
example : tests check_376e2d9f083a_32 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第四十条（节选）　火灾事故调查人员可以根据事故调查需要划定火灾现场封闭范围，进入火灾现场及相关场所进行勘验和检查，依法查阅、复制、调取有关文件资料，对有关人员进行询问。
许可条件与完整事项
-/
def check_376e2d9f083a_40 : Rule := ⟨.may, none, some "火灾事故调查人员", .none, "根据事故调查需要划定火灾现场封闭范围，进入火灾现场及相关场所进行勘验和检查，依法查阅、复制、调取有关文件资料，对有关人员进行询问"⟩
theorem rule_376e2d9f083a_40 (e : Evidence) :
    review check_376e2d9f083a_40 e = .allowed ↔ established check_376e2d9f083a_40 e :=
  established_iff check_376e2d9f083a_40 e
example : tests check_376e2d9f083a_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第十六条（节选）　协商不成的，可以由共同的上一级人民政府作出决定。
许可条件与完整事项
-/
def check_7ac62ae1d96d_16 : Rule := ⟨.may, some "协商不成的", none, .none, "由共同的上一级人民政府作出决定"⟩
theorem rule_7ac62ae1d96d_16 (e : Evidence) :
    review check_7ac62ae1d96d_16 e = .allowed ↔ established check_7ac62ae1d96d_16 e :=
  established_iff check_7ac62ae1d96d_16 e
example : tests check_7ac62ae1d96d_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第二十七条（节选）　居民委员会、村民委员会可以依托城乡社区公共服务设施，设立社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构开展家庭教育实践活动、提供家庭教育指导服务、开展家庭教育知识宣传，推动将家庭教育纳入居民公约、村规民约。
许可条件与完整事项
-/
def check_b7f049e921a7_27 : Rule := ⟨.may, none, some "居民委员会、村民委员会", .none, "依托城乡社区公共服务设施，设立社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构开展家庭教育实践活动、提供家庭教育指导服务、开展家庭教育知识宣传，推动将家庭教育纳入居民公约、村规民约"⟩
theorem rule_b7f049e921a7_27 (e : Evidence) :
    review check_b7f049e921a7_27 e = .allowed ↔ established check_b7f049e921a7_27 e :=
  established_iff check_b7f049e921a7_27 e
example : tests check_b7f049e921a7_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第五条（节选）　县级以上工会、同级人民政府有关行政管理部门、用人单位方面代表可以建立劳动关系三方协商制度，共同研究解决劳动关系的重大问题。
许可条件与完整事项
-/
def check_b96782351f07_5 : Rule := ⟨.may, none, some "县级以上工会、同级人民政府有关行政管理部门、用人单位方面代表", .none, "建立劳动关系三方协商制度，共同研究解决劳动关系的重大问题"⟩
theorem rule_b96782351f07_5 (e : Evidence) :
    review check_b96782351f07_5 e = .allowed ↔ established check_b96782351f07_5 e :=
  established_iff check_b96782351f07_5 e
example : tests check_b96782351f07_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第十二条（节选）　工会可以聘请工会会员担任劳动法律监督员，具体承担劳动法律监督工作。
许可条件与完整事项
-/
def check_b96782351f07_12 : Rule := ⟨.may, none, some "工会", .none, "聘请工会会员担任劳动法律监督员，具体承担劳动法律监督工作"⟩
theorem rule_b96782351f07_12 (e : Evidence) :
    review check_b96782351f07_12 e = .allowed ↔ established check_b96782351f07_12 e :=
  established_iff check_b96782351f07_12 e
example : tests check_b96782351f07_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第十四条（节选）　工会可以接受劳动和社会保障行政管理部门的邀请，选派工会劳动法律监督员同时担任劳动监察协理员，协助劳动和社会保障行政管理部门做好劳动监察工作。
许可条件与完整事项
-/
def check_b96782351f07_14 : Rule := ⟨.may, none, some "工会", .none, "接受劳动和社会保障行政管理部门的邀请，选派工会劳动法律监督员同时担任劳动监察协理员，协助劳动和社会保障行政管理部门做好劳动监察工作"⟩
theorem rule_b96782351f07_14 (e : Evidence) :
    review check_b96782351f07_14 e = .allowed ↔ established check_b96782351f07_14 e :=
  established_iff check_b96782351f07_14 e
example : tests check_b96782351f07_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第二十五条（节选）　工艺美术社会组织可以参与制定本行业专业人员评价标准，按照规定承接职称、职业技能等级认定、专项职业能力考核等具体评价工作。
许可条件与完整事项
-/
def check_b2616f76cfd7_25 : Rule := ⟨.may, none, some "工艺美术社会组织", .none, "参与制定本行业专业人员评价标准，按照规定承接职称、职业技能等级认定、专项职业能力考核等具体评价工作"⟩
theorem rule_b2616f76cfd7_25 (e : Evidence) :
    review check_b2616f76cfd7_25 e = .allowed ↔ established check_b2616f76cfd7_25 e :=
  established_iff check_b2616f76cfd7_25 e
example : tests check_b2616f76cfd7_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第三十七条（节选）　工艺美术社会组织、企业可以参与制定完善工艺美术行业标准，将自主创新技术写入团体标准、企业标准，引领产业高质量发展。
许可条件与完整事项
-/
def check_b2616f76cfd7_37 : Rule := ⟨.may, none, some "工艺美术社会组织、企业", .none, "参与制定完善工艺美术行业标准，将自主创新技术写入团体标准、企业标准，引领产业高质量发展"⟩
theorem rule_b2616f76cfd7_37 (e : Evidence) :
    review check_b2616f76cfd7_37 e = .allowed ↔ established check_b2616f76cfd7_37 e :=
  established_iff check_b2616f76cfd7_37 e
example : tests check_b2616f76cfd7_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第六十四条（节选）　会计师事务所、税务师事务所、律师事务所、资产评估机构、公证机构等专业服务机构可以通过依法对市场主体财务、纳税情况、资本验资、资产评估、交易行为等的真实性、合法性进行鉴证等方式，在市场监管中发挥专业作用。
许可条件与方式
-/
def check_4dc9ee201108_64 : Rule := ⟨.may, none, some "会计师事务所、税务师事务所、律师事务所、资产评估机构、公证机构等专业服务机构", .method "通过依法对市场主体财务、纳税情况、资本验资、资产评估、交易行为等的真实性、合法性进行鉴证等方式", "在市场监管中发挥专业作用"⟩
theorem rule_4dc9ee201108_64 (e : Evidence) :
    review check_4dc9ee201108_64 e = .allowed ↔ established check_4dc9ee201108_64 e :=
  established_iff check_4dc9ee201108_64 e
example : tests check_4dc9ee201108_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第二十五条（节选）　各级人民政府和有关部门可以依法通过购买服务等方式，支持志愿服务组织运营管理、志愿者培训、志愿者人身意外伤害保险购买，鼓励和支持志愿服务组织承接扶贫济困、扶老助残、助医助学、环境保护、公共卫生、应急救援、社区治理等领域的公共服务项目，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况。
许可条件与完整事项
-/
def check_2965f1952397_25 : Rule := ⟨.may, none, some "各级人民政府和有关部门", .none, "依法通过购买服务等方式，支持志愿服务组织运营管理、志愿者培训、志愿者人身意外伤害保险购买，鼓励和支持志愿服务组织承接扶贫济困、扶老助残、助医助学、环境保护、公共卫生、应急救援、社区治理等领域的公共服务项目，并依照国家有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况"⟩
theorem rule_2965f1952397_25 (e : Evidence) :
    review check_2965f1952397_25 e = .allowed ↔ established check_2965f1952397_25 e :=
  established_iff check_2965f1952397_25 e
example : tests check_2965f1952397_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第二十二条（节选）　经备案的企业面向本单位用工人员以及对产教评技能生态链上下游企业用工人员开展职业技能等级认定的，可以按照规定自主确定技能人才认定职业（工种）范围，自主设置岗位等级，自主开发制定岗位规范，自主运用评价方式开展技能人才职业技能等级认定。
许可条件与完整事项
-/
def check_eeaad685b987_22 : Rule := ⟨.may, some "经备案的企业面向本单位用工人员以及对产教评技能生态链上下游企业用工人员开展职业技能等级认定的", none, .none, "按照规定自主确定技能人才认定职业（工种）范围，自主设置岗位等级，自主开发制定岗位规范，自主运用评价方式开展技能人才职业技能等级认定"⟩
theorem rule_eeaad685b987_22 (e : Evidence) :
    review check_eeaad685b987_22 e = .allowed ↔ established check_eeaad685b987_22 e :=
  established_iff check_eeaad685b987_22 e
example : tests check_eeaad685b987_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第三十条（节选）　县级以上人民政府按照国家和省的规定，可以设立区域特色的技能人才专项荣誉和表彰激励计划。
许可条件与完整事项
-/
def check_eeaad685b987_30 : Rule := ⟨.may, some "县级以上人民政府按照国家和省的规定", none, .none, "设立区域特色的技能人才专项荣誉和表彰激励计划"⟩
theorem rule_eeaad685b987_30 (e : Evidence) :
    review check_eeaad685b987_30 e = .allowed ↔ established check_eeaad685b987_30 e :=
  established_iff check_eeaad685b987_30 e
example : tests check_eeaad685b987_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第十一条（节选）　无线电主管部门根据国家无线电频率划分和使用规定，可以分配面向公众开放使用的无线电频率，制定相应的技术规范，并向社会公布。
许可条件与完整事项
-/
def check_ef99b9ac4dbb_11 : Rule := ⟨.may, some "无线电主管部门根据国家无线电频率划分和使用规定", none, .none, "分配面向公众开放使用的无线电频率，制定相应的技术规范，并向社会公布"⟩
theorem rule_ef99b9ac4dbb_11 (e : Evidence) :
    review check_ef99b9ac4dbb_11 e = .allowed ↔ established check_ef99b9ac4dbb_11 e :=
  established_iff check_ef99b9ac4dbb_11 e
example : tests check_ef99b9ac4dbb_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第二十条（节选）　村党组织可以推荐村民委员会成员候选人，并在选举日十五日前向村民选举委员会提交推荐人选材料。
许可条件与完整事项
-/
def check_d7af62f10d57_20 : Rule := ⟨.may, none, some "村党组织", .none, "推荐村民委员会成员候选人，并在选举日十五日前向村民选举委员会提交推荐人选材料"⟩
theorem rule_d7af62f10d57_20 (e : Evidence) :
    review check_d7af62f10d57_20 e = .allowed ↔ established check_d7af62f10d57_20 e :=
  established_iff check_d7af62f10d57_20 e
example : tests check_d7af62f10d57_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第三十八条（节选）　村民会议有权罢免村民委员会成员。
行使条件与完整事项
-/
def check_d7af62f10d57_38 : Rule := ⟨.right, none, some "村民会议", .none, "罢免村民委员会成员"⟩
theorem rule_d7af62f10d57_38 (e : Evidence) :
    review check_d7af62f10d57_38 e = .entitled ↔ established check_d7af62f10d57_38 e :=
  established_iff check_d7af62f10d57_38 e
example : tests check_d7af62f10d57_38 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第三十四条（节选）　经当事人同意，调处机构可以推荐调解员进行调解。
许可条件与完整事项
-/
def check_49b213a3db02_34 : Rule := ⟨.may, some "经当事人同意", some "调处机构", .none, "推荐调解员进行调解"⟩
theorem rule_49b213a3db02_34 (e : Evidence) :
    review check_49b213a3db02_34 e = .allowed ↔ established check_49b213a3db02_34 e :=
  established_iff check_49b213a3db02_34 e
example : tests check_49b213a3db02_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第十一条（节选）　符合市场竞争和创新发展的需要，可以由市场主体制定的，一般不制定地方标准。
许可条件与完整事项
-/
def check_847b7b9ab5dc_11 : Rule := ⟨.may, some "符合市场竞争和创新发展的需要", none, .none, "由市场主体制定的，一般不制定地方标准"⟩
theorem rule_847b7b9ab5dc_11 (e : Evidence) :
    review check_847b7b9ab5dc_11 e = .allowed ↔ established check_847b7b9ab5dc_11 e :=
  established_iff check_847b7b9ab5dc_11 e
example : tests check_847b7b9ab5dc_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第十五条（节选）　省人民政府可以根据水生态环境保护的需要，对国家水生态环境质量标准中未作规定的项目，制定本省地方水生态环境质量标准；
许可条件与依据
-/
def check_fa0ffd2b5a0f_15 : Rule := ⟨.may, none, some "省人民政府", .basis "根据水生态环境保护的需要", "对国家水生态环境质量标准中未作规定的项目，制定本省地方水生态环境质量标准"⟩
theorem rule_fa0ffd2b5a0f_15 (e : Evidence) :
    review check_fa0ffd2b5a0f_15 e = .allowed ↔ established check_fa0ffd2b5a0f_15 e :=
  established_iff check_fa0ffd2b5a0f_15 e
example : tests check_fa0ffd2b5a0f_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第三十九条（节选）　有关地级以上市、县级人民政府可以根据保护饮用水水源的实际需要，在确保饮用水安全的前提下，提出饮用水水源保护区调整方案，按饮用水水源保护区划定程序报批。
许可条件与依据
-/
def check_fa0ffd2b5a0f_39 : Rule := ⟨.may, none, some "有关地级以上市、县级人民政府", .basis "根据保护饮用水水源的实际需要", "在确保饮用水安全的前提下，提出饮用水水源保护区调整方案，按饮用水水源保护区划定程序报批"⟩
theorem rule_fa0ffd2b5a0f_39 (e : Evidence) :
    review check_fa0ffd2b5a0f_39 e = .allowed ↔ established check_fa0ffd2b5a0f_39 e :=
  established_iff check_fa0ffd2b5a0f_39 e
example : tests check_fa0ffd2b5a0f_39 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第三十二条（节选）　各级人民政府可以运用卫星、无人机、移动互联网、监控视频等现代化技术，加强河道采砂监管。
许可条件与完整事项
-/
def check_bdb86caab565_32 : Rule := ⟨.may, none, some "各级人民政府", .none, "运用卫星、无人机、移动互联网、监控视频等现代化技术，加强河道采砂监管"⟩
theorem rule_bdb86caab565_32 (e : Evidence) :
    review check_bdb86caab565_32 e = .allowed ↔ established check_bdb86caab565_32 e :=
  established_iff check_bdb86caab565_32 e
example : tests check_bdb86caab565_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第四十二条（节选）　地级以上市、县级人民政府有关部门可以根据本地经济发展水平，在省制定的补贴标准的基础上适当提高。
许可条件与依据
-/
def check_722b769ff7dd_42 : Rule := ⟨.may, none, some "地级以上市、县级人民政府有关部门", .basis "根据本地经济发展水平", "在省制定的补贴标准的基础上适当提高"⟩
theorem rule_722b769ff7dd_42 (e : Evidence) :
    review check_722b769ff7dd_42 e = .allowed ↔ established check_722b769ff7dd_42 e :=
  established_iff check_722b769ff7dd_42 e
example : tests check_722b769ff7dd_42 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016310735fae40db
原文节选
第十九条（节选）　国家机关、人民团体、企业事业单位和其他组织利用财政性资金举办大型社会活动时，可以结合活动主题，采取多种方式，开展法治宣传教育。
许可条件与完整事项
-/
def check_b7dbaa5b76f6_19 : Rule := ⟨.may, some "国家机关、人民团体、企业事业单位和其他组织利用财政性资金举办大型社会活动时", none, .none, "结合活动主题，采取多种方式，开展法治宣传教育"⟩
theorem rule_b7dbaa5b76f6_19 (e : Evidence) :
    review check_b7dbaa5b76f6_19 e = .allowed ↔ established check_b7dbaa5b76f6_19 e :=
  established_iff check_b7dbaa5b76f6_19 e
example : tests check_b7dbaa5b76f6_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第二十七条（节选）　居住证持有人符合居住地人民政府规定的落户条件的，可以根据本人意愿，将常住户口由原户口所在地迁入居住地。
许可条件与完整事项
-/
def check_a6d1dc385501_27 : Rule := ⟨.may, some "居住证持有人符合居住地人民政府规定的落户条件的", none, .none, "根据本人意愿，将常住户口由原户口所在地迁入居住地"⟩
theorem rule_a6d1dc385501_27 (e : Evidence) :
    review check_a6d1dc385501_27 e = .allowed ↔ established check_a6d1dc385501_27 e :=
  established_iff check_a6d1dc385501_27 e
example : tests check_a6d1dc385501_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第十五条（节选）　合作区管委会可以制定土地、资金、生产要素、服务等保障制度，依法对重大招商引资项目予以政策支持。
许可条件与完整事项
-/
def check_4b047e1ff6a9_15 : Rule := ⟨.may, none, some "合作区管委会", .none, "制定土地、资金、生产要素、服务等保障制度，依法对重大招商引资项目予以政策支持"⟩
theorem rule_4b047e1ff6a9_15 (e : Evidence) :
    review check_4b047e1ff6a9_15 e = .allowed ↔ established check_4b047e1ff6a9_15 e :=
  established_iff check_4b047e1ff6a9_15 e
example : tests check_4b047e1ff6a9_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第十九条（节选）　合作区管委会可以根据实际需要依法开展综合行政执法工作。
许可条件与完整事项
-/
def check_4b047e1ff6a9_19 : Rule := ⟨.may, none, some "合作区管委会", .none, "根据实际需要依法开展综合行政执法工作"⟩
theorem rule_4b047e1ff6a9_19 (e : Evidence) :
    review check_4b047e1ff6a9_19 e = .allowed ↔ established check_4b047e1ff6a9_19 e :=
  established_iff check_4b047e1ff6a9_19 e
example : tests check_4b047e1ff6a9_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第三十六条（节选）　特种设备检测机构可以为特种设备生产、经营、使用提供检测服务。
许可条件与完整事项
-/
def check_ecbb29321be5_36 : Rule := ⟨.may, none, some "特种设备检测机构", .none, "为特种设备生产、经营、使用提供检测服务"⟩
theorem rule_ecbb29321be5_36 (e : Evidence) :
    review check_ecbb29321be5_36 e = .allowed ↔ established check_ecbb29321be5_36 e :=
  established_iff check_ecbb29321be5_36 e
example : tests check_ecbb29321be5_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第十条（节选）　居民委员会、村民委员会可以依托城乡社区公共服务设施，结合垃圾分类、节能节水、农业技术推广、美丽乡村建设、文明祭祀等活动面向公众开展生态环境教育。
许可条件与完整事项
-/
def check_0e0f04755d60_10 : Rule := ⟨.may, none, some "居民委员会、村民委员会", .none, "依托城乡社区公共服务设施，结合垃圾分类、节能节水、农业技术推广、美丽乡村建设、文明祭祀等活动面向公众开展生态环境教育"⟩
theorem rule_0e0f04755d60_10 (e : Evidence) :
    review check_0e0f04755d60_10 e = .allowed ↔ established check_0e0f04755d60_10 e :=
  established_iff check_0e0f04755d60_10 e
example : tests check_0e0f04755d60_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第三十六条（节选）　政府投资项目、政府采购和招标投标、政府资金扶持、表彰奖励等活动涉及知识产权的，有关主管部门可以要求申请参加活动的自然人、法人和非法人组织提交未侵犯他人知识产权的书面承诺，并在签订协议时约定违背承诺的责任。
许可条件与完整事项
-/
def check_8e1f04055e97_36 : Rule := ⟨.may, some "政府投资项目、政府采购和招标投标、政府资金扶持、表彰奖励等活动涉及知识产权的", some "有关主管部门", .none, "要求申请参加活动的自然人、法人和非法人组织提交未侵犯他人知识产权的书面承诺，并在签订协议时约定违背承诺的责任"⟩
theorem rule_8e1f04055e97_36 (e : Evidence) :
    review check_8e1f04055e97_36 e = .allowed ↔ established check_8e1f04055e97_36 e :=
  established_iff check_8e1f04055e97_36 e
example : tests check_8e1f04055e97_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第四十二条（节选）　社会保险监督委员会可以成立由社会保险、医疗、法律、会计、审计等方面的专家和工会代表组成的社会保险基金监督专家库，组织专家参与社会保险基金监督工作。
许可条件与完整事项
-/
def check_1f31acfacfe0_42 : Rule := ⟨.may, none, some "社会保险监督委员会", .none, "成立由社会保险、医疗、法律、会计、审计等方面的专家和工会代表组成的社会保险基金监督专家库，组织专家参与社会保险基金监督工作"⟩
theorem rule_1f31acfacfe0_42 (e : Evidence) :
    review check_1f31acfacfe0_42 e = .allowed ↔ established check_1f31acfacfe0_42 e :=
  established_iff check_1f31acfacfe0_42 e
example : tests check_1f31acfacfe0_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第三十五条（节选）　个人与所在用人单位发生社会保险争议的，可以依法申请调解、仲裁，提起诉讼。
许可条件与完整事项
-/
def check_dbc68c29efae_35 : Rule := ⟨.may, some "个人与所在用人单位发生社会保险争议的", none, .none, "依法申请调解、仲裁，提起诉讼"⟩
theorem rule_dbc68c29efae_35 (e : Evidence) :
    review check_dbc68c29efae_35 e = .allowed ↔ established check_dbc68c29efae_35 e :=
  established_iff check_dbc68c29efae_35 e
example : tests check_dbc68c29efae_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第二十九条（节选）　自然灾害多发易发且交通不便地区的乡镇人民政府、街道办事处可以根据当地实际情况，设立自然灾害救助物资储备点。
许可条件与依据
-/
def check_8df9b92c80c1_29 : Rule := ⟨.may, none, some "自然灾害多发易发且交通不便地区的乡镇人民政府、街道办事处", .basis "根据当地实际情况", "设立自然灾害救助物资储备点"⟩
theorem rule_8df9b92c80c1_29 (e : Evidence) :
    review check_8df9b92c80c1_29 e = .allowed ↔ established check_8df9b92c80c1_29 e :=
  established_iff check_8df9b92c80c1_29 e
example : tests check_8df9b92c80c1_29 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门可以在国家和省确定的教育救助标准的基础上，适当提高教育救助标准。
许可条件与完整事项
-/
def check_8df9b92c80c1_39 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", .none, "在国家和省确定的教育救助标准的基础上，适当提高教育救助标准"⟩
theorem rule_8df9b92c80c1_39 (e : Evidence) :
    review check_8df9b92c80c1_39 e = .allowed ↔ established check_8df9b92c80c1_39 e :=
  established_iff check_8df9b92c80c1_39 e
example : tests check_8df9b92c80c1_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第四十一条（节选）　县级以上人民政府可以根据经济社会发展情况和本地实际，进一步完善教育救助方式。
许可条件与依据
-/
def check_8df9b92c80c1_41 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据经济社会发展情况和本地实际", "进一步完善教育救助方式"⟩
theorem rule_8df9b92c80c1_41 (e : Evidence) :
    review check_8df9b92c80c1_41 e = .allowed ↔ established check_8df9b92c80c1_41 e :=
  established_iff check_8df9b92c80c1_41 e
example : tests check_8df9b92c80c1_41 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第七十五条（节选）　县级以上人民政府可以将社会救助中的具体服务事项通过委托、承包、采购等方式，向社会力量购买服务。
许可条件与完整事项
-/
def check_8df9b92c80c1_75 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "将社会救助中的具体服务事项通过委托、承包、采购等方式，向社会力量购买服务"⟩
theorem rule_8df9b92c80c1_75 (e : Evidence) :
    review check_8df9b92c80c1_75 e = .allowed ↔ established check_8df9b92c80c1_75 e :=
  established_iff check_8df9b92c80c1_75 e
example : tests check_8df9b92c80c1_75 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第四十三条（节选）　县级以上人民政府可以建立科技信贷风险补偿机制，对因提供科技信贷产生不良贷款的商业银行，给予一定补偿。
许可条件与完整事项
-/
def check_85cd4dd0c58e_43 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "建立科技信贷风险补偿机制，对因提供科技信贷产生不良贷款的商业银行，给予一定补偿"⟩
theorem rule_85cd4dd0c58e_43 (e : Evidence) :
    review check_85cd4dd0c58e_43 e = .allowed ↔ established check_85cd4dd0c58e_43 e :=
  established_iff check_85cd4dd0c58e_43 e
example : tests check_85cd4dd0c58e_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第十六条（节选）　乡镇人民政府、街道办事处可以结合实际合并编制总体应急预案和专项应急预案。
许可条件与完整事项
-/
def check_200647ffa78f_16 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处", .none, "结合实际合并编制总体应急预案和专项应急预案"⟩
theorem rule_200647ffa78f_16 (e : Evidence) :
    review check_200647ffa78f_16 e = .allowed ↔ established check_200647ffa78f_16 e :=
  established_iff check_200647ffa78f_16 e
example : tests check_200647ffa78f_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第四十五条（节选）　县级以上各级人民政府可以采取政府补贴、基金奖励、捐资激励、费用减免等措施，支持非营利性民办职业学校。
许可条件与方式
-/
def check_dcad5e46f835_45 : Rule := ⟨.may, none, some "县级以上各级人民政府", .method "采取政府补贴、基金奖励、捐资激励、费用减免等措施", "支持非营利性民办职业学校"⟩
theorem rule_dcad5e46f835_45 (e : Evidence) :
    review check_dcad5e46f835_45 e = .allowed ↔ established check_dcad5e46f835_45 e :=
  established_iff check_dcad5e46f835_45 e
example : tests check_dcad5e46f835_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第三十七条（节选）　政府法制机构、上级行政执法部门可以将执法检查、行政执法评价、行政执法案卷评查、典型案例通报、行政执法督察等情况或结果，通过报刊、广播电视、网络等方式向社会公众公布。
许可条件与完整事项
-/
def check_c63a87e21e80_37 : Rule := ⟨.may, none, some "政府法制机构、上级行政执法部门", .none, "将执法检查、行政执法评价、行政执法案卷评查、典型案例通报、行政执法督察等情况或结果，通过报刊、广播电视、网络等方式向社会公众公布"⟩
theorem rule_c63a87e21e80_37 (e : Evidence) :
    review check_c63a87e21e80_37 e = .allowed ↔ established check_c63a87e21e80_37 e :=
  established_iff check_c63a87e21e80_37 e
example : tests check_c63a87e21e80_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第十九条（节选）　省人民政府可以结合实际，适时调整见义勇为人员一次性的奖金标准。
许可条件与完整事项
-/
def check_7bee37c14c0c_19 : Rule := ⟨.may, none, some "省人民政府", .none, "结合实际，适时调整见义勇为人员一次性的奖金标准"⟩
theorem rule_7bee37c14c0c_19 (e : Evidence) :
    review check_7bee37c14c0c_19 e = .allowed ↔ established check_7bee37c14c0c_19 e :=
  established_iff check_7bee37c14c0c_19 e
example : tests check_7bee37c14c0c_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第八条（节选）　对不具备划定自然保护区域条件的，县级以上地方人民政府可以根据国家野生动物重要栖息地名录和本地区野生动物及其栖息地情况，采取划定禁猎（渔）区、规定禁猎（渔）期等形式予以保护。
许可条件与依据
-/
def check_325032f06bc0_8 : Rule := ⟨.may, some "对不具备划定自然保护区域条件的", some "县级以上地方人民政府", .basis "根据国家野生动物重要栖息地名录和本地区野生动物及其栖息地情况", "采取划定禁猎（渔）区、规定禁猎（渔）期等形式予以保护"⟩
theorem rule_325032f06bc0_8 (e : Evidence) :
    review check_325032f06bc0_8 e = .allowed ↔ established check_325032f06bc0_8 e :=
  established_iff check_325032f06bc0_8 e
example : tests check_325032f06bc0_8 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第三十三条（节选）　县级以上人民政府可以结合节庆、文化活动、当地民间习俗等实际情况，组织开展非物质文化遗产代表性项目的展示、表演等活动。
许可条件与依据
-/
def check_f545c813c3d9_33 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "结合节庆、文化活动、当地民间习俗等实际情况", "组织开展非物质文化遗产代表性项目的展示、表演等活动"⟩
theorem rule_f545c813c3d9_33 (e : Evidence) :
    review check_f545c813c3d9_33 e = .allowed ↔ established check_f545c813c3d9_33 e :=
  established_iff check_f545c813c3d9_33 e
example : tests check_f545c813c3d9_33 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第十七条（节选）　县级以上人民政府可以对主题相近、区域相邻、功能相似的革命遗址，依法实施集中连片的整体性保护，保持其历史风貌和空间尺度。
许可条件与完整事项
-/
def check_7bb08f1a1c01_17 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "对主题相近、区域相邻、功能相似的革命遗址，依法实施集中连片的整体性保护，保持其历史风貌和空间尺度"⟩
theorem rule_7bb08f1a1c01_17 (e : Evidence) :
    review check_7bb08f1a1c01_17 e = .allowed ↔ established check_7bb08f1a1c01_17 e :=
  established_iff check_7bb08f1a1c01_17 e
example : tests check_7bb08f1a1c01_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第三十条（节选）　县级以上人民政府可以通过资助保护等方式，推动非国有革命遗址向社会公众开放。
许可条件与方式
-/
def check_7bb08f1a1c01_30 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过资助保护等方式", "推动非国有革命遗址向社会公众开放"⟩
theorem rule_7bb08f1a1c01_30 (e : Evidence) :
    review check_7bb08f1a1c01_30 e = .allowed ↔ established check_7bb08f1a1c01_30 e :=
  established_iff check_7bb08f1a1c01_30 e
example : tests check_7bb08f1a1c01_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第十条（节选）　根据需要，可以引入社会中介机构为人大预算审查监督工作提供服务。
许可条件与完整事项
-/
def check_591612901918_10 : Rule := ⟨.may, some "根据需要", none, .none, "引入社会中介机构为人大预算审查监督工作提供服务"⟩
theorem rule_591612901918_10 (e : Evidence) :
    review check_591612901918_10 e = .allowed ↔ established check_591612901918_10 e :=
  established_iff check_591612901918_10 e
example : tests check_591612901918_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第十八条（节选）　县级以上人民政府可以结合当地实际情况和需要，通过多种途径和方式确定家庭教育指导机构，统筹协调各类资源，推动覆盖城乡的家庭教育指导服务体系建设。
许可条件与依据
-/
def check_f20e1015ece9_18 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "结合当地实际情况和需要", "通过多种途径和方式确定家庭教育指导机构，统筹协调各类资源，推动覆盖城乡的家庭教育指导服务体系建设"⟩
theorem rule_f20e1015ece9_18 (e : Evidence) :
    review check_f20e1015ece9_18 e = .allowed ↔ established check_f20e1015ece9_18 e :=
  established_iff check_f20e1015ece9_18 e
example : tests check_f20e1015ece9_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第六条（节选）　县级以上人民政府可以统一规划建设食品小作坊集中加工区，对本行政区域的食品小作坊实行集中管理。
许可条件与完整事项
-/
def check_3a2b557dc59b_6 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "统一规划建设食品小作坊集中加工区，对本行政区域的食品小作坊实行集中管理"⟩
theorem rule_3a2b557dc59b_6 (e : Evidence) :
    review check_3a2b557dc59b_6 e = .allowed ↔ established check_3a2b557dc59b_6 e :=
  established_iff check_3a2b557dc59b_6 e
example : tests check_3a2b557dc59b_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第十九条（节选）　乡镇人民政府、街道办事处可以在划定区域外，根据食品摊贩就地发展和集中管理的需求，在不影响安全、交通、市容环保等情况下，在城市非主干道两侧临时指定一定路段、时段供食品摊贩经营。
许可条件与完整事项
-/
def check_3a2b557dc59b_19 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处", .none, "在划定区域外，根据食品摊贩就地发展和集中管理的需求，在不影响安全、交通、市容环保等情况下，在城市非主干道两侧临时指定一定路段、时段供食品摊贩经营"⟩
theorem rule_3a2b557dc59b_19 (e : Evidence) :
    review check_3a2b557dc59b_19 e = .allowed ↔ established check_3a2b557dc59b_19 e :=
  established_iff check_3a2b557dc59b_19 e
example : tests check_3a2b557dc59b_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第四十一条（节选）　见习人员可以在见习基地所在地参加城镇居民基本医疗保险，个人缴费标准和政府补助标准按照当地学生参加城镇居民基本医疗保险相应标准执行，并享受相应待遇。
许可条件与完整事项
-/
def check_ba9d2c273243_41 : Rule := ⟨.may, none, some "见习人员", .none, "在见习基地所在地参加城镇居民基本医疗保险，个人缴费标准和政府补助标准按照当地学生参加城镇居民基本医疗保险相应标准执行，并享受相应待遇"⟩
theorem rule_ba9d2c273243_41 (e : Evidence) :
    review check_ba9d2c273243_41 e = .allowed ↔ established check_ba9d2c273243_41 e :=
  established_iff check_ba9d2c273243_41 e
example : tests check_ba9d2c273243_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第三十条（节选）　经营外汇业务的银行经国家外汇管理部门批准，可以对外商投资企业开办现汇抵押、人民币贷款业务。
许可条件与完整事项
-/
def check_9c7d64412b9d_30 : Rule := ⟨.may, some "经营外汇业务的银行经国家外汇管理部门批准", none, .none, "对外商投资企业开办现汇抵押、人民币贷款业务"⟩
theorem rule_9c7d64412b9d_30 (e : Evidence) :
    review check_9c7d64412b9d_30 e = .allowed ↔ established check_9c7d64412b9d_30 e :=
  established_iff check_9c7d64412b9d_30 e
example : tests check_9c7d64412b9d_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
