import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第二十四条（节选）　在乡、民族乡、镇人民代表大会审议各项报告和其他议案的时候，代表可以向本级人民政府提出询问，
向字限定与同案行为核对
-/
def check_9b97a36c3f65_24 : Rule :=
  ⟨"在乡、民族乡、镇人民代表大会审议各项报告和其他议案的时候，代表", true, .toward, "本级人民政府", "提出", "询问"⟩
theorem rule_9b97a36c3f65_24 (e : Evidence) :
    review check_9b97a36c3f65_24 e = .matched ↔ confirmed check_9b97a36c3f65_24 e :=
  matched_iff check_9b97a36c3f65_24 e
example : tests check_9b97a36c3f65_24 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第六条（节选）　省人大常委会在审议重要议案及作出重大决议或决定之前，根据需要，可以将议案印发给有关代表征求意见，
将字限定与同案行为核对
-/
def check_aab7dead4818_6 : Rule :=
  ⟨"省人大常委会在审议重要议案及作出重大决议或决定之前，根据需要，", true, .object, "议案印", "发给", "有关代表征求意见"⟩
theorem rule_aab7dead4818_6 (e : Evidence) :
    review check_aab7dead4818_6 e = .matched ↔ confirmed check_aab7dead4818_6 e :=
  matched_iff check_aab7dead4818_6 e
example : tests check_aab7dead4818_6 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第十六条（节选）　立法规划、立法计划一般不作调整，确需调整的，有关机关或者组织应当向常务委员会提出报告，
向字限定与同案行为核对
-/
def check_e847b4816944_16 : Rule :=
  ⟨"立法规划、立法计划一般不作调整，确需调整的，有关机关或者组织", false, .toward, "常务委员会", "提出", "报告"⟩
theorem rule_e847b4816944_16 (e : Evidence) :
    review check_e847b4816944_16 e = .matched ↔ confirmed check_e847b4816944_16 e :=
  matched_iff check_e847b4816944_16 e
example : tests check_e847b4816944_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第五十五条（节选）　常务委员会会议对报请批准的地方性法规，应当对其合法性进行审查，
对字限定与同案行为核对
-/
def check_e847b4816944_55 : Rule :=
  ⟨"常务委员会会议对报请批准的地方性法规，", false, .regarding, "其合法性", "进行", "审查"⟩
theorem rule_e847b4816944_55 (e : Evidence) :
    review check_e847b4816944_55 e = .matched ↔ confirmed check_e847b4816944_55 e :=
  matched_iff check_e847b4816944_55 e
example : tests check_e847b4816944_55 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第七十四条（节选）　省人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关省级人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_e847b4816944_74 : Rule :=
  ⟨"省人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关省级人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_e847b4816944_74 (e : Evidence) :
    review check_e847b4816944_74 e = .matched ↔ confirmed check_e847b4816944_74 e :=
  matched_iff check_e847b4816944_74 e
example : tests check_e847b4816944_74 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第二十二条（节选）　省人民代表大会举行会议的时候，大会秘书处和有关代表团应当为少数民族代表提供必要的翻译服务。
为字限定与同案行为核对
-/
def check_b84ce2eb02a2_22 : Rule :=
  ⟨"省人民代表大会举行会议的时候，大会秘书处和有关代表团", false, .forParty, "少数民族代表", "提供", "必要的翻译服务"⟩
theorem rule_b84ce2eb02a2_22 (e : Evidence) :
    review check_b84ce2eb02a2_22 e = .matched ↔ confirmed check_b84ce2eb02a2_22 e :=
  matched_iff check_b84ce2eb02a2_22 e
example : tests check_b84ce2eb02a2_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第五十四条（节选）　职权划出行政机关应当对综合行政执法机构承接的相关行政执法工作给予指导、协调。
对字限定与同案行为核对
-/
def check_97e01ac587f5_54 : Rule :=
  ⟨"职权划出行政机关", false, .regarding, "综合行政执法机构承接的相关行政执法工作", "给予", "指导、协调"⟩
theorem rule_97e01ac587f5_54 (e : Evidence) :
    review check_97e01ac587f5_54 e = .matched ↔ confirmed check_97e01ac587f5_54 e :=
  matched_iff check_97e01ac587f5_54 e
example : tests check_97e01ac587f5_54 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第六十一条（节选）　宗教团体、宗教院校、宗教活动场所应当对文物、非物质文化遗产相关实物、专用设备、交通工具、陈列用品、图书等固定资产实物数量进行登记造册、整理建档，
对字限定与同案行为核对
-/
def check_f3c20823b84a_61 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所", false, .regarding, "文物、非物质文化遗产相关实物、专用设备、交通工具、陈列用品、图书等固定资产实物数量", "进行", "登记造册、整理建档"⟩
theorem rule_f3c20823b84a_61 (e : Evidence) :
    review check_f3c20823b84a_61 e = .matched ↔ confirmed check_f3c20823b84a_61 e :=
  matched_iff check_f3c20823b84a_61 e
example : tests check_f3c20823b84a_61 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第十条（节选）　发包方应当与承包方签订书面土地承包合同。
与字限定与同案行为核对
-/
def check_3f743455ffc4_10 : Rule :=
  ⟨"发包方", false, .withParty, "承包方", "签订", "书面土地承包合同"⟩
theorem rule_3f743455ffc4_10 (e : Evidence) :
    review check_3f743455ffc4_10 e = .matched ↔ confirmed check_3f743455ffc4_10 e :=
  matched_iff check_3f743455ffc4_10 e
example : tests check_3f743455ffc4_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第三十一条（节选）　承包地集中连片流转，涉及多个承包方的，受让方应当与每个承包方签订土地承包经营权流转合同。
与字限定与同案行为核对
-/
def check_3f743455ffc4_31 : Rule :=
  ⟨"承包地集中连片流转，涉及多个承包方的，受让方", false, .withParty, "每个承包方", "签订", "土地承包经营权流转合同"⟩
theorem rule_3f743455ffc4_31 (e : Evidence) :
    review check_3f743455ffc4_31 e = .matched ↔ confirmed check_3f743455ffc4_31 e :=
  matched_iff check_3f743455ffc4_31 e
example : tests check_3f743455ffc4_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第十五条（节选）　城市总体规划应当对城市更长远的发展作出预测性安排。
对字限定与同案行为核对
-/
def check_06da40a84176_15 : Rule :=
  ⟨"城市总体规划", false, .regarding, "城市更长远的发展", "作出", "预测性安排"⟩
theorem rule_06da40a84176_15 (e : Evidence) :
    review check_06da40a84176_15 e = .matched ↔ confirmed check_06da40a84176_15 e :=
  matched_iff check_06da40a84176_15 e
example : tests check_06da40a84176_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第四十一条（节选）　核定为文物保护单位的宗教活动场所，其管理者应当与所在地文物行政部门签订文物保护责任书，
与字限定与同案行为核对
-/
def check_b050fcd417b2_41 : Rule :=
  ⟨"核定为文物保护单位的宗教活动场所，其管理者", false, .withParty, "所在地文物行政部门", "签订", "文物保护责任书"⟩
theorem rule_b050fcd417b2_41 (e : Evidence) :
    review check_b050fcd417b2_41 e = .matched ↔ confirmed check_b050fcd417b2_41 e :=
  matched_iff check_b050fcd417b2_41 e
example : tests check_b050fcd417b2_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第二十八条（节选）　县级以上人民政府住房和城乡建设主管部门应当对建筑工程的规划设计方案进行审查，
对字限定与同案行为核对
-/
def check_c7cf16e358ea_28 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设主管部门", false, .regarding, "建筑工程的规划设计方案", "进行", "审查"⟩
theorem rule_c7cf16e358ea_28 (e : Evidence) :
    review check_c7cf16e358ea_28 e = .matched ↔ confirmed check_c7cf16e358ea_28 e :=
  matched_iff check_c7cf16e358ea_28 e
example : tests check_c7cf16e358ea_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第二十五条（节选）　有形建筑市场的开办者应当为发包、承包等交易活动的各方当事人提供设施齐全、管理规范、服务周到的场所；
为字限定与同案行为核对
-/
def check_37664d9b87a1_25 : Rule :=
  ⟨"有形建筑市场的开办者", false, .forParty, "发包、承包等交易活动的各方当事人", "提供", "设施齐全、管理规范、服务周到的场所"⟩
theorem rule_37664d9b87a1_25 (e : Evidence) :
    review check_37664d9b87a1_25 e = .matched ↔ confirmed check_37664d9b87a1_25 e :=
  matched_iff check_37664d9b87a1_25 e
example : tests check_37664d9b87a1_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第四条（节选）　政府、社会、学校和家庭应当对未成年人进行理想教育、道德教育、科学教育、文化教育、法治教育、国家安全教育、健康教育、劳动教育，
对字限定与同案行为核对
-/
def check_d6fcc620bbf9_4 : Rule :=
  ⟨"政府、社会、学校和家庭", false, .regarding, "未成年人", "进行", "理想教育、道德教育、科学教育、文化教育、法治教育、国家安全教育、健康教育、劳动教育"⟩
theorem rule_d6fcc620bbf9_4 (e : Evidence) :
    review check_d6fcc620bbf9_4 e = .matched ↔ confirmed check_d6fcc620bbf9_4 e :=
  matched_iff check_d6fcc620bbf9_4 e
example : tests check_d6fcc620bbf9_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第十二条（节选）　档案馆和机关、团体、企业事业单位和其他组织应当对红色档案实行专项保管，
对字限定与同案行为核对
-/
def check_fe9300b3a859_12 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位和其他组织", false, .regarding, "红色档案", "实行", "专项保管"⟩
theorem rule_fe9300b3a859_12 (e : Evidence) :
    review check_fe9300b3a859_12 e = .matched ↔ confirmed check_fe9300b3a859_12 e :=
  matched_iff check_fe9300b3a859_12 e
example : tests check_fe9300b3a859_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第三十一条（节选）　公共就业服务机构和残疾人就业服务机构，应当为残疾人免费提供政策咨询、职业指导、岗位信息、职业介绍，
为字限定与同案行为核对
-/
def check_73df013f4bfe_31 : Rule :=
  ⟨"公共就业服务机构和残疾人就业服务机构，", false, .forParty, "残疾人免费", "提供", "政策咨询、职业指导、岗位信息、职业介绍"⟩
theorem rule_73df013f4bfe_31 (e : Evidence) :
    review check_73df013f4bfe_31 e = .matched ↔ confirmed check_73df013f4bfe_31 e :=
  matched_iff check_73df013f4bfe_31 e
example : tests check_73df013f4bfe_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第二十三条（节选）　重要河流、湖泊上的水库、水闸等水利工程的所有者、经营者或者管理单位，应当将生态用水调度纳入日常运行调度规程，
将字限定与同案行为核对
-/
def check_a5ccae2ed23d_23 : Rule :=
  ⟨"重要河流、湖泊上的水库、水闸等水利工程的所有者、经营者或者管理单位，", false, .object, "生态用水调度", "纳入", "日常运行调度规程"⟩
theorem rule_a5ccae2ed23d_23 (e : Evidence) :
    review check_a5ccae2ed23d_23 e = .matched ↔ confirmed check_a5ccae2ed23d_23 e :=
  matched_iff check_a5ccae2ed23d_23 e
example : tests check_a5ccae2ed23d_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第十一条（节选）　司法机关、行政执法部门应当对司法人员和行政执法人员进行社会主义法治理念教育，
对字限定与同案行为核对
-/
def check_f407cb3cd8e6_11 : Rule :=
  ⟨"司法机关、行政执法部门", false, .regarding, "司法人员和行政执法人员", "进行", "社会主义法治理念教育"⟩
theorem rule_f407cb3cd8e6_11 (e : Evidence) :
    review check_f407cb3cd8e6_11 e = .matched ↔ confirmed check_f407cb3cd8e6_11 e :=
  matched_iff check_f407cb3cd8e6_11 e
example : tests check_f407cb3cd8e6_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第九条（节选）　施工图审查机构应当对建设工程施工图设计文件有关电梯选型配置中涉及公共利益、公众安全、工程建设强制性标准的内容进行审查；
对字限定与同案行为核对
-/
def check_f59bb485620d_9 : Rule :=
  ⟨"施工图审查机构", false, .regarding, "建设工程施工图设计文件有关电梯选型配置中涉及公共利益、公众安全、工程建设强制性标准的内容", "进行", "审查"⟩
theorem rule_f59bb485620d_9 (e : Evidence) :
    review check_f59bb485620d_9 e = .matched ↔ confirmed check_f59bb485620d_9 e :=
  matched_iff check_f59bb485620d_9 e
example : tests check_f59bb485620d_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第十九条（节选）　公路、铁路、水路、航空、城市公共交通等交通运输经营单位和邮政、快递、物流寄递等单位应当在其经营场所的显著位置设立禁毒警示标识，
在字限定与同案行为核对
-/
def check_dc3f6704bba5_19 : Rule :=
  ⟨"公路、铁路、水路、航空、城市公共交通等交通运输经营单位和邮政、快递、物流寄递等单位", false, .setting, "其经营场所的显著位置", "设立", "禁毒警示标识"⟩
theorem rule_dc3f6704bba5_19 (e : Evidence) :
    review check_dc3f6704bba5_19 e = .matched ↔ confirmed check_dc3f6704bba5_19 e :=
  matched_iff check_dc3f6704bba5_19 e
example : tests check_dc3f6704bba5_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第四十三条（节选）　利用财政性资金设立的各类科学技术研究项目的管理机构，应当为参与项目的科学技术人员建立学术诚信档案。
为字限定与同案行为核对
-/
def check_522700cae99f_43 : Rule :=
  ⟨"利用财政性资金设立的各类科学技术研究项目的管理机构，", false, .forParty, "参与项目的科学技术人员", "建立", "学术诚信档案"⟩
theorem rule_522700cae99f_43 (e : Evidence) :
    review check_522700cae99f_43 e = .matched ↔ confirmed check_522700cae99f_43 e :=
  matched_iff check_522700cae99f_43 e
example : tests check_522700cae99f_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第四十条（节选）　县级以上人民政府每年应当对本行政区域绿化工作完成情况进行验收、考核，
对字限定与同案行为核对
-/
def check_485e4db4bdc5_40 : Rule :=
  ⟨"县级以上人民政府每年", false, .regarding, "本行政区域绿化工作完成情况", "进行", "验收、考核"⟩
theorem rule_485e4db4bdc5_40 (e : Evidence) :
    review check_485e4db4bdc5_40 e = .matched ↔ confirmed check_485e4db4bdc5_40 e :=
  matched_iff check_485e4db4bdc5_40 e
example : tests check_485e4db4bdc5_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第十三条（节选）　各级财政、审计部门应当对执法机关罚没票据的使用情况进行检查和审计。
对字限定与同案行为核对
-/
def check_0ae117306670_13 : Rule :=
  ⟨"各级财政、审计部门", false, .regarding, "执法机关罚没票据的使用情况", "进行", "检查和审计"⟩
theorem rule_0ae117306670_13 (e : Evidence) :
    review check_0ae117306670_13 e = .matched ↔ confirmed check_0ae117306670_13 e :=
  matched_iff check_0ae117306670_13 e
example : tests check_0ae117306670_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第九条（节选）　高原美丽城镇规划建设应当将资源环境承载能力和国土空间开发适宜性评价作为确定城镇定位和规模的基本依据，
将字限定与同案行为核对
-/
def check_c25e3eea7ada_9 : Rule :=
  ⟨"高原美丽城镇规划建设", false, .object, "资源环境承载能力和国土空间开发适宜性评价", "作为", "确定城镇定位和规模的基本依据"⟩
theorem rule_c25e3eea7ada_9 (e : Evidence) :
    review check_c25e3eea7ada_9 e = .matched ↔ confirmed check_c25e3eea7ada_9 e :=
  matched_iff check_c25e3eea7ada_9 e
example : tests check_c25e3eea7ada_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
