import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
原文节选
第十条（节选）　人大街道工委应当与街道办事处和派驻工作机构建立联系制度。
主语或事项与履行记录
-/
def check_0a8363e350aa_10 : Rule :=
  ⟨"人大街道工委", .subject, "应当与街道办事处和派驻工作机构建立联系制度"⟩
theorem rule_0a8363e350aa_10 (e : Evidence) :
    review check_0a8363e350aa_10 e = .supports ↔ e.scope check_0a8363e350aa_10.lead = .yes ∧
      e.subject check_0a8363e350aa_10.lead = .yes ∧ frameMatches check_0a8363e350aa_10 e = .yes ∧ e.excepted = .no ∧
      found check_0a8363e350aa_10 e true = true ∧ found check_0a8363e350aa_10 e false = false :=
  support_iff check_0a8363e350aa_10 e
example : tests check_0a8363e350aa_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第二十四条（节选）　忻州市人民政府、五台县人民政府、繁峙县人民政府、五台山管委会应当依托红色文化遗址，开展革命传统教育和爱国主义教育，挖掘、研究、整理红色资源的精神内涵和时代价值，传承和弘扬红色文化。
主语或事项与履行记录
-/
def check_92055c2e7f47_24 : Rule :=
  ⟨"忻州市人民政府、五台县人民政府、繁峙县人民政府、五台山管委会", .subject, "应当依托红色文化遗址，开展革命传统教育和爱国主义教育，挖掘、研究、整理红色资源的精神内涵和时代价值，传承和弘扬红色文化"⟩
theorem rule_92055c2e7f47_24 (e : Evidence) :
    review check_92055c2e7f47_24 e = .supports ↔ e.scope check_92055c2e7f47_24.lead = .yes ∧
      e.subject check_92055c2e7f47_24.lead = .yes ∧ frameMatches check_92055c2e7f47_24 e = .yes ∧ e.excepted = .no ∧
      found check_92055c2e7f47_24 e true = true ∧ found check_92055c2e7f47_24 e false = false :=
  support_iff check_92055c2e7f47_24 e
example : tests check_92055c2e7f47_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第二十一条（节选）　人才中介服务机构提供人事代理服务，应当与委托人签订人事代理合同，明确双方的权利和义务。
主语或事项与履行记录
-/
def check_e0cc60f4ad96_21 : Rule :=
  ⟨"人才中介服务机构提供人事代理服务，", .subject, "应当与委托人签订人事代理合同，明确双方的权利和义务"⟩
theorem rule_e0cc60f4ad96_21 (e : Evidence) :
    review check_e0cc60f4ad96_21 e = .supports ↔ e.scope check_e0cc60f4ad96_21.lead = .yes ∧
      e.subject check_e0cc60f4ad96_21.lead = .yes ∧ frameMatches check_e0cc60f4ad96_21 e = .yes ∧ e.excepted = .no ∧
      found check_e0cc60f4ad96_21 e true = true ∧ found check_e0cc60f4ad96_21 e false = false :=
  support_iff check_e0cc60f4ad96_21 e
example : tests check_e0cc60f4ad96_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第二十五条（节选）　举办人才交流会，应当按照管理权限由人事行政部门批准。
主语或事项与履行记录
-/
def check_e0cc60f4ad96_25 : Rule :=
  ⟨"举办人才交流会，", .subject, "应当按照管理权限由人事行政部门批准"⟩
theorem rule_e0cc60f4ad96_25 (e : Evidence) :
    review check_e0cc60f4ad96_25 e = .supports ↔ e.scope check_e0cc60f4ad96_25.lead = .yes ∧
      e.subject check_e0cc60f4ad96_25.lead = .yes ∧ frameMatches check_e0cc60f4ad96_25 e = .yes ∧ e.excepted = .no ∧
      found check_e0cc60f4ad96_25 e true = true ∧ found check_e0cc60f4ad96_25 e false = false :=
  support_iff check_e0cc60f4ad96_25 e
example : tests check_e0cc60f4ad96_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第三条（节选）　省人民代表大会及其常务委员会讨论、决定重大事项，应当充分发扬民主，严格依照法定程序，集体行使职权。
主语或事项与履行记录
-/
def check_d67a9f2765f5_3 : Rule :=
  ⟨"省人民代表大会及其常务委员会讨论、决定重大事项，", .subject, "应当充分发扬民主，严格依照法定程序，集体行使职权"⟩
theorem rule_d67a9f2765f5_3 (e : Evidence) :
    review check_d67a9f2765f5_3 e = .supports ↔ e.scope check_d67a9f2765f5_3.lead = .yes ∧
      e.subject check_d67a9f2765f5_3.lead = .yes ∧ frameMatches check_d67a9f2765f5_3 e = .yes ∧ e.excepted = .no ∧
      found check_d67a9f2765f5_3 e true = true ∧ found check_d67a9f2765f5_3 e false = false :=
  support_iff check_d67a9f2765f5_3 e
example : tests check_d67a9f2765f5_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第三条（节选）　常务委员会审议议案、决定问题，应当充分发扬民主，实行民主集中制原则。
主语或事项与履行记录
-/
def check_091aa65d4696_3 : Rule :=
  ⟨"常务委员会审议议案、决定问题，", .subject, "应当充分发扬民主，实行民主集中制原则"⟩
theorem rule_091aa65d4696_3 (e : Evidence) :
    review check_091aa65d4696_3 e = .supports ↔ e.scope check_091aa65d4696_3.lead = .yes ∧
      e.subject check_091aa65d4696_3.lead = .yes ∧ frameMatches check_091aa65d4696_3 e = .yes ∧ e.excepted = .no ∧
      found check_091aa65d4696_3 e true = true ∧ found check_091aa65d4696_3 e false = false :=
  support_iff check_091aa65d4696_3 e
example : tests check_091aa65d4696_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第二十四条（节选）　主席团由职工（代表）中的工人、技术人员、管理人员和企业领导人员组成;其中，工人、技术人员、管理人员应当超过半数。
主语或事项与履行记录
-/
def check_eae9ad3893a9_24 : Rule :=
  ⟨"主席团由职工（代表）中的工人、技术人员、管理人员和企业领导人员组成;其中，工人、技术人员、管理人员", .subject, "应当超过半数"⟩
theorem rule_eae9ad3893a9_24 (e : Evidence) :
    review check_eae9ad3893a9_24 e = .supports ↔ e.scope check_eae9ad3893a9_24.lead = .yes ∧
      e.subject check_eae9ad3893a9_24.lead = .yes ∧ frameMatches check_eae9ad3893a9_24 e = .yes ∧ e.excepted = .no ∧
      found check_eae9ad3893a9_24 e true = true ∧ found check_eae9ad3893a9_24 e false = false :=
  support_iff check_eae9ad3893a9_24 e
example : tests check_eae9ad3893a9_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第三十二条（节选）　企务公开主要通过职工（代表）大会进行;在职工（代表）大会闭会期间，应当通过企务公开栏、企业情况发布会和企业内部信息网络等形式进行。
办理场合与履行记录
-/
def check_eae9ad3893a9_32 : Rule :=
  ⟨"企务公开主要通过职工（代表）大会进行;在职工（代表）大会闭会期间，", .event, "应当通过企务公开栏、企业情况发布会和企业内部信息网络等形式进行"⟩
theorem rule_eae9ad3893a9_32 (e : Evidence) :
    review check_eae9ad3893a9_32 e = .supports ↔ e.scope check_eae9ad3893a9_32.lead = .yes ∧
      e.subject check_eae9ad3893a9_32.lead = .yes ∧ frameMatches check_eae9ad3893a9_32 e = .yes ∧ e.excepted = .no ∧
      found check_eae9ad3893a9_32 e true = true ∧ found check_eae9ad3893a9_32 e false = false :=
  support_iff check_eae9ad3893a9_32 e
example : tests check_eae9ad3893a9_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第三十八条（节选）　职工董事、职工监事的变更、罢免，应当由职工（代表）大会依照法定程序进行。
主语或事项与履行记录
-/
def check_eae9ad3893a9_38 : Rule :=
  ⟨"职工董事、职工监事的变更、罢免，", .subject, "应当由职工（代表）大会依照法定程序进行"⟩
theorem rule_eae9ad3893a9_38 (e : Evidence) :
    review check_eae9ad3893a9_38 e = .supports ↔ e.scope check_eae9ad3893a9_38.lead = .yes ∧
      e.subject check_eae9ad3893a9_38.lead = .yes ∧ frameMatches check_eae9ad3893a9_38 e = .yes ∧ e.excepted = .no ∧
      found check_eae9ad3893a9_38 e true = true ∧ found check_eae9ad3893a9_38 e false = false :=
  support_iff check_eae9ad3893a9_38 e
example : tests check_eae9ad3893a9_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第三十九条（节选）　公司董事会、监事会应当为职工董事、职工监事开展工作提供必要的条件。
主语或事项与履行记录
-/
def check_eae9ad3893a9_39 : Rule :=
  ⟨"公司董事会、监事会", .subject, "应当为职工董事、职工监事开展工作提供必要的条件"⟩
theorem rule_eae9ad3893a9_39 (e : Evidence) :
    review check_eae9ad3893a9_39 e = .supports ↔ e.scope check_eae9ad3893a9_39.lead = .yes ∧
      e.subject check_eae9ad3893a9_39.lead = .yes ∧ frameMatches check_eae9ad3893a9_39 e = .yes ∧ e.excepted = .no ∧
      found check_eae9ad3893a9_39 e true = true ∧ found check_eae9ad3893a9_39 e false = false :=
  support_iff check_eae9ad3893a9_39 e
example : tests check_eae9ad3893a9_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第二十三条（节选）　雁门关农牧交错带内设区的市、县（市、区）人民政府应当配套草地水利设施，选育及推广优质饲草作物品种，推行人工种草、粮草轮作、天然草地改良，开发农作物的藤蔓、秸秆、块根、块茎等农副资源和酒糟、醋糟等农副产品的饲用价值，支持饲草收储和加工，建立现代饲草产业发展体系。
主语或事项与履行记录
-/
def check_a060a236c9e1_23 : Rule :=
  ⟨"雁门关农牧交错带内设区的市、县（市、区）人民政府", .subject, "应当配套草地水利设施，选育及推广优质饲草作物品种，推行人工种草、粮草轮作、天然草地改良，开发农作物的藤蔓、秸秆、块根、块茎等农副资源和酒糟、醋糟等农副产品的饲用价值，支持饲草收储和加工，建立现代饲草产业发展体系"⟩
theorem rule_a060a236c9e1_23 (e : Evidence) :
    review check_a060a236c9e1_23 e = .supports ↔ e.scope check_a060a236c9e1_23.lead = .yes ∧
      e.subject check_a060a236c9e1_23.lead = .yes ∧ frameMatches check_a060a236c9e1_23 e = .yes ∧ e.excepted = .no ∧
      found check_a060a236c9e1_23 e true = true ∧ found check_a060a236c9e1_23 e false = false :=
  support_iff check_a060a236c9e1_23 e
example : tests check_a060a236c9e1_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第十四条（节选）　政府设立的公共图书馆应当在广场、商场、公共交通站点等人员流动较大的公共场所以及村（社区）、偏远地区配备自助服务设施、流动服务设施等，向公众提供便捷服务。
主语或事项与履行记录
-/
def check_64d1420e8d2b_14 : Rule :=
  ⟨"政府设立的公共图书馆", .subject, "应当在广场、商场、公共交通站点等人员流动较大的公共场所以及村（社区）、偏远地区配备自助服务设施、流动服务设施等，向公众提供便捷服务"⟩
theorem rule_64d1420e8d2b_14 (e : Evidence) :
    review check_64d1420e8d2b_14 e = .supports ↔ e.scope check_64d1420e8d2b_14.lead = .yes ∧
      e.subject check_64d1420e8d2b_14.lead = .yes ∧ frameMatches check_64d1420e8d2b_14 e = .yes ∧ e.excepted = .no ∧
      found check_64d1420e8d2b_14 e true = true ∧ found check_64d1420e8d2b_14 e false = false :=
  support_iff check_64d1420e8d2b_14 e
example : tests check_64d1420e8d2b_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第十条（节选）　国家机关、事业单位、社会团体、企业、民办非企业单位和个体经济组织招用农民工，应当公开、公正。
主语或事项与履行记录
-/
def check_18d161dd8ce5_10 : Rule :=
  ⟨"国家机关、事业单位、社会团体、企业、民办非企业单位和个体经济组织招用农民工，", .subject, "应当公开、公正"⟩
theorem rule_18d161dd8ce5_10 (e : Evidence) :
    review check_18d161dd8ce5_10 e = .supports ↔ e.scope check_18d161dd8ce5_10.lead = .yes ∧
      e.subject check_18d161dd8ce5_10.lead = .yes ∧ frameMatches check_18d161dd8ce5_10 e = .yes ∧ e.excepted = .no ∧
      found check_18d161dd8ce5_10 e true = true ∧ found check_18d161dd8ce5_10 e false = false :=
  support_iff check_18d161dd8ce5_10 e
example : tests check_18d161dd8ce5_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第三十一条（节选）　用人单位依法解除或者终止劳动合同时，应当结清并支付劳动者的工资、生活费以及拖欠的其他费用，出具解除或者终止劳动合同的证明。
办理场合与履行记录
-/
def check_7eb5d47f2ead_31 : Rule :=
  ⟨"用人单位依法解除或者终止劳动合同时，", .event, "应当结清并支付劳动者的工资、生活费以及拖欠的其他费用，出具解除或者终止劳动合同的证明"⟩
theorem rule_7eb5d47f2ead_31 (e : Evidence) :
    review check_7eb5d47f2ead_31 e = .supports ↔ e.scope check_7eb5d47f2ead_31.lead = .yes ∧
      e.subject check_7eb5d47f2ead_31.lead = .yes ∧ frameMatches check_7eb5d47f2ead_31 e = .yes ∧ e.excepted = .no ∧
      found check_7eb5d47f2ead_31 e true = true ∧ found check_7eb5d47f2ead_31 e false = false :=
  support_iff check_7eb5d47f2ead_31 e
example : tests check_7eb5d47f2ead_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第三十五条（节选）　各级人民代表大会代表候选人的名额，应当多于应选代表的名额。
主语或事项与履行记录
-/
def check_4d4f4eb0ccae_35 : Rule :=
  ⟨"各级人民代表大会代表候选人的名额，", .subject, "应当多于应选代表的名额"⟩
theorem rule_4d4f4eb0ccae_35 (e : Evidence) :
    review check_4d4f4eb0ccae_35 e = .supports ↔ e.scope check_4d4f4eb0ccae_35.lead = .yes ∧
      e.subject check_4d4f4eb0ccae_35.lead = .yes ∧ frameMatches check_4d4f4eb0ccae_35 e = .yes ∧ e.excepted = .no ∧
      found check_4d4f4eb0ccae_35 e true = true ∧ found check_4d4f4eb0ccae_35 e false = false :=
  support_iff check_4d4f4eb0ccae_35 e
example : tests check_4d4f4eb0ccae_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第十九条（节选）　县级以上人民政府对在地方志工作中做出突出贡献的单位、个人及优秀地方志成果，应当给予表彰和奖励。
主语或事项与履行记录
-/
def check_9b2b97be4d2e_19 : Rule :=
  ⟨"县级以上人民政府对在地方志工作中做出突出贡献的单位、个人及优秀地方志成果，", .subject, "应当给予表彰和奖励"⟩
theorem rule_9b2b97be4d2e_19 (e : Evidence) :
    review check_9b2b97be4d2e_19 e = .supports ↔ e.scope check_9b2b97be4d2e_19.lead = .yes ∧
      e.subject check_9b2b97be4d2e_19.lead = .yes ∧ frameMatches check_9b2b97be4d2e_19 e = .yes ∧ e.excepted = .no ∧
      found check_9b2b97be4d2e_19 e true = true ∧ found check_9b2b97be4d2e_19 e false = false :=
  support_iff check_9b2b97be4d2e_19 e
example : tests check_9b2b97be4d2e_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第十三条（节选）　生活垃圾焚烧处理设施选址应当避开生态保护红线区域、饮用水水源保护区域、永久基本农田集中区域和其他需要特别保护的区域。
主语或事项与履行记录
-/
def check_87fdbc05e6f0_13 : Rule :=
  ⟨"生活垃圾焚烧处理设施选址", .subject, "应当避开生态保护红线区域、饮用水水源保护区域、永久基本农田集中区域和其他需要特别保护的区域"⟩
theorem rule_87fdbc05e6f0_13 (e : Evidence) :
    review check_87fdbc05e6f0_13 e = .supports ↔ e.scope check_87fdbc05e6f0_13.lead = .yes ∧
      e.subject check_87fdbc05e6f0_13.lead = .yes ∧ frameMatches check_87fdbc05e6f0_13 e = .yes ∧ e.excepted = .no ∧
      found check_87fdbc05e6f0_13 e true = true ∧ found check_87fdbc05e6f0_13 e false = false :=
  support_iff check_87fdbc05e6f0_13 e
example : tests check_87fdbc05e6f0_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第二十八条（节选）　城市建成区内的钢铁、焦化、建材、化工、有色金属等高排放、高污染项目，应当限期完成改造、转型、搬迁或者退出。
主语或事项与履行记录
-/
def check_224eedd27f0b_28 : Rule :=
  ⟨"城市建成区内的钢铁、焦化、建材、化工、有色金属等高排放、高污染项目，", .subject, "应当限期完成改造、转型、搬迁或者退出"⟩
theorem rule_224eedd27f0b_28 (e : Evidence) :
    review check_224eedd27f0b_28 e = .supports ↔ e.scope check_224eedd27f0b_28.lead = .yes ∧
      e.subject check_224eedd27f0b_28.lead = .yes ∧ frameMatches check_224eedd27f0b_28 e = .yes ∧ e.excepted = .no ∧
      found check_224eedd27f0b_28 e true = true ∧ found check_224eedd27f0b_28 e false = false :=
  support_iff check_224eedd27f0b_28 e
example : tests check_224eedd27f0b_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第二十二条（节选）　地下矿山带班负责人应当与当班作业人员同时下井、同时升井。
主语或事项与履行记录
-/
def check_d5ea0dcba52e_22 : Rule :=
  ⟨"地下矿山带班负责人", .subject, "应当与当班作业人员同时下井、同时升井"⟩
theorem rule_d5ea0dcba52e_22 (e : Evidence) :
    review check_d5ea0dcba52e_22 e = .supports ↔ e.scope check_d5ea0dcba52e_22.lead = .yes ∧
      e.subject check_d5ea0dcba52e_22.lead = .yes ∧ frameMatches check_d5ea0dcba52e_22 e = .yes ∧ e.excepted = .no ∧
      found check_d5ea0dcba52e_22 e true = true ∧ found check_d5ea0dcba52e_22 e false = false :=
  support_iff check_d5ea0dcba52e_22 e
example : tests check_d5ea0dcba52e_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第二十条（节选）　全社会应当尊重教师。
主语或事项与履行记录
-/
def check_2a9cad52974b_20 : Rule :=
  ⟨"全社会", .subject, "应当尊重教师"⟩
theorem rule_2a9cad52974b_20 (e : Evidence) :
    review check_2a9cad52974b_20 e = .supports ↔ e.scope check_2a9cad52974b_20.lead = .yes ∧
      e.subject check_2a9cad52974b_20.lead = .yes ∧ frameMatches check_2a9cad52974b_20 e = .yes ∧ e.excepted = .no ∧
      found check_2a9cad52974b_20 e true = true ∧ found check_2a9cad52974b_20 e false = false :=
  support_iff check_2a9cad52974b_20 e
example : tests check_2a9cad52974b_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第三十二条（节选）　代表联络站（点）应当将代表联系群众与代表履职学习、专题调研、小组活动、代表向选民述职等活动有机结合，增强代表联系群众活动实效。
主语或事项与履行记录
-/
def check_7c3410b654ad_32 : Rule :=
  ⟨"代表联络站（点）", .subject, "应当将代表联系群众与代表履职学习、专题调研、小组活动、代表向选民述职等活动有机结合，增强代表联系群众活动实效"⟩
theorem rule_7c3410b654ad_32 (e : Evidence) :
    review check_7c3410b654ad_32 e = .supports ↔ e.scope check_7c3410b654ad_32.lead = .yes ∧
      e.subject check_7c3410b654ad_32.lead = .yes ∧ frameMatches check_7c3410b654ad_32 e = .yes ∧ e.excepted = .no ∧
      found check_7c3410b654ad_32 e true = true ∧ found check_7c3410b654ad_32 e false = false :=
  support_iff check_7c3410b654ad_32 e
example : tests check_7c3410b654ad_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第五条（节选）　省人民代表大会和归侨人数较多的设区的市、县（市、区）、乡（镇）的人民代表大会，应当有适当名额的归侨代表。
主语或事项与履行记录
-/
def check_17149e0ce26b_5 : Rule :=
  ⟨"省人民代表大会和归侨人数较多的设区的市、县（市、区）、乡（镇）的人民代表大会，", .subject, "应当有适当名额的归侨代表"⟩
theorem rule_17149e0ce26b_5 (e : Evidence) :
    review check_17149e0ce26b_5 e = .supports ↔ e.scope check_17149e0ce26b_5.lead = .yes ∧
      e.subject check_17149e0ce26b_5.lead = .yes ∧ frameMatches check_17149e0ce26b_5 e = .yes ∧ e.excepted = .no ∧
      found check_17149e0ce26b_5 e true = true ∧ found check_17149e0ce26b_5 e false = false :=
  support_iff check_17149e0ce26b_5 e
example : tests check_17149e0ce26b_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第二十四条（节选）　民办学校收取的费用，应当主要用于教育教学活动和改善办学条件。
主语或事项与履行记录
-/
def check_047247a013ef_24 : Rule :=
  ⟨"民办学校收取的费用，", .subject, "应当主要用于教育教学活动和改善办学条件"⟩
theorem rule_047247a013ef_24 (e : Evidence) :
    review check_047247a013ef_24 e = .supports ↔ e.scope check_047247a013ef_24.lead = .yes ∧
      e.subject check_047247a013ef_24.lead = .yes ∧ frameMatches check_047247a013ef_24 e = .yes ∧ e.excepted = .no ∧
      found check_047247a013ef_24 e true = true ∧ found check_047247a013ef_24 e false = false :=
  support_iff check_047247a013ef_24 e
example : tests check_047247a013ef_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第三条（节选）　科普是公益事业，是全社会的共同责任，社会各界都应当支持和组织参与科普活动。
主语或事项与履行记录
-/
def check_af2c12cd3728_3 : Rule :=
  ⟨"科普是公益事业，是全社会的共同责任，社会各界都", .subject, "应当支持和组织参与科普活动"⟩
theorem rule_af2c12cd3728_3 (e : Evidence) :
    review check_af2c12cd3728_3 e = .supports ↔ e.scope check_af2c12cd3728_3.lead = .yes ∧
      e.subject check_af2c12cd3728_3.lead = .yes ∧ frameMatches check_af2c12cd3728_3 e = .yes ∧ e.excepted = .no ∧
      found check_af2c12cd3728_3 e true = true ∧ found check_af2c12cd3728_3 e false = false :=
  support_iff check_af2c12cd3728_3 e
example : tests check_af2c12cd3728_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第二十二条（节选）　驾驶人在驾驶机动车时应当随身携带驾驶人信息卡。
办理场合与履行记录
-/
def check_4729a5747ba5_22 : Rule :=
  ⟨"驾驶人在驾驶机动车时", .event, "应当随身携带驾驶人信息卡"⟩
theorem rule_4729a5747ba5_22 (e : Evidence) :
    review check_4729a5747ba5_22 e = .supports ↔ e.scope check_4729a5747ba5_22.lead = .yes ∧
      e.subject check_4729a5747ba5_22.lead = .yes ∧ frameMatches check_4729a5747ba5_22 e = .yes ∧ e.excepted = .no ∧
      found check_4729a5747ba5_22 e true = true ∧ found check_4729a5747ba5_22 e false = false :=
  support_iff check_4729a5747ba5_22 e
example : tests check_4729a5747ba5_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第三条（节选）　高等教育应当以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，贯彻国家的教育方针，坚持为人民服务，为中国共产党治国理政服务，为巩固和发展中国特色社会主义制度服务，为改革开放和社会主义现代化建设服务。
主语或事项与履行记录
-/
def check_ebe976809862_3 : Rule :=
  ⟨"高等教育", .subject, "应当以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，贯彻国家的教育方针，坚持为人民服务，为中国共产党治国理政服务，为巩固和发展中国特色社会主义制度服务，为改革开放和社会主义现代化建设服务"⟩
theorem rule_ebe976809862_3 (e : Evidence) :
    review check_ebe976809862_3 e = .supports ↔ e.scope check_ebe976809862_3.lead = .yes ∧
      e.subject check_ebe976809862_3.lead = .yes ∧ frameMatches check_ebe976809862_3 e = .yes ∧ e.excepted = .no ∧
      found check_ebe976809862_3 e true = true ∧ found check_ebe976809862_3 e false = false :=
  support_iff check_ebe976809862_3 e
example : tests check_ebe976809862_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第二十五条（节选）　编制施工图设计文件，应当满足设备材料采购、非标准设备制作和施工的需要，并注明建设工程合理使用年限。
主语或事项与履行记录
-/
def check_b38087747f40_25 : Rule :=
  ⟨"编制施工图设计文件，", .subject, "应当满足设备材料采购、非标准设备制作和施工的需要，并注明建设工程合理使用年限"⟩
theorem rule_b38087747f40_25 (e : Evidence) :
    review check_b38087747f40_25 e = .supports ↔ e.scope check_b38087747f40_25.lead = .yes ∧
      e.subject check_b38087747f40_25.lead = .yes ∧ frameMatches check_b38087747f40_25 e = .yes ∧ e.excepted = .no ∧
      found check_b38087747f40_25 e true = true ∧ found check_b38087747f40_25 e false = false :=
  support_iff check_b38087747f40_25 e
example : tests check_b38087747f40_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第二十条（节选）　开发区应当创新人事和薪酬制度，实行领导班子任期制、岗位聘任制、绩效工资制，逐步建立专业化、市场化、国际化的管理运行机制。
主语或事项与履行记录
-/
def check_ce976d69f611_20 : Rule :=
  ⟨"开发区", .subject, "应当创新人事和薪酬制度，实行领导班子任期制、岗位聘任制、绩效工资制，逐步建立专业化、市场化、国际化的管理运行机制"⟩
theorem rule_ce976d69f611_20 (e : Evidence) :
    review check_ce976d69f611_20 e = .supports ↔ e.scope check_ce976d69f611_20.lead = .yes ∧
      e.subject check_ce976d69f611_20.lead = .yes ∧ frameMatches check_ce976d69f611_20 e = .yes ∧ e.excepted = .no ∧
      found check_ce976d69f611_20 e true = true ∧ found check_ce976d69f611_20 e false = false :=
  support_iff check_ce976d69f611_20 e
example : tests check_ce976d69f611_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第十条（节选）　受聘律师应当积极为依法行政和重大经济活动的依法运行提供及时、准确的法律服务。
主语或事项与履行记录
-/
def check_772230c88c82_10 : Rule :=
  ⟨"受聘律师", .subject, "应当积极为依法行政和重大经济活动的依法运行提供及时、准确的法律服务"⟩
theorem rule_772230c88c82_10 (e : Evidence) :
    review check_772230c88c82_10 e = .supports ↔ e.scope check_772230c88c82_10.lead = .yes ∧
      e.subject check_772230c88c82_10.lead = .yes ∧ frameMatches check_772230c88c82_10 e = .yes ∧ e.excepted = .no ∧
      found check_772230c88c82_10 e true = true ∧ found check_772230c88c82_10 e false = false :=
  support_iff check_772230c88c82_10 e
example : tests check_772230c88c82_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第十二条（节选）　律师应当认真、及时地收集与其所承办案件有关的证据材料。
主语或事项与履行记录
-/
def check_772230c88c82_12 : Rule :=
  ⟨"律师", .subject, "应当认真、及时地收集与其所承办案件有关的证据材料"⟩
theorem rule_772230c88c82_12 (e : Evidence) :
    review check_772230c88c82_12 e = .supports ↔ e.scope check_772230c88c82_12.lead = .yes ∧
      e.subject check_772230c88c82_12.lead = .yes ∧ frameMatches check_772230c88c82_12 e = .yes ∧ e.excepted = .no ∧
      found check_772230c88c82_12 e true = true ∧ found check_772230c88c82_12 e false = false :=
  support_iff check_772230c88c82_12 e
example : tests check_772230c88c82_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第二十一条（节选）　人民法院制作的调解书、裁定书、判决书应当载明参加诉讼律师的姓名、所在的律师事务所名称、律师的代理或者辩护意见及对其采纳或者不采纳的理由。
主语或事项与履行记录
-/
def check_772230c88c82_21 : Rule :=
  ⟨"人民法院制作的调解书、裁定书、判决书", .subject, "应当载明参加诉讼律师的姓名、所在的律师事务所名称、律师的代理或者辩护意见及对其采纳或者不采纳的理由"⟩
theorem rule_772230c88c82_21 (e : Evidence) :
    review check_772230c88c82_21 e = .supports ↔ e.scope check_772230c88c82_21.lead = .yes ∧
      e.subject check_772230c88c82_21.lead = .yes ∧ frameMatches check_772230c88c82_21 e = .yes ∧ e.excepted = .no ∧
      found check_772230c88c82_21 e true = true ∧ found check_772230c88c82_21 e false = false :=
  support_iff check_772230c88c82_21 e
example : tests check_772230c88c82_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第三十二条（节选）　慈善组织在投资资产管理产品时应当审慎选择，购买与本组织风险识别能力和风险承担能力相匹配的产品。
办理场合与履行记录
-/
def check_62dfd32adbe0_32 : Rule :=
  ⟨"慈善组织在投资资产管理产品时", .event, "应当审慎选择，购买与本组织风险识别能力和风险承担能力相匹配的产品"⟩
theorem rule_62dfd32adbe0_32 (e : Evidence) :
    review check_62dfd32adbe0_32 e = .supports ↔ e.scope check_62dfd32adbe0_32.lead = .yes ∧
      e.subject check_62dfd32adbe0_32.lead = .yes ∧ frameMatches check_62dfd32adbe0_32 e = .yes ∧ e.excepted = .no ∧
      found check_62dfd32adbe0_32 e true = true ∧ found check_62dfd32adbe0_32 e false = false :=
  support_iff check_62dfd32adbe0_32 e
example : tests check_62dfd32adbe0_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第十条（节选）　村民委员会换届选举期间，县（市、区）和乡（镇）应当成立村民委员会换届选举工作领导组。
办理场合与履行记录
-/
def check_f0dd1ae32a6b_10 : Rule :=
  ⟨"村民委员会换届选举期间，县（市、区）和乡（镇）", .event, "应当成立村民委员会换届选举工作领导组"⟩
theorem rule_f0dd1ae32a6b_10 (e : Evidence) :
    review check_f0dd1ae32a6b_10 e = .supports ↔ e.scope check_f0dd1ae32a6b_10.lead = .yes ∧
      e.subject check_f0dd1ae32a6b_10.lead = .yes ∧ frameMatches check_f0dd1ae32a6b_10 e = .yes ∧ e.excepted = .no ∧
      found check_f0dd1ae32a6b_10 e true = true ∧ found check_f0dd1ae32a6b_10 e false = false :=
  support_iff check_f0dd1ae32a6b_10 e
example : tests check_f0dd1ae32a6b_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第三十六条（节选）　监票人、唱票人、计票人应当核对选票，公开唱票和计票。
主语或事项与履行记录
-/
def check_f0dd1ae32a6b_36 : Rule :=
  ⟨"监票人、唱票人、计票人", .subject, "应当核对选票，公开唱票和计票"⟩
theorem rule_f0dd1ae32a6b_36 (e : Evidence) :
    review check_f0dd1ae32a6b_36 e = .supports ↔ e.scope check_f0dd1ae32a6b_36.lead = .yes ∧
      e.subject check_f0dd1ae32a6b_36.lead = .yes ∧ frameMatches check_f0dd1ae32a6b_36 e = .yes ∧ e.excepted = .no ∧
      found check_f0dd1ae32a6b_36 e true = true ∧ found check_f0dd1ae32a6b_36 e false = false :=
  support_iff check_f0dd1ae32a6b_36 e
example : tests check_f0dd1ae32a6b_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第十四条（节选）　档案馆应当与有关单位建立合作共享机制，收集、整理、保护、利用世界文化遗产、重要文物、非物质文化遗产、历史文化名城名镇名村、传统村落、传统手艺技能等的档案。
主语或事项与履行记录
-/
def check_41982529919a_14 : Rule :=
  ⟨"档案馆", .subject, "应当与有关单位建立合作共享机制，收集、整理、保护、利用世界文化遗产、重要文物、非物质文化遗产、历史文化名城名镇名村、传统村落、传统手艺技能等的档案"⟩
theorem rule_41982529919a_14 (e : Evidence) :
    review check_41982529919a_14 e = .supports ↔ e.scope check_41982529919a_14.lead = .yes ∧
      e.subject check_41982529919a_14.lead = .yes ∧ frameMatches check_41982529919a_14 e = .yes ∧ e.excepted = .no ∧
      found check_41982529919a_14 e true = true ∧ found check_41982529919a_14 e false = false :=
  support_iff check_41982529919a_14 e
example : tests check_41982529919a_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第三十四条（节选）　各级人民政府对参加新型农村社会养老保险个人缴费困难的农村残疾人，应当为其代缴养老保险费。
主语或事项与履行记录
-/
def check_1f7b732711b3_34 : Rule :=
  ⟨"各级人民政府对参加新型农村社会养老保险个人缴费困难的农村残疾人，", .subject, "应当为其代缴养老保险费"⟩
theorem rule_1f7b732711b3_34 (e : Evidence) :
    review check_1f7b732711b3_34 e = .supports ↔ e.scope check_1f7b732711b3_34.lead = .yes ∧
      e.subject check_1f7b732711b3_34.lead = .yes ∧ frameMatches check_1f7b732711b3_34 e = .yes ∧ e.excepted = .no ∧
      found check_1f7b732711b3_34 e true = true ∧ found check_1f7b732711b3_34 e false = false :=
  support_iff check_1f7b732711b3_34 e
example : tests check_1f7b732711b3_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第二十三条（节选）　民用建筑的公共走廊、楼梯等部位照明和建筑装饰性景观照明应当选用节能灯具，采用合理的控制方式，降低照明电耗。
主语或事项与履行记录
-/
def check_fe8bf1208709_23 : Rule :=
  ⟨"民用建筑的公共走廊、楼梯等部位照明和建筑装饰性景观照明", .subject, "应当选用节能灯具，采用合理的控制方式，降低照明电耗"⟩
theorem rule_fe8bf1208709_23 (e : Evidence) :
    review check_fe8bf1208709_23 e = .supports ↔ e.scope check_fe8bf1208709_23.lead = .yes ∧
      e.subject check_fe8bf1208709_23.lead = .yes ∧ frameMatches check_fe8bf1208709_23 e = .yes ∧ e.excepted = .no ∧
      found check_fe8bf1208709_23 e true = true ∧ found check_fe8bf1208709_23 e false = false :=
  support_iff check_fe8bf1208709_23 e
example : tests check_fe8bf1208709_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第二十二条（节选）　新建、扩建、改建建（构）筑物应当根据国家应对气候变化的要求，采取保护措施，减轻对气候环境的破坏，避免或者减轻热岛效应、风害、光污染和气体污染。
主语或事项与履行记录
-/
def check_8722c52b9c5c_22 : Rule :=
  ⟨"新建、扩建、改建建（构）筑物", .subject, "应当根据国家应对气候变化的要求，采取保护措施，减轻对气候环境的破坏，避免或者减轻热岛效应、风害、光污染和气体污染"⟩
theorem rule_8722c52b9c5c_22 (e : Evidence) :
    review check_8722c52b9c5c_22 e = .supports ↔ e.scope check_8722c52b9c5c_22.lead = .yes ∧
      e.subject check_8722c52b9c5c_22.lead = .yes ∧ frameMatches check_8722c52b9c5c_22 e = .yes ∧ e.excepted = .no ∧
      found check_8722c52b9c5c_22 e true = true ∧ found check_8722c52b9c5c_22 e false = false :=
  support_iff check_8722c52b9c5c_22 e
example : tests check_8722c52b9c5c_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第六条（节选）　开发、利用、节约、保护水资源，应当在综合科学考察和调查评价的基础上，制定流域、泉域、区域水资源综合规划和专业规划。
主语或事项与履行记录
-/
def check_1afa8a0a96d5_6 : Rule :=
  ⟨"开发、利用、节约、保护水资源，", .subject, "应当在综合科学考察和调查评价的基础上，制定流域、泉域、区域水资源综合规划和专业规划"⟩
theorem rule_1afa8a0a96d5_6 (e : Evidence) :
    review check_1afa8a0a96d5_6 e = .supports ↔ e.scope check_1afa8a0a96d5_6.lead = .yes ∧
      e.subject check_1afa8a0a96d5_6.lead = .yes ∧ frameMatches check_1afa8a0a96d5_6 e = .yes ∧ e.excepted = .no ∧
      found check_1afa8a0a96d5_6 e true = true ∧ found check_1afa8a0a96d5_6 e false = false :=
  support_iff check_1afa8a0a96d5_6 e
example : tests check_1afa8a0a96d5_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第二十六条（节选）　报废矿井、钻井或者取水井等，应当实施封井或者回填。
主语或事项与履行记录
-/
def check_65a5093646bd_26 : Rule :=
  ⟨"报废矿井、钻井或者取水井等，", .subject, "应当实施封井或者回填"⟩
theorem rule_65a5093646bd_26 (e : Evidence) :
    review check_65a5093646bd_26 e = .supports ↔ e.scope check_65a5093646bd_26.lead = .yes ∧
      e.subject check_65a5093646bd_26.lead = .yes ∧ frameMatches check_65a5093646bd_26 e = .yes ∧ e.excepted = .no ∧
      found check_65a5093646bd_26 e true = true ∧ found check_65a5093646bd_26 e false = false :=
  support_iff check_65a5093646bd_26 e
example : tests check_65a5093646bd_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第六条（节选）　广播、电视、报刊、互联网等媒体应当加强煤炭清洁高效利用促进相关知识的普及。
主语或事项与履行记录
-/
def check_0606e41092f9_6 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体", .subject, "应当加强煤炭清洁高效利用促进相关知识的普及"⟩
theorem rule_0606e41092f9_6 (e : Evidence) :
    review check_0606e41092f9_6 e = .supports ↔ e.scope check_0606e41092f9_6.lead = .yes ∧
      e.subject check_0606e41092f9_6.lead = .yes ∧ frameMatches check_0606e41092f9_6 e = .yes ∧ e.excepted = .no ∧
      found check_0606e41092f9_6 e true = true ∧ found check_0606e41092f9_6 e false = false :=
  support_iff check_0606e41092f9_6 e
example : tests check_0606e41092f9_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第二十一条（节选）　高瓦斯矿井、煤与瓦斯突出矿井应当配套建设瓦斯利用设施。
主语或事项与履行记录
-/
def check_0606e41092f9_21 : Rule :=
  ⟨"高瓦斯矿井、煤与瓦斯突出矿井", .subject, "应当配套建设瓦斯利用设施"⟩
theorem rule_0606e41092f9_21 (e : Evidence) :
    review check_0606e41092f9_21 e = .supports ↔ e.scope check_0606e41092f9_21.lead = .yes ∧
      e.subject check_0606e41092f9_21.lead = .yes ∧ frameMatches check_0606e41092f9_21 e = .yes ∧ e.excepted = .no ∧
      found check_0606e41092f9_21 e true = true ∧ found check_0606e41092f9_21 e false = false :=
  support_iff check_0606e41092f9_21 e
example : tests check_0606e41092f9_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第十三条（节选）　需要配套建设管道燃气设施的新建、改建、扩建工程，管道燃气设施应当与主体工程同步设计、同步施工、同步竣工验收、同步投入使用。
主语或事项与履行记录
-/
def check_4af4c06e380b_13 : Rule :=
  ⟨"需要配套建设管道燃气设施的新建、改建、扩建工程，管道燃气设施", .subject, "应当与主体工程同步设计、同步施工、同步竣工验收、同步投入使用"⟩
theorem rule_4af4c06e380b_13 (e : Evidence) :
    review check_4af4c06e380b_13 e = .supports ↔ e.scope check_4af4c06e380b_13.lead = .yes ∧
      e.subject check_4af4c06e380b_13.lead = .yes ∧ frameMatches check_4af4c06e380b_13 e = .yes ∧ e.excepted = .no ∧
      found check_4af4c06e380b_13 e true = true ∧ found check_4af4c06e380b_13 e false = false :=
  support_iff check_4af4c06e380b_13 e
example : tests check_4af4c06e380b_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第四条（节选）　行政执法机关执行法律、法规、规章，应当各司其职，密切配合。
主语或事项与履行记录
-/
def check_c7eb78371378_4 : Rule :=
  ⟨"行政执法机关执行法律、法规、规章，", .subject, "应当各司其职，密切配合"⟩
theorem rule_c7eb78371378_4 (e : Evidence) :
    review check_c7eb78371378_4 e = .supports ↔ e.scope check_c7eb78371378_4.lead = .yes ∧
      e.subject check_c7eb78371378_4.lead = .yes ∧ frameMatches check_c7eb78371378_4 e = .yes ∧ e.excepted = .no ∧
      found check_c7eb78371378_4 e true = true ∧ found check_c7eb78371378_4 e false = false :=
  support_iff check_c7eb78371378_4 e
example : tests check_c7eb78371378_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第十四条（节选）　各类企业职工和个体工商户的雇工因见义勇为负伤、致残、牺牲的，所在单位、本人或者其直系亲属、工会组织应当持县（市、区）人民政府确定的主管部门出具的见义勇为确认书，依法向劳动和社会保障部门提出视同工伤认定的申请。
前件与履行记录
-/
def check_bc1593e02c5e_14 : Rule :=
  ⟨"各类企业职工和个体工商户的雇工因见义勇为负伤、致残、牺牲的，所在单位、本人或者其直系亲属、工会组织", .condition, "应当持县（市、区）人民政府确定的主管部门出具的见义勇为确认书，依法向劳动和社会保障部门提出视同工伤认定的申请"⟩
theorem rule_bc1593e02c5e_14 (e : Evidence) :
    review check_bc1593e02c5e_14 e = .supports ↔ e.scope check_bc1593e02c5e_14.lead = .yes ∧
      e.subject check_bc1593e02c5e_14.lead = .yes ∧ frameMatches check_bc1593e02c5e_14 e = .yes ∧ e.excepted = .no ∧
      found check_bc1593e02c5e_14 e true = true ∧ found check_bc1593e02c5e_14 e false = false :=
  support_iff check_bc1593e02c5e_14 e
example : tests check_bc1593e02c5e_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第十四条（节选）　制造计量器具，应当在计量器具或者其包装物上标明《制造计量器具许可证》标志及编号、品名、厂名、厂址。
主语或事项与履行记录
-/
def check_e2127be64680_14 : Rule :=
  ⟨"制造计量器具，", .subject, "应当在计量器具或者其包装物上标明《制造计量器具许可证》标志及编号、品名、厂名、厂址"⟩
theorem rule_e2127be64680_14 (e : Evidence) :
    review check_e2127be64680_14 e = .supports ↔ e.scope check_e2127be64680_14.lead = .yes ∧
      e.subject check_e2127be64680_14.lead = .yes ∧ frameMatches check_e2127be64680_14 e = .yes ∧ e.excepted = .no ∧
      found check_e2127be64680_14 e true = true ∧ found check_e2127be64680_14 e false = false :=
  support_iff check_e2127be64680_14 e
example : tests check_e2127be64680_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第二十九条（节选）　通信设施周围应当设立安全保护区。
主语或事项与履行记录
-/
def check_c877cf91a0ca_29 : Rule :=
  ⟨"通信设施周围", .subject, "应当设立安全保护区"⟩
theorem rule_c877cf91a0ca_29 (e : Evidence) :
    review check_c877cf91a0ca_29 e = .supports ↔ e.scope check_c877cf91a0ca_29.lead = .yes ∧
      e.subject check_c877cf91a0ca_29.lead = .yes ∧ frameMatches check_c877cf91a0ca_29 e = .yes ∧ e.excepted = .no ∧
      found check_c877cf91a0ca_29 e true = true ∧ found check_c877cf91a0ca_29 e false = false :=
  support_iff check_c877cf91a0ca_29 e
example : tests check_c877cf91a0ca_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第三十条（节选）　黄河流域水资源利用，应当坚持节水优先、统筹兼顾、集约使用、精打细算，优先满足城乡居民生活用水，保障基本生态用水，统筹生产用水。
主语或事项与履行记录
-/
def check_e0ce3311300c_30 : Rule :=
  ⟨"黄河流域水资源利用，", .subject, "应当坚持节水优先、统筹兼顾、集约使用、精打细算，优先满足城乡居民生活用水，保障基本生态用水，统筹生产用水"⟩
theorem rule_e0ce3311300c_30 (e : Evidence) :
    review check_e0ce3311300c_30 e = .supports ↔ e.scope check_e0ce3311300c_30.lead = .yes ∧
      e.subject check_e0ce3311300c_30.lead = .yes ∧ frameMatches check_e0ce3311300c_30 e = .yes ∧ e.excepted = .no ∧
      found check_e0ce3311300c_30 e true = true ∧ found check_e0ce3311300c_30 e false = false :=
  support_iff check_e0ce3311300c_30 e
example : tests check_e0ce3311300c_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
