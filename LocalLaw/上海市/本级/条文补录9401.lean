import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第二十九条（节选）　本市实施不动产统一登记前已经设定的房屋建设工程抵押权预告登记，转为不动产抵押权登记的，按照前款规定办理。
按明文援引核对办理
-/
def check_bf55877ae53a_29 : Rule :=
  ⟨"本市实施不动产统一登记前已经设定的房屋建设工程抵押权预告登记，转为不动产抵押权登记的，", "按照", "前款规定", "办理", .direct⟩
theorem rule_bf55877ae53a_29 (e : Evidence) :
    review check_bf55877ae53a_29 e = success check_bf55877ae53a_29.mode ↔
    e.scope check_bf55877ae53a_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bf55877ae53a_29.authority = .yes ∧ e.version check_bf55877ae53a_29.authority = .yes ∧
    route check_bf55877ae53a_29 e = .yes ∧ e.performed check_bf55877ae53a_29.act = .yes ∧
    e.conformity check_bf55877ae53a_29.authority check_bf55877ae53a_29.act = .yes :=
  success_iff check_bf55877ae53a_29 e
example : tests check_bf55877ae53a_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第四十六条（节选）　本市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_7de648ef3620_46 : Rule :=
  ⟨"本市国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_7de648ef3620_46 (e : Evidence) :
    review check_7de648ef3620_46 e = success check_7de648ef3620_46.mode ↔
    e.scope check_7de648ef3620_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7de648ef3620_46.authority = .yes ∧ e.version check_7de648ef3620_46.authority = .yes ∧
    route check_7de648ef3620_46 e = .yes ∧ e.performed check_7de648ef3620_46.act = .yes ∧
    e.conformity check_7de648ef3620_46.authority check_7de648ef3620_46.act = .yes :=
  success_iff check_7de648ef3620_46 e
example : tests check_7de648ef3620_46 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第七条（节选）　市、区人民政府应当建立优化营商环境工作激励机制，对在优化营商环境工作中作出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
按明文援引核对办理
-/
def check_9f983cac7d49_7 : Rule :=
  ⟨"市、区人民政府应当建立优化营商环境工作激励机制，对在优化营商环境工作中作出显著成绩的单位和个人，", "按照", "有关规定", "给予表彰和奖励", .direct⟩
theorem rule_9f983cac7d49_7 (e : Evidence) :
    review check_9f983cac7d49_7 e = success check_9f983cac7d49_7.mode ↔
    e.scope check_9f983cac7d49_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9f983cac7d49_7.authority = .yes ∧ e.version check_9f983cac7d49_7.authority = .yes ∧
    route check_9f983cac7d49_7 e = .yes ∧ e.performed check_9f983cac7d49_7.act = .yes ∧
    e.conformity check_9f983cac7d49_7.authority check_9f983cac7d49_7.act = .yes :=
  success_iff check_9f983cac7d49_7 e
example : tests check_9f983cac7d49_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第三十六条（节选）　研发机构、高等院校依照本条例规定，对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出，纳入单位收入分配管理，但不纳入当年本单位绩效工资总量。
按明文援引核对办理
-/
def check_b064a02fb8d5_36 : Rule :=
  ⟨"研发机构、高等院校", "依照", "本条例规定", "对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出，纳入单位收入分配管理，但不纳入当年本单位绩效工资总量", .direct⟩
theorem rule_b064a02fb8d5_36 (e : Evidence) :
    review check_b064a02fb8d5_36 e = success check_b064a02fb8d5_36.mode ↔
    e.scope check_b064a02fb8d5_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b064a02fb8d5_36.authority = .yes ∧ e.version check_b064a02fb8d5_36.authority = .yes ∧
    route check_b064a02fb8d5_36 e = .yes ∧ e.performed check_b064a02fb8d5_36.act = .yes ∧
    e.conformity check_b064a02fb8d5_36.authority check_b064a02fb8d5_36.act = .yes :=
  success_iff check_b064a02fb8d5_36 e
example : tests check_b064a02fb8d5_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第四十三条（节选）　本市人民法院、人民检察院和司法行政机关经批准配备辅警的，参照本条例有关规定执行。
按参照援引核对办理
-/
def check_69c4d6e20a33_43 : Rule :=
  ⟨"本市人民法院、人民检察院和司法行政机关经批准配备辅警的，", "参照", "本条例有关规定", "执行", .analogous⟩
theorem rule_69c4d6e20a33_43 (e : Evidence) :
    review check_69c4d6e20a33_43 e = success check_69c4d6e20a33_43.mode ↔
    e.scope check_69c4d6e20a33_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_69c4d6e20a33_43.authority = .yes ∧ e.version check_69c4d6e20a33_43.authority = .yes ∧
    route check_69c4d6e20a33_43 e = .yes ∧ e.performed check_69c4d6e20a33_43.act = .yes ∧
    e.conformity check_69c4d6e20a33_43.authority check_69c4d6e20a33_43.act = .yes :=
  success_iff check_69c4d6e20a33_43 e
example : tests check_69c4d6e20a33_43 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第二十条（节选）　法律或者国务院规定需要进行招标投标的公路建设项目，应当按照规定进行招标投标。
按明文援引核对办理
-/
def check_a738fb39af4d_20 : Rule :=
  ⟨"法律或者国务院规定需要进行招标投标的公路建设项目，应当", "按照", "规定", "进行招标投标", .direct⟩
theorem rule_a738fb39af4d_20 (e : Evidence) :
    review check_a738fb39af4d_20 e = success check_a738fb39af4d_20.mode ↔
    e.scope check_a738fb39af4d_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a738fb39af4d_20.authority = .yes ∧ e.version check_a738fb39af4d_20.authority = .yes ∧
    route check_a738fb39af4d_20 e = .yes ∧ e.performed check_a738fb39af4d_20.act = .yes ∧
    e.conformity check_a738fb39af4d_20.authority check_a738fb39af4d_20.act = .yes :=
  success_iff check_a738fb39af4d_20 e
example : tests check_a738fb39af4d_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第三十二条（节选）　因公路养护作业影响车辆、行人通行或者通行安全的，养护作业单位应当依照本条例第二十六条的规定办理。
按明文援引核对办理
-/
def check_a738fb39af4d_32 : Rule :=
  ⟨"因公路养护作业影响车辆、行人通行或者通行安全的，养护作业单位应当", "依照", "本条例第二十六条的规定", "办理", .direct⟩
theorem rule_a738fb39af4d_32 (e : Evidence) :
    review check_a738fb39af4d_32 e = success check_a738fb39af4d_32.mode ↔
    e.scope check_a738fb39af4d_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a738fb39af4d_32.authority = .yes ∧ e.version check_a738fb39af4d_32.authority = .yes ∧
    route check_a738fb39af4d_32 e = .yes ∧ e.performed check_a738fb39af4d_32.act = .yes ∧
    e.conformity check_a738fb39af4d_32.authority check_a738fb39af4d_32.act = .yes :=
  success_iff check_a738fb39af4d_32 e
example : tests check_a738fb39af4d_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第五十八条（节选）　参保人员接受定点护理服务机构服务所发生的费用，属于长期护理保险基金支付范围的，由长期护理保险基金按照规定支付，其余部分由个人自负。
按明文援引核对办理
-/
def check_47edc0560861_58 : Rule :=
  ⟨"参保人员接受定点护理服务机构服务所发生的费用，属于长期护理保险基金支付范围的，由长期护理保险基金", "按照", "规定", "支付，其余部分由个人自负", .direct⟩
theorem rule_47edc0560861_58 (e : Evidence) :
    review check_47edc0560861_58 e = success check_47edc0560861_58.mode ↔
    e.scope check_47edc0560861_58.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_47edc0560861_58.authority = .yes ∧ e.version check_47edc0560861_58.authority = .yes ∧
    route check_47edc0560861_58 e = .yes ∧ e.performed check_47edc0560861_58.act = .yes ∧
    e.conformity check_47edc0560861_58.authority check_47edc0560861_58.act = .yes :=
  success_iff check_47edc0560861_58 e
example : tests check_47edc0560861_58 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第八十七条（节选）　地方性法规的修改或者废止的程序，按照本条例第二章、第三章和第七章的有关规定执行。
按明文援引核对办理
-/
def check_46784262d050_87 : Rule :=
  ⟨"地方性法规的修改或者废止的程序，", "按照", "本条例第二章、第三章和第七章的有关规定", "执行", .direct⟩
theorem rule_46784262d050_87 (e : Evidence) :
    review check_46784262d050_87 e = success check_46784262d050_87.mode ↔
    e.scope check_46784262d050_87.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_46784262d050_87.authority = .yes ∧ e.version check_46784262d050_87.authority = .yes ∧
    route check_46784262d050_87 e = .yes ∧ e.performed check_46784262d050_87.act = .yes ∧
    e.conformity check_46784262d050_87.authority check_46784262d050_87.act = .yes :=
  success_iff check_46784262d050_87 e
example : tests check_46784262d050_87 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第二条（节选）　本规定所称的台湾同胞投资，是指台湾同胞在台湾地区或者大陆其他区域、其他国家或者地区投资设立的公司、企业或者其他经济组织，以及个人作为投资者，在本市投资设立公司、企业以及其他经济组织，或者按照国家有关规定在本市的公司、企业以及其他经济组织投资参股的行为。
按明文援引核对办理
-/
def check_be7c0a20b66a_2 : Rule :=
  ⟨"本规定所称的台湾同胞投资，是指台湾同胞在台湾地区或者大陆其他区域、其他国家或者地区投资设立的公司、企业或者其他经济组织，以及个人作为投资者，在本市投资设立公司、企业以及其他经济组织，或者", "按照", "国家有关规定", "在本市的公司、企业以及其他经济组织投资参股的行为", .direct⟩
theorem rule_be7c0a20b66a_2 (e : Evidence) :
    review check_be7c0a20b66a_2 e = success check_be7c0a20b66a_2.mode ↔
    e.scope check_be7c0a20b66a_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_be7c0a20b66a_2.authority = .yes ∧ e.version check_be7c0a20b66a_2.authority = .yes ∧
    route check_be7c0a20b66a_2 e = .yes ∧ e.performed check_be7c0a20b66a_2.act = .yes ∧
    e.conformity check_be7c0a20b66a_2.authority check_be7c0a20b66a_2.act = .yes :=
  success_iff check_be7c0a20b66a_2 e
example : tests check_be7c0a20b66a_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第五十五条（节选）　在诉讼活动之外，司法鉴定机构开展本条例第四条第二款规定的鉴定业务的，参照本条例有关规定执行。
按参照援引核对办理
-/
def check_48d2c42b3aa9_55 : Rule :=
  ⟨"在诉讼活动之外，司法鉴定机构开展本条例第四条第二款规定的鉴定业务的，", "参照", "本条例有关规定", "执行", .analogous⟩
theorem rule_48d2c42b3aa9_55 (e : Evidence) :
    review check_48d2c42b3aa9_55 e = success check_48d2c42b3aa9_55.mode ↔
    e.scope check_48d2c42b3aa9_55.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_48d2c42b3aa9_55.authority = .yes ∧ e.version check_48d2c42b3aa9_55.authority = .yes ∧
    route check_48d2c42b3aa9_55 e = .yes ∧ e.performed check_48d2c42b3aa9_55.act = .yes ∧
    e.conformity check_48d2c42b3aa9_55.authority check_48d2c42b3aa9_55.act = .yes :=
  success_iff check_48d2c42b3aa9_55 e
example : tests check_48d2c42b3aa9_55 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第五十一条（节选）　常务委员会开展规范性文件备案审查的具体程序和要求等，依照监督法等有关法律、法规和本行政区域内有关规范性文件备案审查的规定执行。
按明文援引核对办理
-/
def check_c63def2813fc_51 : Rule :=
  ⟨"常务委员会开展规范性文件备案审查的具体程序和要求等，", "依照", "监督法等有关法律、法规和本行政区域内有关规范性文件备案审查的规定", "执行", .direct⟩
theorem rule_c63def2813fc_51 (e : Evidence) :
    review check_c63def2813fc_51 e = success check_c63def2813fc_51.mode ↔
    e.scope check_c63def2813fc_51.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c63def2813fc_51.authority = .yes ∧ e.version check_c63def2813fc_51.authority = .yes ∧
    route check_c63def2813fc_51 e = .yes ∧ e.performed check_c63def2813fc_51.act = .yes ∧
    e.conformity check_c63def2813fc_51.authority check_c63def2813fc_51.act = .yes :=
  success_iff check_c63def2813fc_51 e
example : tests check_c63def2813fc_51 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第八条（节选）　专家委员会按照本条例的规定，开展城市更新有关活动的评审、论证等工作，并为市、区人民政府的城市更新决策提供咨询意见。
按明文援引核对办理
-/
def check_6b4826a0ef79_8 : Rule :=
  ⟨"专家委员会", "按照", "本条例的规定", "开展城市更新有关活动的评审、论证等工作，并为市、区人民政府的城市更新决策提供咨询意见", .direct⟩
theorem rule_6b4826a0ef79_8 (e : Evidence) :
    review check_6b4826a0ef79_8 e = success check_6b4826a0ef79_8.mode ↔
    e.scope check_6b4826a0ef79_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6b4826a0ef79_8.authority = .yes ∧ e.version check_6b4826a0ef79_8.authority = .yes ∧
    route check_6b4826a0ef79_8 e = .yes ∧ e.performed check_6b4826a0ef79_8.act = .yes ∧
    e.conformity check_6b4826a0ef79_8.authority check_6b4826a0ef79_8.act = .yes :=
  success_iff check_6b4826a0ef79_8 e
example : tests check_6b4826a0ef79_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第二十七条（节选）　项目更新方案的意见征询、认定、公布等程序，参照本章规定执行。
按参照援引核对办理
-/
def check_6b4826a0ef79_27 : Rule :=
  ⟨"项目更新方案的意见征询、认定、公布等程序，", "参照", "本章规定", "执行", .analogous⟩
theorem rule_6b4826a0ef79_27 (e : Evidence) :
    review check_6b4826a0ef79_27 e = success check_6b4826a0ef79_27.mode ↔
    e.scope check_6b4826a0ef79_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6b4826a0ef79_27.authority = .yes ∧ e.version check_6b4826a0ef79_27.authority = .yes ∧
    route check_6b4826a0ef79_27 e = .yes ∧ e.performed check_6b4826a0ef79_27.act = .yes ∧
    e.conformity check_6b4826a0ef79_27.authority check_6b4826a0ef79_27.act = .yes :=
  success_iff check_6b4826a0ef79_27 e
example : tests check_6b4826a0ef79_27 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第五十二条（节选）　财政、审计等部门按照各自职责和有关规定，对城市更新中的国有资金使用情况进行监督。
按明文援引核对办理
-/
def check_6b4826a0ef79_52 : Rule :=
  ⟨"财政、审计等部门", "按照", "各自职责和有关规定", "对城市更新中的国有资金使用情况进行监督", .direct⟩
theorem rule_6b4826a0ef79_52 (e : Evidence) :
    review check_6b4826a0ef79_52 e = success check_6b4826a0ef79_52.mode ↔
    e.scope check_6b4826a0ef79_52.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6b4826a0ef79_52.authority = .yes ∧ e.version check_6b4826a0ef79_52.authority = .yes ∧
    route check_6b4826a0ef79_52 e = .yes ∧ e.performed check_6b4826a0ef79_52.act = .yes ∧
    e.conformity check_6b4826a0ef79_52.authority check_6b4826a0ef79_52.act = .yes :=
  success_iff check_6b4826a0ef79_52 e
example : tests check_6b4826a0ef79_52 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第二十三条（节选）　城管执法部门以及街道办事处、乡镇人民政府在行政执法活动中，对当事人弃留现场的物品，应当按照本条例第二十二条的规定处理。
按明文援引核对办理
-/
def check_36f69333fd7f_23 : Rule :=
  ⟨"城管执法部门以及街道办事处、乡镇人民政府在行政执法活动中，对当事人弃留现场的物品，应当", "按照", "本条例第二十二条的规定", "处理", .direct⟩
theorem rule_36f69333fd7f_23 (e : Evidence) :
    review check_36f69333fd7f_23 e = success check_36f69333fd7f_23.mode ↔
    e.scope check_36f69333fd7f_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_36f69333fd7f_23.authority = .yes ∧ e.version check_36f69333fd7f_23.authority = .yes ∧
    route check_36f69333fd7f_23 e = .yes ∧ e.performed check_36f69333fd7f_23.act = .yes ∧
    e.conformity check_36f69333fd7f_23.authority check_36f69333fd7f_23.act = .yes :=
  success_iff check_36f69333fd7f_23 e
example : tests check_36f69333fd7f_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第四十条（节选）　宗教活动场所和宗教建筑中属于文物保护单位、优秀历史建筑或者市级以上宗教重点保护单位的，由相关管理部门按照本市有关规定划定其保护范围和周边建设控制范围。
按明文援引核对办理
-/
def check_d24e8c610dab_40 : Rule :=
  ⟨"宗教活动场所和宗教建筑中属于文物保护单位、优秀历史建筑或者市级以上宗教重点保护单位的，由相关管理部门", "按照", "本市有关规定", "划定其保护范围和周边建设控制范围", .direct⟩
theorem rule_d24e8c610dab_40 (e : Evidence) :
    review check_d24e8c610dab_40 e = success check_d24e8c610dab_40.mode ↔
    e.scope check_d24e8c610dab_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d24e8c610dab_40.authority = .yes ∧ e.version check_d24e8c610dab_40.authority = .yes ∧
    route check_d24e8c610dab_40 e = .yes ∧ e.performed check_d24e8c610dab_40.act = .yes ∧
    e.conformity check_d24e8c610dab_40.authority check_d24e8c610dab_40.act = .yes :=
  success_iff check_d24e8c610dab_40 e
example : tests check_d24e8c610dab_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第十七条（节选）　理事长、理事、执行监事或者监事会成员，由成员大会依法从本社成员中选举产生，依照法律法规和章程的规定行使职权，对成员大会负责。
按明文援引核对办理
-/
def check_e04cbaf9dbe2_17 : Rule :=
  ⟨"理事长、理事、执行监事或者监事会成员，由成员大会依法从本社成员中选举产生，", "依照", "法律法规和章程的规定", "行使职权，对成员大会负责", .direct⟩
theorem rule_e04cbaf9dbe2_17 (e : Evidence) :
    review check_e04cbaf9dbe2_17 e = success check_e04cbaf9dbe2_17.mode ↔
    e.scope check_e04cbaf9dbe2_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e04cbaf9dbe2_17.authority = .yes ∧ e.version check_e04cbaf9dbe2_17.authority = .yes ∧
    route check_e04cbaf9dbe2_17 e = .yes ∧ e.performed check_e04cbaf9dbe2_17.act = .yes ∧
    e.conformity check_e04cbaf9dbe2_17.authority check_e04cbaf9dbe2_17.act = .yes :=
  success_iff check_e04cbaf9dbe2_17 e
example : tests check_e04cbaf9dbe2_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第十九条（节选）　农民专业合作社解散或者破产清算时，上述财产的处置按照国家和本市有关规定执行。
按明文援引核对办理
-/
def check_e04cbaf9dbe2_19 : Rule :=
  ⟨"农民专业合作社解散或者破产清算时，上述财产的处置", "按照", "国家和本市有关规定", "执行", .direct⟩
theorem rule_e04cbaf9dbe2_19 (e : Evidence) :
    review check_e04cbaf9dbe2_19 e = success check_e04cbaf9dbe2_19.mode ↔
    e.scope check_e04cbaf9dbe2_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e04cbaf9dbe2_19.authority = .yes ∧ e.version check_e04cbaf9dbe2_19.authority = .yes ∧
    route check_e04cbaf9dbe2_19 e = .yes ∧ e.performed check_e04cbaf9dbe2_19.act = .yes ∧
    e.conformity check_e04cbaf9dbe2_19.authority check_e04cbaf9dbe2_19.act = .yes :=
  success_iff check_e04cbaf9dbe2_19 e
example : tests check_e04cbaf9dbe2_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
原文节选
第三十五条（节选）　自行招募志愿者提供志愿服务的，参照本条例关于志愿服务组织开展志愿服务活动的规定执行。
按参照援引核对办理
-/
def check_bfa4b7a34e12_35 : Rule :=
  ⟨"自行招募志愿者提供志愿服务的，", "参照", "本条例关于志愿服务组织开展志愿服务活动的规定", "执行", .analogous⟩
theorem rule_bfa4b7a34e12_35 (e : Evidence) :
    review check_bfa4b7a34e12_35 e = success check_bfa4b7a34e12_35.mode ↔
    e.scope check_bfa4b7a34e12_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bfa4b7a34e12_35.authority = .yes ∧ e.version check_bfa4b7a34e12_35.authority = .yes ∧
    route check_bfa4b7a34e12_35 e = .yes ∧ e.performed check_bfa4b7a34e12_35.act = .yes ∧
    e.conformity check_bfa4b7a34e12_35.authority check_bfa4b7a34e12_35.act = .yes :=
  success_iff check_bfa4b7a34e12_35 e
example : tests check_bfa4b7a34e12_35 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第七十三条（节选）　在单位内部开展互助互济活动的，参照城乡社区组织开展群众性互助互济活动的有关规定执行。
按参照援引核对办理
-/
def check_c72788648042_73 : Rule :=
  ⟨"在单位内部开展互助互济活动的，", "参照", "城乡社区组织开展群众性互助互济活动的有关规定", "执行", .analogous⟩
theorem rule_c72788648042_73 (e : Evidence) :
    review check_c72788648042_73 e = success check_c72788648042_73.mode ↔
    e.scope check_c72788648042_73.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c72788648042_73.authority = .yes ∧ e.version check_c72788648042_73.authority = .yes ∧
    route check_c72788648042_73 e = .yes ∧ e.performed check_c72788648042_73.act = .yes ∧
    e.conformity check_c72788648042_73.authority check_c72788648042_73.act = .yes :=
  success_iff check_c72788648042_73 e
example : tests check_c72788648042_73 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第二十三条（节选）　城镇排水与污水处理设施竣工验收合格后，由市、区水务部门按照政府采购有关规定，确定符合条件的排水与污水处理设施运行维护单位。
按明文援引核对办理
-/
def check_efc9d9465cf8_23 : Rule :=
  ⟨"城镇排水与污水处理设施竣工验收合格后，由市、区水务部门", "按照", "政府采购有关规定", "确定符合条件的排水与污水处理设施运行维护单位", .direct⟩
theorem rule_efc9d9465cf8_23 (e : Evidence) :
    review check_efc9d9465cf8_23 e = success check_efc9d9465cf8_23.mode ↔
    e.scope check_efc9d9465cf8_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_efc9d9465cf8_23.authority = .yes ∧ e.version check_efc9d9465cf8_23.authority = .yes ∧
    route check_efc9d9465cf8_23 e = .yes ∧ e.performed check_efc9d9465cf8_23.act = .yes ∧
    e.conformity check_efc9d9465cf8_23.authority check_efc9d9465cf8_23.act = .yes :=
  success_iff check_efc9d9465cf8_23 e
example : tests check_efc9d9465cf8_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第三十二条（节选）　排水泵站运行维护单位应当按照规定编制泵站日常运行方案，明确泵站运行水位、泵机启停条件等要求，并报市或者区水务部门。
按明文援引核对办理
-/
def check_efc9d9465cf8_32 : Rule :=
  ⟨"排水泵站运行维护单位应当", "按照", "规定", "编制泵站日常运行方案，明确泵站运行水位、泵机启停条件等要求，并报市或者区水务部门", .direct⟩
theorem rule_efc9d9465cf8_32 (e : Evidence) :
    review check_efc9d9465cf8_32 e = success check_efc9d9465cf8_32.mode ↔
    e.scope check_efc9d9465cf8_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_efc9d9465cf8_32.authority = .yes ∧ e.version check_efc9d9465cf8_32.authority = .yes ∧
    route check_efc9d9465cf8_32 e = .yes ∧ e.performed check_efc9d9465cf8_32.act = .yes ∧
    e.conformity check_efc9d9465cf8_32.authority check_efc9d9465cf8_32.act = .yes :=
  success_iff check_efc9d9465cf8_32 e
example : tests check_efc9d9465cf8_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第二十九条（节选）　补选村民委员会成员，村民委员会应当事先向乡、镇人民政府报告，补选程序参照本办法规定办理。
按参照援引核对办理
-/
def check_c9dfe2428413_29 : Rule :=
  ⟨"补选村民委员会成员，村民委员会应当事先向乡、镇人民政府报告，补选程序", "参照", "本办法规定", "办理", .analogous⟩
theorem rule_c9dfe2428413_29 (e : Evidence) :
    review check_c9dfe2428413_29 e = success check_c9dfe2428413_29.mode ↔
    e.scope check_c9dfe2428413_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c9dfe2428413_29.authority = .yes ∧ e.version check_c9dfe2428413_29.authority = .yes ∧
    route check_c9dfe2428413_29 e = .yes ∧ e.performed check_c9dfe2428413_29.act = .yes ∧
    e.conformity check_c9dfe2428413_29.authority check_c9dfe2428413_29.act = .yes :=
  success_iff check_c9dfe2428413_29 e
example : tests check_c9dfe2428413_29 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第十四条（节选）　临时从事跨市的营业性水路货物运输、旅客运输的，按照本条例第十条规定办理。
按明文援引核对办理
-/
def check_8e8be50d9280_14 : Rule :=
  ⟨"临时从事跨市的营业性水路货物运输、旅客运输的，", "按照", "本条例第十条规定", "办理", .direct⟩
theorem rule_8e8be50d9280_14 (e : Evidence) :
    review check_8e8be50d9280_14 e = success check_8e8be50d9280_14.mode ↔
    e.scope check_8e8be50d9280_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8e8be50d9280_14.authority = .yes ∧ e.version check_8e8be50d9280_14.authority = .yes ∧
    route check_8e8be50d9280_14 e = .yes ∧ e.performed check_8e8be50d9280_14.act = .yes ∧
    e.conformity check_8e8be50d9280_14.authority check_8e8be50d9280_14.act = .yes :=
  success_iff check_8e8be50d9280_14 e
example : tests check_8e8be50d9280_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第三十四条（节选）　国内水路旅客运输运价，按照本条例第二十六条第一款的规定执行。
按明文援引核对办理
-/
def check_8e8be50d9280_34 : Rule :=
  ⟨"国内水路旅客运输运价，", "按照", "本条例第二十六条第一款的规定", "执行", .direct⟩
theorem rule_8e8be50d9280_34 (e : Evidence) :
    review check_8e8be50d9280_34 e = success check_8e8be50d9280_34.mode ↔
    e.scope check_8e8be50d9280_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8e8be50d9280_34.authority = .yes ∧ e.version check_8e8be50d9280_34.authority = .yes ∧
    route check_8e8be50d9280_34 e = .yes ∧ e.performed check_8e8be50d9280_34.act = .yes ∧
    e.conformity check_8e8be50d9280_34.authority check_8e8be50d9280_34.act = .yes :=
  success_iff check_8e8be50d9280_34 e
example : tests check_8e8be50d9280_34 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第四十八条（节选）　从事与香港特别行政区和澳门特别行政区、台湾地区之间的水路运输活动，参照本条例国际水路运输的规定执行。
按参照援引核对办理
-/
def check_8e8be50d9280_48 : Rule :=
  ⟨"从事与香港特别行政区和澳门特别行政区、台湾地区之间的水路运输活动，", "参照", "本条例国际水路运输的规定", "执行", .analogous⟩
theorem rule_8e8be50d9280_48 (e : Evidence) :
    review check_8e8be50d9280_48 e = success check_8e8be50d9280_48.mode ↔
    e.scope check_8e8be50d9280_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8e8be50d9280_48.authority = .yes ∧ e.version check_8e8be50d9280_48.authority = .yes ∧
    route check_8e8be50d9280_48 e = .yes ∧ e.performed check_8e8be50d9280_48.act = .yes ∧
    e.conformity check_8e8be50d9280_48.authority check_8e8be50d9280_48.act = .yes :=
  success_iff check_8e8be50d9280_48 e
example : tests check_8e8be50d9280_48 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第三十九条（节选）　固定污染源单位应当按照国家和本市的规定，向市或者区生态环境部门申请排污许可证。
按明文援引核对办理
-/
def check_5065a928fc91_39 : Rule :=
  ⟨"固定污染源单位应当", "按照", "国家和本市的规定", "向市或者区生态环境部门申请排污许可证", .direct⟩
theorem rule_5065a928fc91_39 (e : Evidence) :
    review check_5065a928fc91_39 e = success check_5065a928fc91_39.mode ↔
    e.scope check_5065a928fc91_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5065a928fc91_39.authority = .yes ∧ e.version check_5065a928fc91_39.authority = .yes ∧
    route check_5065a928fc91_39 e = .yes ∧ e.performed check_5065a928fc91_39.act = .yes ∧
    e.conformity check_5065a928fc91_39.authority check_5065a928fc91_39.act = .yes :=
  success_iff check_5065a928fc91_39 e
example : tests check_5065a928fc91_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第十三条（节选）　使用财政性资金设立的科学技术研究开发机构、高等学校可以按照相关规定将其职务科技成果的知识产权以及未形成知识产权的职务科技成果的使用、转让、投资等权利，全部或者部分赋予科技成果完成人，并同时与科技成果完成人约定科技成果转化收入的分配方式。
按明文援引核对办理
-/
def check_c4b09f2502ad_13 : Rule :=
  ⟨"使用财政性资金设立的科学技术研究开发机构、高等学校可以", "按照", "相关规定", "将其职务科技成果的知识产权以及未形成知识产权的职务科技成果的使用、转让、投资等权利，全部或者部分赋予科技成果完成人，并同时与科技成果完成人约定科技成果转化收入的分配方式", .direct⟩
theorem rule_c4b09f2502ad_13 (e : Evidence) :
    review check_c4b09f2502ad_13 e = success check_c4b09f2502ad_13.mode ↔
    e.scope check_c4b09f2502ad_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c4b09f2502ad_13.authority = .yes ∧ e.version check_c4b09f2502ad_13.authority = .yes ∧
    route check_c4b09f2502ad_13 e = .yes ∧ e.performed check_c4b09f2502ad_13.act = .yes ∧
    e.conformity check_c4b09f2502ad_13.authority check_c4b09f2502ad_13.act = .yes :=
  success_iff check_c4b09f2502ad_13 e
example : tests check_c4b09f2502ad_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第十一条（节选）　外商投资企业在开发区内使用土地，应按照国家和本市土地使用管理的规定办理。
按明文援引核对办理
-/
def check_7e9c7fa3b794_11 : Rule :=
  ⟨"外商投资企业在开发区内使用土地，应", "按照", "国家和本市土地使用管理的规定", "办理", .direct⟩
theorem rule_7e9c7fa3b794_11 (e : Evidence) :
    review check_7e9c7fa3b794_11 e = success check_7e9c7fa3b794_11.mode ↔
    e.scope check_7e9c7fa3b794_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7e9c7fa3b794_11.authority = .yes ∧ e.version check_7e9c7fa3b794_11.authority = .yes ∧
    route check_7e9c7fa3b794_11 e = .yes ∧ e.performed check_7e9c7fa3b794_11.act = .yes ∧
    e.conformity check_7e9c7fa3b794_11.authority check_7e9c7fa3b794_11.act = .yes :=
  success_iff check_7e9c7fa3b794_11 e
example : tests check_7e9c7fa3b794_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第十七条（节选）　开发区内的外商投资企业应按照国家和本市有关环境保护和劳动保护的规定，采取切实有效措施，防止环境污染，保证职工在安全、卫生的条件下工作。
按明文援引核对办理
-/
def check_7e9c7fa3b794_17 : Rule :=
  ⟨"开发区内的外商投资企业应", "按照", "国家和本市有关环境保护和劳动保护的规定", "采取切实有效措施，防止环境污染，保证职工在安全、卫生的条件下工作", .direct⟩
theorem rule_7e9c7fa3b794_17 (e : Evidence) :
    review check_7e9c7fa3b794_17 e = success check_7e9c7fa3b794_17.mode ↔
    e.scope check_7e9c7fa3b794_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7e9c7fa3b794_17.authority = .yes ∧ e.version check_7e9c7fa3b794_17.authority = .yes ∧
    route check_7e9c7fa3b794_17 e = .yes ∧ e.performed check_7e9c7fa3b794_17.act = .yes ∧
    e.conformity check_7e9c7fa3b794_17.authority check_7e9c7fa3b794_17.act = .yes :=
  success_iff check_7e9c7fa3b794_17 e
example : tests check_7e9c7fa3b794_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第二十九条（节选）　除前款规定的查询方式外，公民、法人和其他组织可以根据政府信息公开的规定，向市和区人民政府统计机构及有关部门提出申请。
按明文援引核对办理
-/
def check_09241ef1afe9_29 : Rule :=
  ⟨"除前款规定的查询方式外，公民、法人和其他组织可以", "根据", "政府信息公开的规定", "向市和区人民政府统计机构及有关部门提出申请", .direct⟩
theorem rule_09241ef1afe9_29 (e : Evidence) :
    review check_09241ef1afe9_29 e = success check_09241ef1afe9_29.mode ↔
    e.scope check_09241ef1afe9_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_09241ef1afe9_29.authority = .yes ∧ e.version check_09241ef1afe9_29.authority = .yes ∧
    route check_09241ef1afe9_29 e = .yes ∧ e.performed check_09241ef1afe9_29.act = .yes ∧
    e.conformity check_09241ef1afe9_29.authority check_09241ef1afe9_29.act = .yes :=
  success_iff check_09241ef1afe9_29 e
example : tests check_09241ef1afe9_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第四十三条（节选）　区域性、行业性职工代表大会的组织制度、议事规则、工作机构的职责等参照企事业单位职工代表大会的有关规定实施。
按参照援引核对办理
-/
def check_2e3e8cbd58a1_43 : Rule :=
  ⟨"区域性、行业性职工代表大会的组织制度、议事规则、工作机构的职责等", "参照", "企事业单位职工代表大会的有关规定", "实施", .analogous⟩
theorem rule_2e3e8cbd58a1_43 (e : Evidence) :
    review check_2e3e8cbd58a1_43 e = success check_2e3e8cbd58a1_43.mode ↔
    e.scope check_2e3e8cbd58a1_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2e3e8cbd58a1_43.authority = .yes ∧ e.version check_2e3e8cbd58a1_43.authority = .yes ∧
    route check_2e3e8cbd58a1_43 e = .yes ∧ e.performed check_2e3e8cbd58a1_43.act = .yes ∧
    e.conformity check_2e3e8cbd58a1_43.authority check_2e3e8cbd58a1_43.act = .yes :=
  success_iff check_2e3e8cbd58a1_43 e
example : tests check_2e3e8cbd58a1_43 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第二十三条（节选）　国际航行船舶排放压载水，应当采用压载水处理装置或者采取其他等效措施，对压载水进行灭活等处理，确保所排放压载水满足要求，并在排放前按照规定向船舶污染防治主管部门报告。
按明文援引核对办理
-/
def check_9a97b3fe4cc8_23 : Rule :=
  ⟨"国际航行船舶排放压载水，应当采用压载水处理装置或者采取其他等效措施，对压载水进行灭活等处理，确保所排放压载水满足要求，并在排放前", "按照", "规定", "向船舶污染防治主管部门报告", .direct⟩
theorem rule_9a97b3fe4cc8_23 (e : Evidence) :
    review check_9a97b3fe4cc8_23 e = success check_9a97b3fe4cc8_23.mode ↔
    e.scope check_9a97b3fe4cc8_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9a97b3fe4cc8_23.authority = .yes ∧ e.version check_9a97b3fe4cc8_23.authority = .yes ∧
    route check_9a97b3fe4cc8_23 e = .yes ∧ e.performed check_9a97b3fe4cc8_23.act = .yes ∧
    e.conformity check_9a97b3fe4cc8_23.authority check_9a97b3fe4cc8_23.act = .yes :=
  success_iff check_9a97b3fe4cc8_23 e
example : tests check_9a97b3fe4cc8_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第八条（节选）　街道办事处应当根据本条例的规定，制定和完善内部工作规则，明确议事、决策、执行等工作程序，建立岗位职责、业务培训、考核奖励等工作制度。
按明文援引核对办理
-/
def check_bc3d8a37042e_8 : Rule :=
  ⟨"街道办事处应当", "根据", "本条例的规定", "制定和完善内部工作规则，明确议事、决策、执行等工作程序，建立岗位职责、业务培训、考核奖励等工作制度", .direct⟩
theorem rule_bc3d8a37042e_8 (e : Evidence) :
    review check_bc3d8a37042e_8 e = success check_bc3d8a37042e_8.mode ↔
    e.scope check_bc3d8a37042e_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bc3d8a37042e_8.authority = .yes ∧ e.version check_bc3d8a37042e_8.authority = .yes ∧
    route check_bc3d8a37042e_8 e = .yes ∧ e.performed check_bc3d8a37042e_8.act = .yes ∧
    e.conformity check_bc3d8a37042e_8.authority check_bc3d8a37042e_8.act = .yes :=
  success_iff check_bc3d8a37042e_8 e
example : tests check_bc3d8a37042e_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第十五条（节选）　铁路建设工程竣工，应当按照有关规定组织验收，并由铁路运输企业进行运营安全评估。
按明文援引核对办理
-/
def check_3e5067337c17_15 : Rule :=
  ⟨"铁路建设工程竣工，应当", "按照", "有关规定", "组织验收，并由铁路运输企业进行运营安全评估", .direct⟩
theorem rule_3e5067337c17_15 (e : Evidence) :
    review check_3e5067337c17_15 e = success check_3e5067337c17_15.mode ↔
    e.scope check_3e5067337c17_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3e5067337c17_15.authority = .yes ∧ e.version check_3e5067337c17_15.authority = .yes ∧
    route check_3e5067337c17_15 e = .yes ∧ e.performed check_3e5067337c17_15.act = .yes ∧
    e.conformity check_3e5067337c17_15.authority check_3e5067337c17_15.act = .yes :=
  success_iff check_3e5067337c17_15 e
example : tests check_3e5067337c17_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第三十七条（节选）　区、县人民政府应当参照本市非物质文化遗产保护专项资金的相关规定，设立本级非物质文化遗产保护专项资金。
按参照援引核对办理
-/
def check_866ab8169fa6_37 : Rule :=
  ⟨"区、县人民政府应当", "参照", "本市非物质文化遗产保护专项资金的相关规定", "设立本级非物质文化遗产保护专项资金", .analogous⟩
theorem rule_866ab8169fa6_37 (e : Evidence) :
    review check_866ab8169fa6_37 e = success check_866ab8169fa6_37.mode ↔
    e.scope check_866ab8169fa6_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_866ab8169fa6_37.authority = .yes ∧ e.version check_866ab8169fa6_37.authority = .yes ∧
    route check_866ab8169fa6_37 e = .yes ∧ e.performed check_866ab8169fa6_37.act = .yes ∧
    e.conformity check_866ab8169fa6_37.authority check_866ab8169fa6_37.act = .yes :=
  success_iff check_866ab8169fa6_37 e
example : tests check_866ab8169fa6_37 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第十四条（节选）　吸收与创新项目属于高新技术成果转化的，或者在吸收高新技术基础上创新的成果转让取得收益的，按照国家和本市高新技术成果转化的规定，享受优惠。
按明文援引核对办理
-/
def check_c7d5c65f8696_14 : Rule :=
  ⟨"吸收与创新项目属于高新技术成果转化的，或者在吸收高新技术基础上创新的成果转让取得收益的，", "按照", "国家和本市高新技术成果转化的规定", "享受优惠", .direct⟩
theorem rule_c7d5c65f8696_14 (e : Evidence) :
    review check_c7d5c65f8696_14 e = success check_c7d5c65f8696_14.mode ↔
    e.scope check_c7d5c65f8696_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c7d5c65f8696_14.authority = .yes ∧ e.version check_c7d5c65f8696_14.authority = .yes ∧
    route check_c7d5c65f8696_14 e = .yes ∧ e.performed check_c7d5c65f8696_14.act = .yes ∧
    e.conformity check_c7d5c65f8696_14.authority check_c7d5c65f8696_14.act = .yes :=
  success_iff check_c7d5c65f8696_14 e
example : tests check_c7d5c65f8696_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第十九条（节选）　符合条件的出口企业对其自洋山港离境的集装箱货物，按照国家规定在启运港口岸出发时即可申请出口退税。
按明文援引核对办理
-/
def check_cfdad18b2283_19 : Rule :=
  ⟨"符合条件的出口企业对其自洋山港离境的集装箱货物，", "按照", "国家规定", "在启运港口岸出发时即可申请出口退税", .direct⟩
theorem rule_cfdad18b2283_19 (e : Evidence) :
    review check_cfdad18b2283_19 e = success check_cfdad18b2283_19.mode ↔
    e.scope check_cfdad18b2283_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cfdad18b2283_19.authority = .yes ∧ e.version check_cfdad18b2283_19.authority = .yes ∧
    route check_cfdad18b2283_19 e = .yes ∧ e.performed check_cfdad18b2283_19.act = .yes ∧
    e.conformity check_cfdad18b2283_19.authority check_cfdad18b2283_19.act = .yes :=
  success_iff check_cfdad18b2283_19 e
example : tests check_cfdad18b2283_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第五十三条（节选）　在自贸试验区登记设立的经营主体可以到自贸试验区外再投资或者开展业务，有专项规定要求办理相关手续的，按照规定办理。
按明文援引核对办理
-/
def check_61edc11408c6_53 : Rule :=
  ⟨"在自贸试验区登记设立的经营主体可以到自贸试验区外再投资或者开展业务，有专项规定要求办理相关手续的，", "按照", "规定", "办理", .direct⟩
theorem rule_61edc11408c6_53 (e : Evidence) :
    review check_61edc11408c6_53 e = success check_61edc11408c6_53.mode ↔
    e.scope check_61edc11408c6_53.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_61edc11408c6_53.authority = .yes ∧ e.version check_61edc11408c6_53.authority = .yes ∧
    route check_61edc11408c6_53 e = .yes ∧ e.performed check_61edc11408c6_53.act = .yes ∧
    e.conformity check_61edc11408c6_53.authority check_61edc11408c6_53.act = .yes :=
  success_iff check_61edc11408c6_53 e
example : tests check_61edc11408c6_53 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第五十九条（节选）　国家规定的自贸试验区投资、贸易、金融、税收等改革试点措施发生调整，或者国家规定其他区域改革试点措施可适用于自贸试验区的，按照相关规定执行。
按明文援引核对办理
-/
def check_61edc11408c6_59 : Rule :=
  ⟨"国家规定的自贸试验区投资、贸易、金融、税收等改革试点措施发生调整，或者国家规定其他区域改革试点措施可适用于自贸试验区的，", "按照", "相关规定", "执行", .direct⟩
theorem rule_61edc11408c6_59 (e : Evidence) :
    review check_61edc11408c6_59 e = success check_61edc11408c6_59.mode ↔
    e.scope check_61edc11408c6_59.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_61edc11408c6_59.authority = .yes ∧ e.version check_61edc11408c6_59.authority = .yes ∧
    route check_61edc11408c6_59 e = .yes ∧ e.performed check_61edc11408c6_59.act = .yes ∧
    e.conformity check_61edc11408c6_59.authority check_61edc11408c6_59.act = .yes :=
  success_iff check_61edc11408c6_59 e
example : tests check_61edc11408c6_59 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
