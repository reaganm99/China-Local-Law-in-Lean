import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第五条（节选）　产业园区应当发挥改革创新先行园区功能，复制推广自由贸易试验区经验和政策，借鉴国际投资贸易新规则和国际惯例，探索建立符合投资便利化、贸易自由化、金融国际化和管理法治化要求的管理体制和机制。
明确要求的主语或事项与履行记录
-/
def check_d28d182bb973_5 : Rule :=
  ⟨"产业园区", .subject, "应当发挥改革创新先行园区功能，复制推广自由贸易试验区经验和政策，借鉴国际投资贸易新规则和国际惯例，探索建立符合投资便利化、贸易自由化、金融国际化和管理法治化要求的管理体制和机制"⟩
theorem rule_d28d182bb973_5 (e : Evidence) :
    review check_d28d182bb973_5 e = .supports ↔ e.scope check_d28d182bb973_5.lead = .yes ∧
      e.subject check_d28d182bb973_5.lead = .yes ∧ frameMatches check_d28d182bb973_5 e = .yes ∧ e.excepted = .no ∧
      found check_d28d182bb973_5 e true = true ∧ found check_d28d182bb973_5 e false = false :=
  support_iff check_d28d182bb973_5 e
example : tests check_d28d182bb973_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第二条（节选）　自治区各级机关、企事业单位、社会团体、中央驻桂单位以及个人从事与自贸试验区有关的活动，应当遵守本条例。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_2 : Rule :=
  ⟨"自治区各级机关、企事业单位、社会团体、中央驻桂单位以及个人从事与自贸试验区有关的活动，", .subject, "应当遵守本条例"⟩
theorem rule_c0adb6b0108b_2 (e : Evidence) :
    review check_c0adb6b0108b_2 e = .supports ↔ e.scope check_c0adb6b0108b_2.lead = .yes ∧
      e.subject check_c0adb6b0108b_2.lead = .yes ∧ frameMatches check_c0adb6b0108b_2 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_2 e true = true ∧ found check_c0adb6b0108b_2 e false = false :=
  support_iff check_c0adb6b0108b_2 e
example : tests check_c0adb6b0108b_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第三条（节选）　自贸试验区应当积极探索建设自由贸易港。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_3 : Rule :=
  ⟨"自贸试验区", .subject, "应当积极探索建设自由贸易港"⟩
theorem rule_c0adb6b0108b_3 (e : Evidence) :
    review check_c0adb6b0108b_3 e = .supports ↔ e.scope check_c0adb6b0108b_3.lead = .yes ∧
      e.subject check_c0adb6b0108b_3.lead = .yes ∧ frameMatches check_c0adb6b0108b_3 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_3 e true = true ∧ found check_c0adb6b0108b_3 e false = false :=
  support_iff check_c0adb6b0108b_3 e
example : tests check_c0adb6b0108b_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第五条（节选）　自贸试验区应当制定、实施有效措施，有针对性地防范化解贸易、投资、金融、数据流动、人员流动、生态环境、公共卫生、安全生产等领域重大风险。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_5 : Rule :=
  ⟨"自贸试验区", .subject, "应当制定、实施有效措施，有针对性地防范化解贸易、投资、金融、数据流动、人员流动、生态环境、公共卫生、安全生产等领域重大风险"⟩
theorem rule_c0adb6b0108b_5 (e : Evidence) :
    review check_c0adb6b0108b_5 e = .supports ↔ e.scope check_c0adb6b0108b_5.lead = .yes ∧
      e.subject check_c0adb6b0108b_5.lead = .yes ∧ frameMatches check_c0adb6b0108b_5 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_5 e true = true ∧ found check_c0adb6b0108b_5 e false = false :=
  support_iff check_c0adb6b0108b_5 e
example : tests check_c0adb6b0108b_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第六条（节选）　对在自贸试验区建设和改革创新中作出突出贡献的单位和个人，应当按照有关规定给予表彰和奖励。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_6 : Rule :=
  ⟨"对在自贸试验区建设和改革创新中作出突出贡献的单位和个人，", .subject, "应当按照有关规定给予表彰和奖励"⟩
theorem rule_c0adb6b0108b_6 (e : Evidence) :
    review check_c0adb6b0108b_6 e = .supports ↔ e.scope check_c0adb6b0108b_6.lead = .yes ∧
      e.subject check_c0adb6b0108b_6.lead = .yes ∧ frameMatches check_c0adb6b0108b_6 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_6 e true = true ∧ found check_c0adb6b0108b_6 e false = false :=
  support_iff check_c0adb6b0108b_6 e
example : tests check_c0adb6b0108b_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第九条（节选）　自贸试验区应当按照统筹管理、分级负责的原则，建立权责明确、精简高效、科学合理、运转协调的管理体制，持续推进自贸试验区治理体系和治理能力的现代化。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_9 : Rule :=
  ⟨"自贸试验区", .subject, "应当按照统筹管理、分级负责的原则，建立权责明确、精简高效、科学合理、运转协调的管理体制，持续推进自贸试验区治理体系和治理能力的现代化"⟩
theorem rule_c0adb6b0108b_9 (e : Evidence) :
    review check_c0adb6b0108b_9 e = .supports ↔ e.scope check_c0adb6b0108b_9.lead = .yes ∧
      e.subject check_c0adb6b0108b_9.lead = .yes ∧ frameMatches check_c0adb6b0108b_9 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_9 e true = true ∧ found check_c0adb6b0108b_9 e false = false :=
  support_iff check_c0adb6b0108b_9 e
example : tests check_c0adb6b0108b_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第十一条（节选）　各片区所在地设区的市人民政府对片区建设负有主体责任，应当加强对自贸试验区建设的组织领导，将自贸试验区的发展纳入国民经济和社会发展规划，制定自贸试验区发展规划和政策措施，保障片区发展所需的资金、用地、组织、人才等，支持片区改革创新，探索和推进各类园区、开放平台协同发展，促进产城融合。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_11 : Rule :=
  ⟨"各片区所在地设区的市人民政府对片区建设负有主体责任，", .subject, "应当加强对自贸试验区建设的组织领导，将自贸试验区的发展纳入国民经济和社会发展规划，制定自贸试验区发展规划和政策措施，保障片区发展所需的资金、用地、组织、人才等，支持片区改革创新，探索和推进各类园区、开放平台协同发展，促进产城融合"⟩
theorem rule_c0adb6b0108b_11 (e : Evidence) :
    review check_c0adb6b0108b_11 e = .supports ↔ e.scope check_c0adb6b0108b_11.lead = .yes ∧
      e.subject check_c0adb6b0108b_11.lead = .yes ∧ frameMatches check_c0adb6b0108b_11 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_11 e true = true ∧ found check_c0adb6b0108b_11 e false = false :=
  support_iff check_c0adb6b0108b_11 e
set_option maxRecDepth 4096 in
example : tests check_c0adb6b0108b_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第二十一条（节选）　自贸试验区应当建立统一的市场主体维权服务平台，建立投诉工作机制和便利、畅通的投诉渠道，快速受理企业、个人的投诉和举报，并按照有关规定反馈处理结果。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_21 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立统一的市场主体维权服务平台，建立投诉工作机制和便利、畅通的投诉渠道，快速受理企业、个人的投诉和举报，并按照有关规定反馈处理结果"⟩
theorem rule_c0adb6b0108b_21 (e : Evidence) :
    review check_c0adb6b0108b_21 e = .supports ↔ e.scope check_c0adb6b0108b_21.lead = .yes ∧
      e.subject check_c0adb6b0108b_21.lead = .yes ∧ frameMatches check_c0adb6b0108b_21 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_21 e true = true ∧ found check_c0adb6b0108b_21 e false = false :=
  support_iff check_c0adb6b0108b_21 e
example : tests check_c0adb6b0108b_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第二十四条（节选）　自贸试验区应当建立健全外商投资信息报告制度，建立境内外追偿保障机制，配合国家有关部门做好外商投资国家安全审查工作。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_24 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立健全外商投资信息报告制度，建立境内外追偿保障机制，配合国家有关部门做好外商投资国家安全审查工作"⟩
theorem rule_c0adb6b0108b_24 (e : Evidence) :
    review check_c0adb6b0108b_24 e = .supports ↔ e.scope check_c0adb6b0108b_24.lead = .yes ∧
      e.subject check_c0adb6b0108b_24.lead = .yes ∧ frameMatches check_c0adb6b0108b_24 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_24 e true = true ∧ found check_c0adb6b0108b_24 e false = false :=
  support_iff check_c0adb6b0108b_24 e
example : tests check_c0adb6b0108b_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第二十五条（节选）　自贸试验区应当对标国际通行规则，实施高水平的贸易自由化便利化措施，按照通关便利、安全高效的要求，压缩口岸通关时间，优化监管模式和程序，提高通关效率，降低进出口环节合规成本。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_25 : Rule :=
  ⟨"自贸试验区", .subject, "应当对标国际通行规则，实施高水平的贸易自由化便利化措施，按照通关便利、安全高效的要求，压缩口岸通关时间，优化监管模式和程序，提高通关效率，降低进出口环节合规成本"⟩
theorem rule_c0adb6b0108b_25 (e : Evidence) :
    review check_c0adb6b0108b_25 e = .supports ↔ e.scope check_c0adb6b0108b_25.lead = .yes ∧
      e.subject check_c0adb6b0108b_25.lead = .yes ∧ frameMatches check_c0adb6b0108b_25 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_25 e true = true ∧ found check_c0adb6b0108b_25 e false = false :=
  support_iff check_c0adb6b0108b_25 e
example : tests check_c0adb6b0108b_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第三十三条（节选）　自贸试验区应当充分发挥广西面向东盟的平台、机制、贸易、物流、信息、金融优势，探索发展离岸贸易、转口贸易，支持过境贸易发展。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_33 : Rule :=
  ⟨"自贸试验区", .subject, "应当充分发挥广西面向东盟的平台、机制、贸易、物流、信息、金融优势，探索发展离岸贸易、转口贸易，支持过境贸易发展"⟩
theorem rule_c0adb6b0108b_33 (e : Evidence) :
    review check_c0adb6b0108b_33 e = .supports ↔ e.scope check_c0adb6b0108b_33.lead = .yes ∧
      e.subject check_c0adb6b0108b_33.lead = .yes ∧ frameMatches check_c0adb6b0108b_33 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_33 e true = true ∧ found check_c0adb6b0108b_33 e false = false :=
  support_iff check_c0adb6b0108b_33 e
example : tests check_c0adb6b0108b_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第三十四条（节选）　自贸试验区应当与面向东盟的金融开放门户建设协同推进，深化以人民币面向东盟跨区域使用为重点的金融改革，推动人民币与东盟国家货币通过银行间市场区域挂牌交易，完善货币现钞跨境调运机制。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_34 : Rule :=
  ⟨"自贸试验区", .subject, "应当与面向东盟的金融开放门户建设协同推进，深化以人民币面向东盟跨区域使用为重点的金融改革，推动人民币与东盟国家货币通过银行间市场区域挂牌交易，完善货币现钞跨境调运机制"⟩
theorem rule_c0adb6b0108b_34 (e : Evidence) :
    review check_c0adb6b0108b_34 e = .supports ↔ e.scope check_c0adb6b0108b_34.lead = .yes ∧
      e.subject check_c0adb6b0108b_34.lead = .yes ∧ frameMatches check_c0adb6b0108b_34 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_34 e true = true ∧ found check_c0adb6b0108b_34 e false = false :=
  support_iff check_c0adb6b0108b_34 e
example : tests check_c0adb6b0108b_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第三十五条（节选）　自贸试验区应当按照风险可控、服务实体经济的原则，扩大金融领域对外开放，支持符合条件的民营资本在自贸试验区内依法合规设立银行保险机构，参股设立中外合资银行和保险机构。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_35 : Rule :=
  ⟨"自贸试验区", .subject, "应当按照风险可控、服务实体经济的原则，扩大金融领域对外开放，支持符合条件的民营资本在自贸试验区内依法合规设立银行保险机构，参股设立中外合资银行和保险机构"⟩
theorem rule_c0adb6b0108b_35 (e : Evidence) :
    review check_c0adb6b0108b_35 e = .supports ↔ e.scope check_c0adb6b0108b_35.lead = .yes ∧
      e.subject check_c0adb6b0108b_35.lead = .yes ∧ frameMatches check_c0adb6b0108b_35 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_35 e true = true ∧ found check_c0adb6b0108b_35 e false = false :=
  support_iff check_c0adb6b0108b_35 e
example : tests check_c0adb6b0108b_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第三十九条（节选）　金融管理部门应当加强对金融风险的监测与评估，建立与自贸试验区金融业务发展相适应的资金流动监测预警和风险防范机制。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_39 : Rule :=
  ⟨"金融管理部门", .subject, "应当加强对金融风险的监测与评估，建立与自贸试验区金融业务发展相适应的资金流动监测预警和风险防范机制"⟩
theorem rule_c0adb6b0108b_39 (e : Evidence) :
    review check_c0adb6b0108b_39 e = .supports ↔ e.scope check_c0adb6b0108b_39.lead = .yes ∧
      e.subject check_c0adb6b0108b_39.lead = .yes ∧ frameMatches check_c0adb6b0108b_39 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_39 e true = true ∧ found check_c0adb6b0108b_39 e false = false :=
  support_iff check_c0adb6b0108b_39 e
example : tests check_c0adb6b0108b_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第四十条（节选）　自贸试验区应当积极落实国家签署的各类多双边经贸合作协议，服务和融入“一带一路”建设、粤港澳大湾区，在中国—东盟自由贸易区、区域全面经济伙伴关系、澜沧江—湄公河合作等区域、次区域框架下先行先试，探索建立健全多双边经贸合作机制和创新经贸规则，引领面向东盟的开放合作，服务以国内大循环为主体、国内国际双循环相互促进的新发展格局。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_40 : Rule :=
  ⟨"自贸试验区", .subject, "应当积极落实国家签署的各类多双边经贸合作协议，服务和融入“一带一路”建设、粤港澳大湾区，在中国—东盟自由贸易区、区域全面经济伙伴关系、澜沧江—湄公河合作等区域、次区域框架下先行先试，探索建立健全多双边经贸合作机制和创新经贸规则，引领面向东盟的开放合作，服务以国内大循环为主体、国内国际双循环相互促进的新发展格局"⟩
theorem rule_c0adb6b0108b_40 (e : Evidence) :
    review check_c0adb6b0108b_40 e = .supports ↔ e.scope check_c0adb6b0108b_40.lead = .yes ∧
      e.subject check_c0adb6b0108b_40.lead = .yes ∧ frameMatches check_c0adb6b0108b_40 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_40 e true = true ∧ found check_c0adb6b0108b_40 e false = false :=
  support_iff check_c0adb6b0108b_40 e
set_option maxRecDepth 4096 in
example : tests check_c0adb6b0108b_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第四十一条（节选）　自贸试验区应当加强与东盟国家的产业合作，充分利用东盟国家多双边机制，创新“两国双园”、跨境产业园等中国—东盟产业产能合作新模式，建设面向东盟、辐射全球的区域性国际加工制造基地、总部基地，加快构建跨境物流、数字经济、机械电子、汽车、绿色化工、纺织和食品加工等中国—东盟特色跨境产业链，带动跨境服务链全面发展，打造中国—东盟跨境产业合作示范区。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_41 : Rule :=
  ⟨"自贸试验区", .subject, "应当加强与东盟国家的产业合作，充分利用东盟国家多双边机制，创新“两国双园”、跨境产业园等中国—东盟产业产能合作新模式，建设面向东盟、辐射全球的区域性国际加工制造基地、总部基地，加快构建跨境物流、数字经济、机械电子、汽车、绿色化工、纺织和食品加工等中国—东盟特色跨境产业链，带动跨境服务链全面发展，打造中国—东盟跨境产业合作示范区"⟩
theorem rule_c0adb6b0108b_41 (e : Evidence) :
    review check_c0adb6b0108b_41 e = .supports ↔ e.scope check_c0adb6b0108b_41.lead = .yes ∧
      e.subject check_c0adb6b0108b_41.lead = .yes ∧ frameMatches check_c0adb6b0108b_41 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_41 e true = true ∧ found check_c0adb6b0108b_41 e false = false :=
  support_iff check_c0adb6b0108b_41 e
set_option maxRecDepth 4096 in
example : tests check_c0adb6b0108b_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第四十四条（节选）　自贸试验区应当加大沿边开发开放力度，支持创新跨境贸易、跨境物流、跨境金融、跨境旅游、跨境劳务、跨境产业合作模式。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_44 : Rule :=
  ⟨"自贸试验区", .subject, "应当加大沿边开发开放力度，支持创新跨境贸易、跨境物流、跨境金融、跨境旅游、跨境劳务、跨境产业合作模式"⟩
theorem rule_c0adb6b0108b_44 (e : Evidence) :
    review check_c0adb6b0108b_44 e = .supports ↔ e.scope check_c0adb6b0108b_44.lead = .yes ∧
      e.subject check_c0adb6b0108b_44.lead = .yes ∧ frameMatches check_c0adb6b0108b_44 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_44 e true = true ∧ found check_c0adb6b0108b_44 e false = false :=
  support_iff check_c0adb6b0108b_44 e
example : tests check_c0adb6b0108b_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第五十六条（节选）　自贸试验区应当创新人才工作体制机制、政策措施、人才载体、服务保障等，探索构建具有国际竞争力的人才制度体系，加大吸引国际人才的力度，建设开放合作的人才高地。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_56 : Rule :=
  ⟨"自贸试验区", .subject, "应当创新人才工作体制机制、政策措施、人才载体、服务保障等，探索构建具有国际竞争力的人才制度体系，加大吸引国际人才的力度，建设开放合作的人才高地"⟩
theorem rule_c0adb6b0108b_56 (e : Evidence) :
    review check_c0adb6b0108b_56 e = .supports ↔ e.scope check_c0adb6b0108b_56.lead = .yes ∧
      e.subject check_c0adb6b0108b_56.lead = .yes ∧ frameMatches check_c0adb6b0108b_56 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_56 e true = true ∧ found check_c0adb6b0108b_56 e false = false :=
  support_iff check_c0adb6b0108b_56 e
example : tests check_c0adb6b0108b_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第五十九条（节选）　自贸试验区应当积极借鉴在市场运行、管理模式等方面的国际通行规则和国际惯例，坚持运用法治思维、法治方式，在自贸试验区开展行政体制、管理机制、投资、贸易、金融等各领域的改革创新，为自贸试验区各项建设提供优质、高效的法律服务和法律保障，为市场主体营造国际化、市场化、法治化的营商环境。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_59 : Rule :=
  ⟨"自贸试验区", .subject, "应当积极借鉴在市场运行、管理模式等方面的国际通行规则和国际惯例，坚持运用法治思维、法治方式，在自贸试验区开展行政体制、管理机制、投资、贸易、金融等各领域的改革创新，为自贸试验区各项建设提供优质、高效的法律服务和法律保障，为市场主体营造国际化、市场化、法治化的营商环境"⟩
theorem rule_c0adb6b0108b_59 (e : Evidence) :
    review check_c0adb6b0108b_59 e = .supports ↔ e.scope check_c0adb6b0108b_59.lead = .yes ∧
      e.subject check_c0adb6b0108b_59.lead = .yes ∧ frameMatches check_c0adb6b0108b_59 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_59 e true = true ∧ found check_c0adb6b0108b_59 e false = false :=
  support_iff check_c0adb6b0108b_59 e
set_option maxRecDepth 4096 in
example : tests check_c0adb6b0108b_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第六十条（节选）　自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章的部分规定的，有关部门应当及时提出意见，依照法定程序报请在自贸试验区先行先试。
明确要求的前件与履行记录
-/
def check_c0adb6b0108b_60 : Rule :=
  ⟨"自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章的部分规定的，有关部门", .condition, "应当及时提出意见，依照法定程序报请在自贸试验区先行先试"⟩
theorem rule_c0adb6b0108b_60 (e : Evidence) :
    review check_c0adb6b0108b_60 e = .supports ↔ e.scope check_c0adb6b0108b_60.lead = .yes ∧
      e.subject check_c0adb6b0108b_60.lead = .yes ∧ frameMatches check_c0adb6b0108b_60 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_60 e true = true ∧ found check_c0adb6b0108b_60 e false = false :=
  support_iff check_c0adb6b0108b_60 e
example : tests check_c0adb6b0108b_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第六十二条（节选）　自贸试验区应当建立、完善与国际接轨的知识产权保护制度、知识产权交易体系与交易机制、知识产权评估机制、质押融资风险分担机制和方便快捷的质物处置机制。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_62 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立、完善与国际接轨的知识产权保护制度、知识产权交易体系与交易机制、知识产权评估机制、质押融资风险分担机制和方便快捷的质物处置机制"⟩
theorem rule_c0adb6b0108b_62 (e : Evidence) :
    review check_c0adb6b0108b_62 e = .supports ↔ e.scope check_c0adb6b0108b_62.lead = .yes ∧
      e.subject check_c0adb6b0108b_62.lead = .yes ∧ frameMatches check_c0adb6b0108b_62 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_62 e true = true ∧ found check_c0adb6b0108b_62 e false = false :=
  support_iff check_c0adb6b0108b_62 e
example : tests check_c0adb6b0108b_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第六十三条（节选）　自贸试验区应当加强行业性、专业性调解组织建设,探索建立与境外商事调解机构的合作机制，借鉴国际先进规则，创新完善调解制度，及时合理化解跨境纠纷等各类纠纷。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_63 : Rule :=
  ⟨"自贸试验区", .subject, "应当加强行业性、专业性调解组织建设,探索建立与境外商事调解机构的合作机制，借鉴国际先进规则，创新完善调解制度，及时合理化解跨境纠纷等各类纠纷"⟩
theorem rule_c0adb6b0108b_63 (e : Evidence) :
    review check_c0adb6b0108b_63 e = .supports ↔ e.scope check_c0adb6b0108b_63.lead = .yes ∧
      e.subject check_c0adb6b0108b_63.lead = .yes ∧ frameMatches check_c0adb6b0108b_63 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_63 e true = true ∧ found check_c0adb6b0108b_63 e false = false :=
  support_iff check_c0adb6b0108b_63 e
example : tests check_c0adb6b0108b_63 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第六十四条（节选）　在自贸试验区内设立的仲裁机构应当依据法律、法规并借鉴国际商事仲裁惯例，适应改革开放和自贸试验区发展需求，创新国际化、专业化和社会化的法人治理机制，完善仲裁规则，引进外籍仲裁员，提升争议解决的公信力。
明确要求的主语或事项与履行记录
-/
def check_c0adb6b0108b_64 : Rule :=
  ⟨"在自贸试验区内设立的仲裁机构", .subject, "应当依据法律、法规并借鉴国际商事仲裁惯例，适应改革开放和自贸试验区发展需求，创新国际化、专业化和社会化的法人治理机制，完善仲裁规则，引进外籍仲裁员，提升争议解决的公信力"⟩
theorem rule_c0adb6b0108b_64 (e : Evidence) :
    review check_c0adb6b0108b_64 e = .supports ↔ e.scope check_c0adb6b0108b_64.lead = .yes ∧
      e.subject check_c0adb6b0108b_64.lead = .yes ∧ frameMatches check_c0adb6b0108b_64 e = .yes ∧ e.excepted = .no ∧
      found check_c0adb6b0108b_64 e true = true ∧ found check_c0adb6b0108b_64 e false = false :=
  support_iff check_c0adb6b0108b_64 e
example : tests check_c0adb6b0108b_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第十六条（节选）　自治区人民政府有关部门和北部湾经济区县级以上人民政府应当采取措施，支持和推动经济（技术）开发区、高新技术产业开发区、工业园（区）、产业园（区）、开发开放试验区、边（跨）境经济合作区、境外产业合作区、海关特殊监管区、中国（广西）自由贸易试验区、防城港国际医学开放试验区、北海海洋经济发展示范区等国际国内合作平台建设。
明确要求的主语或事项与履行记录
-/
def check_2448ebc1a6ee_16 : Rule :=
  ⟨"自治区人民政府有关部门和北部湾经济区县级以上人民政府", .subject, "应当采取措施，支持和推动经济（技术）开发区、高新技术产业开发区、工业园（区）、产业园（区）、开发开放试验区、边（跨）境经济合作区、境外产业合作区、海关特殊监管区、中国（广西）自由贸易试验区、防城港国际医学开放试验区、北海海洋经济发展示范区等国际国内合作平台建设"⟩
theorem rule_2448ebc1a6ee_16 (e : Evidence) :
    review check_2448ebc1a6ee_16 e = .supports ↔ e.scope check_2448ebc1a6ee_16.lead = .yes ∧
      e.subject check_2448ebc1a6ee_16.lead = .yes ∧ frameMatches check_2448ebc1a6ee_16 e = .yes ∧ e.excepted = .no ∧
      found check_2448ebc1a6ee_16 e true = true ∧ found check_2448ebc1a6ee_16 e false = false :=
  support_iff check_2448ebc1a6ee_16 e
set_option maxRecDepth 4096 in
example : tests check_2448ebc1a6ee_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第四十三条（节选）　自治区人民政府应当采取措施推动中医药融入中国（广西）自由贸易试验区和防城港国际医学开放试验区建设。
明确要求的主语或事项与履行记录
-/
def check_3caa8f7fb4e6_43 : Rule :=
  ⟨"自治区人民政府", .subject, "应当采取措施推动中医药融入中国（广西）自由贸易试验区和防城港国际医学开放试验区建设"⟩
theorem rule_3caa8f7fb4e6_43 (e : Evidence) :
    review check_3caa8f7fb4e6_43 e = .supports ↔ e.scope check_3caa8f7fb4e6_43.lead = .yes ∧
      e.subject check_3caa8f7fb4e6_43.lead = .yes ∧ frameMatches check_3caa8f7fb4e6_43 e = .yes ∧ e.excepted = .no ∧
      found check_3caa8f7fb4e6_43 e true = true ∧ found check_3caa8f7fb4e6_43 e false = false :=
  support_iff check_3caa8f7fb4e6_43 e
example : tests check_3caa8f7fb4e6_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门应当引导有关农业生产经营主体参与和扩大与“一带一路”沿线国家、地区农业交流合作，以东盟国家为重点建设农业合作示范区和优良品种试验站；
明确要求的主语或事项与履行记录
-/
def check_0abd633ae6c7_28 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .subject, "应当引导有关农业生产经营主体参与和扩大与“一带一路”沿线国家、地区农业交流合作，以东盟国家为重点建设农业合作示范区和优良品种试验站"⟩
theorem rule_0abd633ae6c7_28 (e : Evidence) :
    review check_0abd633ae6c7_28 e = .supports ↔ e.scope check_0abd633ae6c7_28.lead = .yes ∧
      e.subject check_0abd633ae6c7_28.lead = .yes ∧ frameMatches check_0abd633ae6c7_28 e = .yes ∧ e.excepted = .no ∧
      found check_0abd633ae6c7_28 e true = true ∧ found check_0abd633ae6c7_28 e false = false :=
  support_iff check_0abd633ae6c7_28 e
example : tests check_0abd633ae6c7_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第三十八条（节选）　医疗机构应当参照因公负伤人民警察紧急救治的有关规定，对因工受伤的警务辅助人员畅通绿色通道，及时救治。
明确要求的主语或事项与履行记录
-/
def check_0725ff15442c_38 : Rule :=
  ⟨"医疗机构", .subject, "应当参照因公负伤人民警察紧急救治的有关规定，对因工受伤的警务辅助人员畅通绿色通道，及时救治"⟩
theorem rule_0725ff15442c_38 (e : Evidence) :
    review check_0725ff15442c_38 e = .supports ↔ e.scope check_0725ff15442c_38.lead = .yes ∧
      e.subject check_0725ff15442c_38.lead = .yes ∧ frameMatches check_0725ff15442c_38 e = .yes ∧ e.excepted = .no ∧
      found check_0725ff15442c_38 e true = true ∧ found check_0725ff15442c_38 e false = false :=
  support_iff check_0725ff15442c_38 e
example : tests check_0725ff15442c_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第三十三条（节选）　突发事件发生后，养老机构应当立即启动应急预案，落实应急处置措施，及时疏散、撤离、安置入住的老年人，预防危害发生或者防止危害扩大，同时向所在地县级人民政府及其民政等部门报告。
明确要求的办理场合与履行记录
-/
def check_9d2660b36a4d_33 : Rule :=
  ⟨"突发事件发生后，养老机构", .event, "应当立即启动应急预案，落实应急处置措施，及时疏散、撤离、安置入住的老年人，预防危害发生或者防止危害扩大，同时向所在地县级人民政府及其民政等部门报告"⟩
theorem rule_9d2660b36a4d_33 (e : Evidence) :
    review check_9d2660b36a4d_33 e = .supports ↔ e.scope check_9d2660b36a4d_33.lead = .yes ∧
      e.subject check_9d2660b36a4d_33.lead = .yes ∧ frameMatches check_9d2660b36a4d_33 e = .yes ∧ e.excepted = .no ∧
      found check_9d2660b36a4d_33 e true = true ∧ found check_9d2660b36a4d_33 e false = false :=
  support_iff check_9d2660b36a4d_33 e
example : tests check_9d2660b36a4d_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第十九条（节选）　排放有毒有害气体、粉尘等大气污染物的，必须采取有效措施，防止其对农业环境造成污染。
明确要求的前件与履行记录
-/
def check_38c2bb4ab0e1_19 : Rule :=
  ⟨"排放有毒有害气体、粉尘等大气污染物的，", .condition, "必须采取有效措施，防止其对农业环境造成污染"⟩
theorem rule_38c2bb4ab0e1_19 (e : Evidence) :
    review check_38c2bb4ab0e1_19 e = .supports ↔ e.scope check_38c2bb4ab0e1_19.lead = .yes ∧
      e.subject check_38c2bb4ab0e1_19.lead = .yes ∧ frameMatches check_38c2bb4ab0e1_19 e = .yes ∧ e.excepted = .no ∧
      found check_38c2bb4ab0e1_19 e true = true ∧ found check_38c2bb4ab0e1_19 e false = false :=
  support_iff check_38c2bb4ab0e1_19 e
example : tests check_38c2bb4ab0e1_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第十三条（节选）　主要农作物品种审定应当经过品种试验，包括区域试验、生产试验和品种特异性、一致性和稳定性测试。
明确要求的主语或事项与履行记录
-/
def check_d4664004c6ae_13 : Rule :=
  ⟨"主要农作物品种审定", .subject, "应当经过品种试验，包括区域试验、生产试验和品种特异性、一致性和稳定性测试"⟩
theorem rule_d4664004c6ae_13 (e : Evidence) :
    review check_d4664004c6ae_13 e = .supports ↔ e.scope check_d4664004c6ae_13.lead = .yes ∧
      e.subject check_d4664004c6ae_13.lead = .yes ∧ frameMatches check_d4664004c6ae_13 e = .yes ∧ e.excepted = .no ∧
      found check_d4664004c6ae_13 e true = true ∧ found check_d4664004c6ae_13 e false = false :=
  support_iff check_d4664004c6ae_13 e
example : tests check_d4664004c6ae_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第三十三条（节选）　仲裁委员会应当有专门仲裁场所，配备符合法定仲裁庭组成要求、满足案件处理需要的专职仲裁员以及记录、安保、案卷管理等辅助工作人员，配备仲裁所需要的专业设施、设备。
明确要求的主语或事项与履行记录
-/
def check_ee0877faad2f_33 : Rule :=
  ⟨"仲裁委员会", .subject, "应当有专门仲裁场所，配备符合法定仲裁庭组成要求、满足案件处理需要的专职仲裁员以及记录、安保、案卷管理等辅助工作人员，配备仲裁所需要的专业设施、设备"⟩
theorem rule_ee0877faad2f_33 (e : Evidence) :
    review check_ee0877faad2f_33 e = .supports ↔ e.scope check_ee0877faad2f_33.lead = .yes ∧
      e.subject check_ee0877faad2f_33.lead = .yes ∧ frameMatches check_ee0877faad2f_33 e = .yes ∧ e.excepted = .no ∧
      found check_ee0877faad2f_33 e true = true ∧ found check_ee0877faad2f_33 e false = false :=
  support_iff check_ee0877faad2f_33 e
example : tests check_ee0877faad2f_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第二十八条（节选）　从事车船拆解、修理、保养、清洗和化学品贮存、运输、经营等活动的单位和个人，应当采取措施防止油品、溶剂等化学品挥发、遗撒、泄漏对土壤造成污染。
明确要求的主语或事项与履行记录
-/
def check_47c7ed41ecfb_28 : Rule :=
  ⟨"从事车船拆解、修理、保养、清洗和化学品贮存、运输、经营等活动的单位和个人，", .subject, "应当采取措施防止油品、溶剂等化学品挥发、遗撒、泄漏对土壤造成污染"⟩
theorem rule_47c7ed41ecfb_28 (e : Evidence) :
    review check_47c7ed41ecfb_28 e = .supports ↔ e.scope check_47c7ed41ecfb_28.lead = .yes ∧
      e.subject check_47c7ed41ecfb_28.lead = .yes ∧ frameMatches check_47c7ed41ecfb_28 e = .yes ∧ e.excepted = .no ∧
      found check_47c7ed41ecfb_28 e true = true ∧ found check_47c7ed41ecfb_28 e false = false :=
  support_iff check_47c7ed41ecfb_28 e
example : tests check_47c7ed41ecfb_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第二十五条（节选）　地方金融监督管理部门、受委托参与监督检查活动的专业服务机构及其工作人员对于在监督管理工作中知悉的国家秘密、商业秘密和个人隐私，应当予以保密。
明确要求的主语或事项与履行记录
-/
def check_5d3eb1b531dd_25 : Rule :=
  ⟨"地方金融监督管理部门、受委托参与监督检查活动的专业服务机构及其工作人员对于在监督管理工作中知悉的国家秘密、商业秘密和个人隐私，", .subject, "应当予以保密"⟩
theorem rule_5d3eb1b531dd_25 (e : Evidence) :
    review check_5d3eb1b531dd_25 e = .supports ↔ e.scope check_5d3eb1b531dd_25.lead = .yes ∧
      e.subject check_5d3eb1b531dd_25.lead = .yes ∧ frameMatches check_5d3eb1b531dd_25 e = .yes ∧ e.excepted = .no ∧
      found check_5d3eb1b531dd_25 e true = true ∧ found check_5d3eb1b531dd_25 e false = false :=
  support_iff check_5d3eb1b531dd_25 e
example : tests check_5d3eb1b531dd_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第三十八条（节选）　自治区应当加强与相邻省安全生产工作协同，建立安全生产工作协作机制，强化生产安全事故应急预案衔接，加强重大安全风险联防联控，提高跨区域应急救援资源共享与联合处置能力，推动安全生产区域协同发展。
明确要求的主语或事项与履行记录
-/
def check_5a84430c13b4_38 : Rule :=
  ⟨"自治区", .subject, "应当加强与相邻省安全生产工作协同，建立安全生产工作协作机制，强化生产安全事故应急预案衔接，加强重大安全风险联防联控，提高跨区域应急救援资源共享与联合处置能力，推动安全生产区域协同发展"⟩
theorem rule_5a84430c13b4_38 (e : Evidence) :
    review check_5a84430c13b4_38 e = .supports ↔ e.scope check_5a84430c13b4_38.lead = .yes ∧
      e.subject check_5a84430c13b4_38.lead = .yes ∧ frameMatches check_5a84430c13b4_38 e = .yes ∧ e.excepted = .no ∧
      found check_5a84430c13b4_38 e true = true ∧ found check_5a84430c13b4_38 e false = false :=
  support_iff check_5a84430c13b4_38 e
example : tests check_5a84430c13b4_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第五十二条（节选）　县级以上人民政府应当根据本行政区域内可能发生的生产安全事故的特点和危害，统一规划、组织和指导生产安全事故应急救援队伍建设，并按照分级储备、分级管理和分级负担的原则，储备必要的应急救援装备和物资。
明确要求的主语或事项与履行记录
-/
def check_5a84430c13b4_52 : Rule :=
  ⟨"县级以上人民政府", .subject, "应当根据本行政区域内可能发生的生产安全事故的特点和危害，统一规划、组织和指导生产安全事故应急救援队伍建设，并按照分级储备、分级管理和分级负担的原则，储备必要的应急救援装备和物资"⟩
theorem rule_5a84430c13b4_52 (e : Evidence) :
    review check_5a84430c13b4_52 e = .supports ↔ e.scope check_5a84430c13b4_52.lead = .yes ∧
      e.subject check_5a84430c13b4_52.lead = .yes ∧ frameMatches check_5a84430c13b4_52 e = .yes ∧ e.excepted = .no ∧
      found check_5a84430c13b4_52 e true = true ∧ found check_5a84430c13b4_52 e false = false :=
  support_iff check_5a84430c13b4_52 e
example : tests check_5a84430c13b4_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第五十七条（节选）　生产经营单位发生生产安全事故造成人员伤害需要救治的，应当及时组织抢救治疗并垫付医疗费用。
明确要求的前件与履行记录
-/
def check_5a84430c13b4_57 : Rule :=
  ⟨"生产经营单位发生生产安全事故造成人员伤害需要救治的，", .condition, "应当及时组织抢救治疗并垫付医疗费用"⟩
theorem rule_5a84430c13b4_57 (e : Evidence) :
    review check_5a84430c13b4_57 e = .supports ↔ e.scope check_5a84430c13b4_57.lead = .yes ∧
      e.subject check_5a84430c13b4_57.lead = .yes ∧ frameMatches check_5a84430c13b4_57 e = .yes ∧ e.excepted = .no ∧
      found check_5a84430c13b4_57 e true = true ∧ found check_5a84430c13b4_57 e false = false :=
  support_iff check_5a84430c13b4_57 e
example : tests check_5a84430c13b4_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第三十条（节选）　各级人民政府应当根据国家关于职工医疗保险制度改革的规定，把教师的医疗纳入当地的医疗保险制度改革的范围，不断改善教师的医疗条件。
明确要求的主语或事项与履行记录
-/
def check_dc5ccb12a94a_30 : Rule :=
  ⟨"各级人民政府", .subject, "应当根据国家关于职工医疗保险制度改革的规定，把教师的医疗纳入当地的医疗保险制度改革的范围，不断改善教师的医疗条件"⟩
theorem rule_dc5ccb12a94a_30 (e : Evidence) :
    review check_dc5ccb12a94a_30 e = .supports ↔ e.scope check_dc5ccb12a94a_30.lead = .yes ∧
      e.subject check_dc5ccb12a94a_30.lead = .yes ∧ frameMatches check_dc5ccb12a94a_30 e = .yes ∧ e.excepted = .no ∧
      found check_dc5ccb12a94a_30 e true = true ∧ found check_dc5ccb12a94a_30 e false = false :=
  support_iff check_dc5ccb12a94a_30 e
example : tests check_dc5ccb12a94a_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第五十四条（节选）　国家综合性消防救援队现场最高指挥员应当作为政府成立的现场临时应急救援指挥机构的成员。
明确要求的主语或事项与履行记录
-/
def check_c72ecc48ed37_54 : Rule :=
  ⟨"国家综合性消防救援队现场最高指挥员", .subject, "应当作为政府成立的现场临时应急救援指挥机构的成员"⟩
theorem rule_c72ecc48ed37_54 (e : Evidence) :
    review check_c72ecc48ed37_54 e = .supports ↔ e.scope check_c72ecc48ed37_54.lead = .yes ∧
      e.subject check_c72ecc48ed37_54.lead = .yes ∧ frameMatches check_c72ecc48ed37_54 e = .yes ∧ e.excepted = .no ∧
      found check_c72ecc48ed37_54 e true = true ∧ found check_c72ecc48ed37_54 e false = false :=
  support_iff check_c72ecc48ed37_54 e
example : tests check_c72ecc48ed37_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第三十六条（节选）　发布警报的人民政府应当根据事态发展，按照有关规定适时调整预警级别、更新预警信息或者宣布解除警报、终止预警期，并解除采取的有关措施。
明确要求的主语或事项与履行记录
-/
def check_1f21668d2bba_36 : Rule :=
  ⟨"发布警报的人民政府", .subject, "应当根据事态发展，按照有关规定适时调整预警级别、更新预警信息或者宣布解除警报、终止预警期，并解除采取的有关措施"⟩
theorem rule_1f21668d2bba_36 (e : Evidence) :
    review check_1f21668d2bba_36 e = .supports ↔ e.scope check_1f21668d2bba_36.lead = .yes ∧
      e.subject check_1f21668d2bba_36.lead = .yes ∧ frameMatches check_1f21668d2bba_36 e = .yes ∧ e.excepted = .no ∧
      found check_1f21668d2bba_36 e true = true ∧ found check_1f21668d2bba_36 e false = false :=
  support_iff check_1f21668d2bba_36 e
example : tests check_1f21668d2bba_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第七条（节选）　县级以上红十字会应当建立健全红十字应急救护培训体系，加强红十字应急救护培训基地建设，在公共场所配备急救箱（包）、自动体外除颤器等应急救护设施设备，普及应急救护、防灾避险和卫生健康知识，提高群众自救互救能力。
明确要求的主语或事项与履行记录
-/
def check_bedbd3cbe742_7 : Rule :=
  ⟨"县级以上红十字会", .subject, "应当建立健全红十字应急救护培训体系，加强红十字应急救护培训基地建设，在公共场所配备急救箱（包）、自动体外除颤器等应急救护设施设备，普及应急救护、防灾避险和卫生健康知识，提高群众自救互救能力"⟩
theorem rule_bedbd3cbe742_7 (e : Evidence) :
    review check_bedbd3cbe742_7 e = .supports ↔ e.scope check_bedbd3cbe742_7.lead = .yes ∧
      e.subject check_bedbd3cbe742_7.lead = .yes ∧ frameMatches check_bedbd3cbe742_7 e = .yes ∧ e.excepted = .no ∧
      found check_bedbd3cbe742_7 e true = true ∧ found check_bedbd3cbe742_7 e false = false :=
  support_iff check_bedbd3cbe742_7 e
example : tests check_bedbd3cbe742_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第十四条（节选）　边境地区红十字会应当加强当地应急救护、人道救助和志愿服务等阵地和网络建设，保障边境地区群众生命健康。
明确要求的主语或事项与履行记录
-/
def check_bedbd3cbe742_14 : Rule :=
  ⟨"边境地区红十字会", .subject, "应当加强当地应急救护、人道救助和志愿服务等阵地和网络建设，保障边境地区群众生命健康"⟩
theorem rule_bedbd3cbe742_14 (e : Evidence) :
    review check_bedbd3cbe742_14 e = .supports ↔ e.scope check_bedbd3cbe742_14.lead = .yes ∧
      e.subject check_bedbd3cbe742_14.lead = .yes ∧ frameMatches check_bedbd3cbe742_14 e = .yes ∧ e.excepted = .no ∧
      found check_bedbd3cbe742_14 e true = true ∧ found check_bedbd3cbe742_14 e false = false :=
  support_iff check_bedbd3cbe742_14 e
example : tests check_bedbd3cbe742_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第二十八条（节选）　志愿服务组织安排志愿者参与环境保护、网络文明宣传、禁毒宣传教育、社区矫正、平安建设、应对突发事件、大型群众性活动等志愿服务活动，需要专门知识和技能的，应当对志愿者开展相关培训。
明确要求的前件与履行记录
-/
def check_36cb7aec25a5_28 : Rule :=
  ⟨"志愿服务组织安排志愿者参与环境保护、网络文明宣传、禁毒宣传教育、社区矫正、平安建设、应对突发事件、大型群众性活动等志愿服务活动，需要专门知识和技能的，", .condition, "应当对志愿者开展相关培训"⟩
theorem rule_36cb7aec25a5_28 (e : Evidence) :
    review check_36cb7aec25a5_28 e = .supports ↔ e.scope check_36cb7aec25a5_28.lead = .yes ∧
      e.subject check_36cb7aec25a5_28.lead = .yes ∧ frameMatches check_36cb7aec25a5_28 e = .yes ∧ e.excepted = .no ∧
      found check_36cb7aec25a5_28 e true = true ∧ found check_36cb7aec25a5_28 e false = false :=
  support_iff check_36cb7aec25a5_28 e
example : tests check_36cb7aec25a5_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第二十五条（节选）　气象灾害危险区域内的县级以上人民政府和有关部门应当根据预报、预警信息发布的灾害发生时间、影响范围和级别，依照《中华人民共和国突发事件应对法》等有关法律、法规以及相关应急预案的规定，及时采取应急处置措施。
明确要求的主语或事项与履行记录
-/
def check_9f0c7729a1d4_25 : Rule :=
  ⟨"气象灾害危险区域内的县级以上人民政府和有关部门", .subject, "应当根据预报、预警信息发布的灾害发生时间、影响范围和级别，依照《中华人民共和国突发事件应对法》等有关法律、法规以及相关应急预案的规定，及时采取应急处置措施"⟩
theorem rule_9f0c7729a1d4_25 (e : Evidence) :
    review check_9f0c7729a1d4_25 e = .supports ↔ e.scope check_9f0c7729a1d4_25.lead = .yes ∧
      e.subject check_9f0c7729a1d4_25.lead = .yes ∧ frameMatches check_9f0c7729a1d4_25 e = .yes ∧ e.excepted = .no ∧
      found check_9f0c7729a1d4_25 e true = true ∧ found check_9f0c7729a1d4_25 e false = false :=
  support_iff check_9f0c7729a1d4_25 e
example : tests check_9f0c7729a1d4_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第五十六条（节选）　港口、码头、渡口、装卸站和船舶修造厂所在地设区的市、县级人民政府应当编制污染防治方案，统筹规划建设船舶污染物、废弃物的接收、转运以及处理处置设施，提高含油污水、化学品洗舱水等接收处置能力以及污染事故应急能力。
明确要求的主语或事项与履行记录
-/
def check_3d2ad24e5d8b_56 : Rule :=
  ⟨"港口、码头、渡口、装卸站和船舶修造厂所在地设区的市、县级人民政府", .subject, "应当编制污染防治方案，统筹规划建设船舶污染物、废弃物的接收、转运以及处理处置设施，提高含油污水、化学品洗舱水等接收处置能力以及污染事故应急能力"⟩
theorem rule_3d2ad24e5d8b_56 (e : Evidence) :
    review check_3d2ad24e5d8b_56 e = .supports ↔ e.scope check_3d2ad24e5d8b_56.lead = .yes ∧
      e.subject check_3d2ad24e5d8b_56.lead = .yes ∧ frameMatches check_3d2ad24e5d8b_56 e = .yes ∧ e.excepted = .no ∧
      found check_3d2ad24e5d8b_56 e true = true ∧ found check_3d2ad24e5d8b_56 e false = false :=
  support_iff check_3d2ad24e5d8b_56 e
example : tests check_3d2ad24e5d8b_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第三条（节选）　河道采砂应当科学规划、总量控制，有序开采、保护生态，严格监管、确保安全。
明确要求的主语或事项与履行记录
-/
def check_ef0837f3a3ad_3 : Rule :=
  ⟨"河道采砂", .subject, "应当科学规划、总量控制，有序开采、保护生态，严格监管、确保安全"⟩
theorem rule_ef0837f3a3ad_3 (e : Evidence) :
    review check_ef0837f3a3ad_3 e = .supports ↔ e.scope check_ef0837f3a3ad_3.lead = .yes ∧
      e.subject check_ef0837f3a3ad_3.lead = .yes ∧ frameMatches check_ef0837f3a3ad_3 e = .yes ∧ e.excepted = .no ∧
      found check_ef0837f3a3ad_3 e true = true ∧ found check_ef0837f3a3ad_3 e false = false :=
  support_iff check_ef0837f3a3ad_3 e
example : tests check_ef0837f3a3ad_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第四条（节选）　自治区人民政府公安机关应当建立特种行业治安管理综合信息平台，市场监督管理、商务、工业和信息化、人力资源社会保障、交通运输、新闻出版等部门和单位根据特种行业治安管理的需要，提供有关信息，实现信息共享。
明确要求的主语或事项与履行记录
-/
def check_a57812cb04a6_4 : Rule :=
  ⟨"自治区人民政府公安机关", .subject, "应当建立特种行业治安管理综合信息平台，市场监督管理、商务、工业和信息化、人力资源社会保障、交通运输、新闻出版等部门和单位根据特种行业治安管理的需要，提供有关信息，实现信息共享"⟩
theorem rule_a57812cb04a6_4 (e : Evidence) :
    review check_a57812cb04a6_4 e = .supports ↔ e.scope check_a57812cb04a6_4.lead = .yes ∧
      e.subject check_a57812cb04a6_4.lead = .yes ∧ frameMatches check_a57812cb04a6_4 e = .yes ∧ e.excepted = .no ∧
      found check_a57812cb04a6_4 e true = true ∧ found check_a57812cb04a6_4 e false = false :=
  support_iff check_a57812cb04a6_4 e
example : tests check_a57812cb04a6_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第十条（节选）　禁毒委员会成员单位应当及时、准确向禁毒综合治理数字化平台提供禁毒工作相关的信息和数据，实现信息共享。
明确要求的主语或事项与履行记录
-/
def check_fc4f32a08667_10 : Rule :=
  ⟨"禁毒委员会成员单位", .subject, "应当及时、准确向禁毒综合治理数字化平台提供禁毒工作相关的信息和数据，实现信息共享"⟩
theorem rule_fc4f32a08667_10 (e : Evidence) :
    review check_fc4f32a08667_10 e = .supports ↔ e.scope check_fc4f32a08667_10.lead = .yes ∧
      e.subject check_fc4f32a08667_10.lead = .yes ∧ frameMatches check_fc4f32a08667_10 e = .yes ∧ e.excepted = .no ∧
      found check_fc4f32a08667_10 e true = true ∧ found check_fc4f32a08667_10 e false = false :=
  support_iff check_fc4f32a08667_10 e
example : tests check_fc4f32a08667_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第二十六条（节选）　村民委员会、居民委员会发现非法种植的，应当及时予以制止、铲除，并向当地公安机关报告。
明确要求的前件与履行记录
-/
def check_fc4f32a08667_26 : Rule :=
  ⟨"村民委员会、居民委员会发现非法种植的，", .condition, "应当及时予以制止、铲除，并向当地公安机关报告"⟩
theorem rule_fc4f32a08667_26 (e : Evidence) :
    review check_fc4f32a08667_26 e = .supports ↔ e.scope check_fc4f32a08667_26.lead = .yes ∧
      e.subject check_fc4f32a08667_26.lead = .yes ∧ frameMatches check_fc4f32a08667_26 e = .yes ∧ e.excepted = .no ∧
      found check_fc4f32a08667_26 e true = true ∧ found check_fc4f32a08667_26 e false = false :=
  support_iff check_fc4f32a08667_26 e
example : tests check_fc4f32a08667_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第四十一条（节选）　吸毒成瘾人员应当进行戒毒治疗。
明确要求的主语或事项与履行记录
-/
def check_fc4f32a08667_41 : Rule :=
  ⟨"吸毒成瘾人员", .subject, "应当进行戒毒治疗"⟩
theorem rule_fc4f32a08667_41 (e : Evidence) :
    review check_fc4f32a08667_41 e = .supports ↔ e.scope check_fc4f32a08667_41.lead = .yes ∧
      e.subject check_fc4f32a08667_41.lead = .yes ∧ frameMatches check_fc4f32a08667_41 e = .yes ∧ e.excepted = .no ∧
      found check_fc4f32a08667_41 e true = true ∧ found check_fc4f32a08667_41 e false = false :=
  support_iff check_fc4f32a08667_41 e
example : tests check_fc4f32a08667_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第四十二条（节选）　吸毒成瘾的认定，由公安机关或者其委托的戒毒医疗机构按照国家有关规定进行，卫生健康主管部门应当给予必要的指导和协助。
明确要求的主语或事项与履行记录
-/
def check_fc4f32a08667_42 : Rule :=
  ⟨"吸毒成瘾的认定，由公安机关或者其委托的戒毒医疗机构按照国家有关规定进行，卫生健康主管部门", .subject, "应当给予必要的指导和协助"⟩
theorem rule_fc4f32a08667_42 (e : Evidence) :
    review check_fc4f32a08667_42 e = .supports ↔ e.scope check_fc4f32a08667_42.lead = .yes ∧
      e.subject check_fc4f32a08667_42.lead = .yes ∧ frameMatches check_fc4f32a08667_42 e = .yes ∧ e.excepted = .no ∧
      found check_fc4f32a08667_42 e true = true ∧ found check_fc4f32a08667_42 e false = false :=
  support_iff check_fc4f32a08667_42 e
example : tests check_fc4f32a08667_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第四十六条（节选）　县级以上人民政府卫生健康主管部门应当会同公安、司法行政等部门，根据本行政区域内戒毒治疗资源情况、吸毒人员分布状况和需求，制定戒毒医疗机构设置规划。
明确要求的主语或事项与履行记录
-/
def check_fc4f32a08667_46 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", .subject, "应当会同公安、司法行政等部门，根据本行政区域内戒毒治疗资源情况、吸毒人员分布状况和需求，制定戒毒医疗机构设置规划"⟩
theorem rule_fc4f32a08667_46 (e : Evidence) :
    review check_fc4f32a08667_46 e = .supports ↔ e.scope check_fc4f32a08667_46.lead = .yes ∧
      e.subject check_fc4f32a08667_46.lead = .yes ∧ frameMatches check_fc4f32a08667_46 e = .yes ∧ e.excepted = .no ∧
      found check_fc4f32a08667_46 e true = true ∧ found check_fc4f32a08667_46 e false = false :=
  support_iff check_fc4f32a08667_46 e
example : tests check_fc4f32a08667_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第五十三条（节选）　戒毒康复人员应当遵守戒毒康复场所的有关规定。
明确要求的主语或事项与履行记录
-/
def check_fc4f32a08667_53 : Rule :=
  ⟨"戒毒康复人员", .subject, "应当遵守戒毒康复场所的有关规定"⟩
theorem rule_fc4f32a08667_53 (e : Evidence) :
    review check_fc4f32a08667_53 e = .supports ↔ e.scope check_fc4f32a08667_53.lead = .yes ∧
      e.subject check_fc4f32a08667_53.lead = .yes ∧ frameMatches check_fc4f32a08667_53 e = .yes ∧ e.excepted = .no ∧
      found check_fc4f32a08667_53 e true = true ∧ found check_fc4f32a08667_53 e false = false :=
  support_iff check_fc4f32a08667_53 e
example : tests check_fc4f32a08667_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第五十六条（节选）　开展社区戒毒（康复）工作应当建立健全戒毒治疗、心理干预、帮扶救助、监督管理工作机制。
明确要求的主语或事项与履行记录
-/
def check_fc4f32a08667_56 : Rule :=
  ⟨"开展社区戒毒（康复）工作", .subject, "应当建立健全戒毒治疗、心理干预、帮扶救助、监督管理工作机制"⟩
theorem rule_fc4f32a08667_56 (e : Evidence) :
    review check_fc4f32a08667_56 e = .supports ↔ e.scope check_fc4f32a08667_56.lead = .yes ∧
      e.subject check_fc4f32a08667_56.lead = .yes ∧ frameMatches check_fc4f32a08667_56 e = .yes ∧ e.excepted = .no ∧
      found check_fc4f32a08667_56 e true = true ∧ found check_fc4f32a08667_56 e false = false :=
  support_iff check_fc4f32a08667_56 e
example : tests check_fc4f32a08667_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第六十四条（节选）　县级以上人民政府及其有关部门应当将戒毒治疗项目纳入公共卫生医疗保障体系。
明确要求的主语或事项与履行记录
-/
def check_fc4f32a08667_64 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .subject, "应当将戒毒治疗项目纳入公共卫生医疗保障体系"⟩
theorem rule_fc4f32a08667_64 (e : Evidence) :
    review check_fc4f32a08667_64 e = .supports ↔ e.scope check_fc4f32a08667_64.lead = .yes ∧
      e.subject check_fc4f32a08667_64.lead = .yes ∧ frameMatches check_fc4f32a08667_64 e = .yes ∧ e.excepted = .no ∧
      found check_fc4f32a08667_64 e true = true ∧ found check_fc4f32a08667_64 e false = false :=
  support_iff check_fc4f32a08667_64 e
example : tests check_fc4f32a08667_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第八十一条（节选）　县级以上人民政府及其有关部门应当支持高新技术产业开发区、农业科技园区、可持续发展试验区等创新载体建设，为其建设发展创造条件和提供便利，促进创新功能区实行体制机制改革、集聚科技创新要素、发展高新技术产业和战略性新兴产业，形成创新型产业集群，辐射带动区域发展。
明确要求的主语或事项与履行记录
-/
def check_54b7a84fb807_81 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .subject, "应当支持高新技术产业开发区、农业科技园区、可持续发展试验区等创新载体建设，为其建设发展创造条件和提供便利，促进创新功能区实行体制机制改革、集聚科技创新要素、发展高新技术产业和战略性新兴产业，形成创新型产业集群，辐射带动区域发展"⟩
theorem rule_54b7a84fb807_81 (e : Evidence) :
    review check_54b7a84fb807_81 e = .supports ↔ e.scope check_54b7a84fb807_81.lead = .yes ∧
      e.subject check_54b7a84fb807_81.lead = .yes ∧ frameMatches check_54b7a84fb807_81 e = .yes ∧ e.excepted = .no ∧
      found check_54b7a84fb807_81 e true = true ∧ found check_54b7a84fb807_81 e false = false :=
  support_iff check_54b7a84fb807_81 e
set_option maxRecDepth 4096 in
example : tests check_54b7a84fb807_81 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第十四条（节选）　县级以上人民政府卫生健康部门应当加强精神卫生医疗质量和医疗安全管理，建立完善与精神障碍特点相适应的分级诊疗技术标准、工作机制和转诊机制。
明确要求的主语或事项与履行记录
-/
def check_84890e31113d_14 : Rule :=
  ⟨"县级以上人民政府卫生健康部门", .subject, "应当加强精神卫生医疗质量和医疗安全管理，建立完善与精神障碍特点相适应的分级诊疗技术标准、工作机制和转诊机制"⟩
theorem rule_84890e31113d_14 (e : Evidence) :
    review check_84890e31113d_14 e = .supports ↔ e.scope check_84890e31113d_14.lead = .yes ∧
      e.subject check_84890e31113d_14.lead = .yes ∧ frameMatches check_84890e31113d_14 e = .yes ∧ e.excepted = .no ∧
      found check_84890e31113d_14 e true = true ∧ found check_84890e31113d_14 e false = false :=
  support_iff check_84890e31113d_14 e
example : tests check_84890e31113d_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第十六条（节选）　精神卫生医疗机构诊断和治疗精神障碍应当遵循精神障碍诊断标准和治疗规范，维护患者合法权益、尊重患者人格尊严，保障患者获得良好的精神卫生服务。
明确要求的主语或事项与履行记录
-/
def check_84890e31113d_16 : Rule :=
  ⟨"精神卫生医疗机构诊断和治疗精神障碍", .subject, "应当遵循精神障碍诊断标准和治疗规范，维护患者合法权益、尊重患者人格尊严，保障患者获得良好的精神卫生服务"⟩
theorem rule_84890e31113d_16 (e : Evidence) :
    review check_84890e31113d_16 e = .supports ↔ e.scope check_84890e31113d_16.lead = .yes ∧
      e.subject check_84890e31113d_16.lead = .yes ∧ frameMatches check_84890e31113d_16 e = .yes ∧ e.excepted = .no ∧
      found check_84890e31113d_16 e true = true ∧ found check_84890e31113d_16 e false = false :=
  support_iff check_84890e31113d_16 e
example : tests check_84890e31113d_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第十八条（节选）　疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全的危险的，其监护人、近亲属、所在单位、当地公安机关应当立即采取措施予以制止，并将其送往精神卫生医疗机构进行精神障碍诊断；
明确要求的前件与履行记录
-/
def check_84890e31113d_18 : Rule :=
  ⟨"疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全的危险的，其监护人、近亲属、所在单位、当地公安机关", .condition, "应当立即采取措施予以制止，并将其送往精神卫生医疗机构进行精神障碍诊断"⟩
theorem rule_84890e31113d_18 (e : Evidence) :
    review check_84890e31113d_18 e = .supports ↔ e.scope check_84890e31113d_18.lead = .yes ∧
      e.subject check_84890e31113d_18.lead = .yes ∧ frameMatches check_84890e31113d_18 e = .yes ∧ e.excepted = .no ∧
      found check_84890e31113d_18 e true = true ∧ found check_84890e31113d_18 e false = false :=
  support_iff check_84890e31113d_18 e
example : tests check_84890e31113d_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第三十三条（节选）　自治区人民政府卫生健康部门应当完善全区统一的精神卫生管理平台，建立健全精神卫生工作信息共享机制，实现卫生健康部门与民政、公安、教育、医疗保障、司法行政、人力资源社会保障、残疾人联合会、精神卫生医疗机构等部门和单位之间信息互联互通、交流共享，为患者救治救助、分类管理服务等相关工作提供数据支撑。
明确要求的主语或事项与履行记录
-/
def check_84890e31113d_33 : Rule :=
  ⟨"自治区人民政府卫生健康部门", .subject, "应当完善全区统一的精神卫生管理平台，建立健全精神卫生工作信息共享机制，实现卫生健康部门与民政、公安、教育、医疗保障、司法行政、人力资源社会保障、残疾人联合会、精神卫生医疗机构等部门和单位之间信息互联互通、交流共享，为患者救治救助、分类管理服务等相关工作提供数据支撑"⟩
theorem rule_84890e31113d_33 (e : Evidence) :
    review check_84890e31113d_33 e = .supports ↔ e.scope check_84890e31113d_33.lead = .yes ∧
      e.subject check_84890e31113d_33.lead = .yes ∧ frameMatches check_84890e31113d_33 e = .yes ∧ e.excepted = .no ∧
      found check_84890e31113d_33 e true = true ∧ found check_84890e31113d_33 e false = false :=
  support_iff check_84890e31113d_33 e
set_option maxRecDepth 4096 in
example : tests check_84890e31113d_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第七条（节选）　制造计量器具新产品，必须经过定型鉴定、样机试验。
明确要求的主语或事项与履行记录
-/
def check_0e9ac936dafa_7 : Rule :=
  ⟨"制造计量器具新产品，", .subject, "必须经过定型鉴定、样机试验"⟩
theorem rule_0e9ac936dafa_7 (e : Evidence) :
    review check_0e9ac936dafa_7 e = .supports ↔ e.scope check_0e9ac936dafa_7.lead = .yes ∧
      e.subject check_0e9ac936dafa_7.lead = .yes ∧ frameMatches check_0e9ac936dafa_7 e = .yes ∧ e.excepted = .no ∧
      found check_0e9ac936dafa_7 e true = true ∧ found check_0e9ac936dafa_7 e false = false :=
  support_iff check_0e9ac936dafa_7 e
example : tests check_0e9ac936dafa_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第二十五条（节选）　属于国家公务员的，财政部门还应当建议有关部门依法给予行政处分。
明确要求的前件与履行记录
-/
def check_39c6fad0c7ba_25 : Rule :=
  ⟨"属于国家公务员的，财政部门还", .condition, "应当建议有关部门依法给予行政处分"⟩
theorem rule_39c6fad0c7ba_25 (e : Evidence) :
    review check_39c6fad0c7ba_25 e = .supports ↔ e.scope check_39c6fad0c7ba_25.lead = .yes ∧
      e.subject check_39c6fad0c7ba_25.lead = .yes ∧ frameMatches check_39c6fad0c7ba_25 e = .yes ∧ e.excepted = .no ∧
      found check_39c6fad0c7ba_25 e true = true ∧ found check_39c6fad0c7ba_25 e false = false :=
  support_iff check_39c6fad0c7ba_25 e
example : tests check_39c6fad0c7ba_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第十九条（节选）　任务结束后，应当及时撤销。
明确要求的办理场合与履行记录
-/
def check_a3235f4120e7_19 : Rule :=
  ⟨"任务结束后，", .event, "应当及时撤销"⟩
theorem rule_a3235f4120e7_19 (e : Evidence) :
    review check_a3235f4120e7_19 e = .supports ↔ e.scope check_a3235f4120e7_19.lead = .yes ∧
      e.subject check_a3235f4120e7_19.lead = .yes ∧ frameMatches check_a3235f4120e7_19 e = .yes ∧ e.excepted = .no ∧
      found check_a3235f4120e7_19 e true = true ∧ found check_a3235f4120e7_19 e false = false :=
  support_iff check_a3235f4120e7_19 e
example : tests check_a3235f4120e7_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第十二条（节选）　公安机关交通管理部门和人民法院调解交通事故损害赔偿争议时，应当遵循以人为本和自愿、公正、及时的原则，不因当事人的身份而导致损害赔偿标准的差别。
明确要求的办理场合与履行记录
-/
def check_2ae4e0e4396f_12 : Rule :=
  ⟨"公安机关交通管理部门和人民法院调解交通事故损害赔偿争议时，", .event, "应当遵循以人为本和自愿、公正、及时的原则，不因当事人的身份而导致损害赔偿标准的差别"⟩
theorem rule_2ae4e0e4396f_12 (e : Evidence) :
    review check_2ae4e0e4396f_12 e = .supports ↔ e.scope check_2ae4e0e4396f_12.lead = .yes ∧
      e.subject check_2ae4e0e4396f_12.lead = .yes ∧ frameMatches check_2ae4e0e4396f_12 e = .yes ∧ e.excepted = .no ∧
      found check_2ae4e0e4396f_12 e true = true ∧ found check_2ae4e0e4396f_12 e false = false :=
  support_iff check_2ae4e0e4396f_12 e
example : tests check_2ae4e0e4396f_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第四十三条（节选）　各级人民政府和县级以上人民政府有关部门应当根据有关法律、法规、规章、上级人民政府及其有关部门的应急预案以及本地区的实际情况，制定应对自然灾害、恶劣气象条件以及其他影响道路交通安全的突发事件应急预案，建立应急救援队伍。
明确要求的主语或事项与履行记录
-/
def check_2ae4e0e4396f_43 : Rule :=
  ⟨"各级人民政府和县级以上人民政府有关部门", .subject, "应当根据有关法律、法规、规章、上级人民政府及其有关部门的应急预案以及本地区的实际情况，制定应对自然灾害、恶劣气象条件以及其他影响道路交通安全的突发事件应急预案，建立应急救援队伍"⟩
theorem rule_2ae4e0e4396f_43 (e : Evidence) :
    review check_2ae4e0e4396f_43 e = .supports ↔ e.scope check_2ae4e0e4396f_43.lead = .yes ∧
      e.subject check_2ae4e0e4396f_43.lead = .yes ∧ frameMatches check_2ae4e0e4396f_43 e = .yes ∧ e.excepted = .no ∧
      found check_2ae4e0e4396f_43 e true = true ∧ found check_2ae4e0e4396f_43 e false = false :=
  support_iff check_2ae4e0e4396f_43 e
example : tests check_2ae4e0e4396f_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第四十五条（节选）　伤员需要转送医疗机构救治的，急救医护人员应当向伤员或者其亲属说明情况并征求意见。
明确要求的前件与履行记录
-/
def check_2ae4e0e4396f_45 : Rule :=
  ⟨"伤员需要转送医疗机构救治的，急救医护人员", .condition, "应当向伤员或者其亲属说明情况并征求意见"⟩
theorem rule_2ae4e0e4396f_45 (e : Evidence) :
    review check_2ae4e0e4396f_45 e = .supports ↔ e.scope check_2ae4e0e4396f_45.lead = .yes ∧
      e.subject check_2ae4e0e4396f_45.lead = .yes ∧ frameMatches check_2ae4e0e4396f_45 e = .yes ∧ e.excepted = .no ∧
      found check_2ae4e0e4396f_45 e true = true ∧ found check_2ae4e0e4396f_45 e false = false :=
  support_iff check_2ae4e0e4396f_45 e
example : tests check_2ae4e0e4396f_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第九条（节选）　铁路公安机关和铁路沿线地方公安机关应当建立健全铁路治安管理信息互通共享和预警防范、执勤联动、执法协作、应急处置等机制，按照职责分工，共同维护车站、列车等铁路场所和铁路沿线的治安秩序。
明确要求的主语或事项与履行记录
-/
def check_2defe9659d0d_9 : Rule :=
  ⟨"铁路公安机关和铁路沿线地方公安机关", .subject, "应当建立健全铁路治安管理信息互通共享和预警防范、执勤联动、执法协作、应急处置等机制，按照职责分工，共同维护车站、列车等铁路场所和铁路沿线的治安秩序"⟩
theorem rule_2defe9659d0d_9 (e : Evidence) :
    review check_2defe9659d0d_9 e = .supports ↔ e.scope check_2defe9659d0d_9.lead = .yes ∧
      e.subject check_2defe9659d0d_9.lead = .yes ∧ frameMatches check_2defe9659d0d_9 e = .yes ∧ e.excepted = .no ∧
      found check_2defe9659d0d_9 e true = true ∧ found check_2defe9659d0d_9 e false = false :=
  support_iff check_2defe9659d0d_9 e
example : tests check_2defe9659d0d_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第三十三条（节选）　应急避难场所、应急疏散通道应当设置明显标志。
明确要求的主语或事项与履行记录
-/
def check_1bc0869c33b6_33 : Rule :=
  ⟨"应急避难场所、应急疏散通道", .subject, "应当设置明显标志"⟩
theorem rule_1bc0869c33b6_33 (e : Evidence) :
    review check_1bc0869c33b6_33 e = .supports ↔ e.scope check_1bc0869c33b6_33.lead = .yes ∧
      e.subject check_1bc0869c33b6_33.lead = .yes ∧ frameMatches check_1bc0869c33b6_33 e = .yes ∧ e.excepted = .no ∧
      found check_1bc0869c33b6_33 e true = true ∧ found check_1bc0869c33b6_33 e false = false :=
  support_iff check_1bc0869c33b6_33 e
example : tests check_1bc0869c33b6_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第九条（节选）　经互感器接入电能计量装置的，还应当乘以该互感器对应的倍率。
明确要求的前件与履行记录
-/
def check_e38e2c5daf31_9 : Rule :=
  ⟨"经互感器接入电能计量装置的，还", .condition, "应当乘以该互感器对应的倍率"⟩
theorem rule_e38e2c5daf31_9 (e : Evidence) :
    review check_e38e2c5daf31_9 e = .supports ↔ e.scope check_e38e2c5daf31_9.lead = .yes ∧
      e.subject check_e38e2c5daf31_9.lead = .yes ∧ frameMatches check_e38e2c5daf31_9 e = .yes ∧ e.excepted = .no ∧
      found check_e38e2c5daf31_9 e true = true ∧ found check_e38e2c5daf31_9 e false = false :=
  support_iff check_e38e2c5daf31_9 e
example : tests check_e38e2c5daf31_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第四十一条（节选）　公安机关依法执行紧急公务时，应当规范设置相应的交通安全警示标志，就近引导被检查车辆至收费站站口、服务区、停车区实施检查，避免影响高速公路安全畅通。
明确要求的办理场合与履行记录
-/
def check_a940fc36abe8_41 : Rule :=
  ⟨"公安机关依法执行紧急公务时，", .event, "应当规范设置相应的交通安全警示标志，就近引导被检查车辆至收费站站口、服务区、停车区实施检查，避免影响高速公路安全畅通"⟩
theorem rule_a940fc36abe8_41 (e : Evidence) :
    review check_a940fc36abe8_41 e = .supports ↔ e.scope check_a940fc36abe8_41.lead = .yes ∧
      e.subject check_a940fc36abe8_41.lead = .yes ∧ frameMatches check_a940fc36abe8_41 e = .yes ∧ e.excepted = .no ∧
      found check_a940fc36abe8_41 e true = true ∧ found check_a940fc36abe8_41 e false = false :=
  support_iff check_a940fc36abe8_41 e
example : tests check_a940fc36abe8_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第五条（节选）　自治区人民政府应当将农业合作试验区纳入自治区国民经济和社会发展规划，并在财政上安排适当资金扶持农业合作试验区的建设和发展。
明确要求的主语或事项与履行记录
-/
def check_f121466f2ac8_5 : Rule :=
  ⟨"自治区人民政府", .subject, "应当将农业合作试验区纳入自治区国民经济和社会发展规划，并在财政上安排适当资金扶持农业合作试验区的建设和发展"⟩
theorem rule_f121466f2ac8_5 (e : Evidence) :
    review check_f121466f2ac8_5 e = .supports ↔ e.scope check_f121466f2ac8_5.lead = .yes ∧
      e.subject check_f121466f2ac8_5.lead = .yes ∧ frameMatches check_f121466f2ac8_5 e = .yes ∧ e.excepted = .no ∧
      found check_f121466f2ac8_5 e true = true ∧ found check_f121466f2ac8_5 e false = false :=
  support_iff check_f121466f2ac8_5 e
example : tests check_f121466f2ac8_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第二十一条（节选）　农业合作试验区内的各级人民政府应当加强基础设施和公共设施建设，在交通、能源、水利、信息等方面为农业合作提供便利条件。
明确要求的主语或事项与履行记录
-/
def check_f121466f2ac8_21 : Rule :=
  ⟨"农业合作试验区内的各级人民政府", .subject, "应当加强基础设施和公共设施建设，在交通、能源、水利、信息等方面为农业合作提供便利条件"⟩
theorem rule_f121466f2ac8_21 (e : Evidence) :
    review check_f121466f2ac8_21 e = .supports ↔ e.scope check_f121466f2ac8_21.lead = .yes ∧
      e.subject check_f121466f2ac8_21.lead = .yes ∧ frameMatches check_f121466f2ac8_21 e = .yes ∧ e.excepted = .no ∧
      found check_f121466f2ac8_21 e true = true ∧ found check_f121466f2ac8_21 e false = false :=
  support_iff check_f121466f2ac8_21 e
example : tests check_f121466f2ac8_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第二十二条（节选）　农业合作试验区内的各级人民政府应当大力发展教育、文化、卫生、体育事业，完善社会服务功能，为台湾同胞在农业合作试验区创业提供良好的生产生活环境。
明确要求的主语或事项与履行记录
-/
def check_f121466f2ac8_22 : Rule :=
  ⟨"农业合作试验区内的各级人民政府", .subject, "应当大力发展教育、文化、卫生、体育事业，完善社会服务功能，为台湾同胞在农业合作试验区创业提供良好的生产生活环境"⟩
theorem rule_f121466f2ac8_22 (e : Evidence) :
    review check_f121466f2ac8_22 e = .supports ↔ e.scope check_f121466f2ac8_22.lead = .yes ∧
      e.subject check_f121466f2ac8_22.lead = .yes ∧ frameMatches check_f121466f2ac8_22 e = .yes ∧ e.excepted = .no ∧
      found check_f121466f2ac8_22 e true = true ∧ found check_f121466f2ac8_22 e false = false :=
  support_iff check_f121466f2ac8_22 e
example : tests check_f121466f2ac8_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第二十六条（节选）　农业合作试验区内的各级人民政府应当建立健全保护台湾同胞合法权益的规章制度，设立台湾同胞举报投诉中心，及时处理投诉。
明确要求的主语或事项与履行记录
-/
def check_f121466f2ac8_26 : Rule :=
  ⟨"农业合作试验区内的各级人民政府", .subject, "应当建立健全保护台湾同胞合法权益的规章制度，设立台湾同胞举报投诉中心，及时处理投诉"⟩
theorem rule_f121466f2ac8_26 (e : Evidence) :
    review check_f121466f2ac8_26 e = .supports ↔ e.scope check_f121466f2ac8_26.lead = .yes ∧
      e.subject check_f121466f2ac8_26.lead = .yes ∧ frameMatches check_f121466f2ac8_26 e = .yes ∧ e.excepted = .no ∧
      found check_f121466f2ac8_26 e true = true ∧ found check_f121466f2ac8_26 e false = false :=
  support_iff check_f121466f2ac8_26 e
example : tests check_f121466f2ac8_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
