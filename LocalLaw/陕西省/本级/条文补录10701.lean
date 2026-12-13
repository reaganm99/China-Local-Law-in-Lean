import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第五十七条（节选）　自贸试验区应当创新政务服务模式，推进数字政府建设和公共服务数字化，整合优化网上办事系统及业务流程，实现政务服务事项一网通办。
主语或事项与履行记录
-/
def check_614625c854e5_57 : Rule :=
  ⟨"自贸试验区", .subject, "应当创新政务服务模式，推进数字政府建设和公共服务数字化，整合优化网上办事系统及业务流程，实现政务服务事项一网通办"⟩
theorem rule_614625c854e5_57 (e : Evidence) :
    review check_614625c854e5_57 e = .supports ↔ e.scope check_614625c854e5_57.lead = .yes ∧
      e.subject check_614625c854e5_57.lead = .yes ∧ frameMatches check_614625c854e5_57 e = .yes ∧ e.excepted = .no ∧
      found check_614625c854e5_57 e true = true ∧ found check_614625c854e5_57 e false = false :=
  support_iff check_614625c854e5_57 e
example : tests check_614625c854e5_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第十条（节选）　继续教育的内容应当具有针对性、实用性和先进性，结合现代科学技术发展，根据本单位工作需要和专业技术人员的知识结构、业务水平的实际情况确定。
主语或事项与履行记录
-/
def check_83f1a18ed8b6_10 : Rule :=
  ⟨"继续教育的内容", .subject, "应当具有针对性、实用性和先进性，结合现代科学技术发展，根据本单位工作需要和专业技术人员的知识结构、业务水平的实际情况确定"⟩
theorem rule_83f1a18ed8b6_10 (e : Evidence) :
    review check_83f1a18ed8b6_10 e = .supports ↔ e.scope check_83f1a18ed8b6_10.lead = .yes ∧
      e.subject check_83f1a18ed8b6_10.lead = .yes ∧ frameMatches check_83f1a18ed8b6_10 e = .yes ∧ e.excepted = .no ∧
      found check_83f1a18ed8b6_10 e true = true ∧ found check_83f1a18ed8b6_10 e false = false :=
  support_iff check_83f1a18ed8b6_10 e
example : tests check_83f1a18ed8b6_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第十九条（节选）　建设布局和土地利用不合理、住宅建筑不规范、基础和公共设施不完善的村庄，应当按照规划逐步进行改建、改造，达到村庄规划的要求。
主语或事项与履行记录
-/
def check_8cf4d2f42fa4_19 : Rule :=
  ⟨"建设布局和土地利用不合理、住宅建筑不规范、基础和公共设施不完善的村庄，", .subject, "应当按照规划逐步进行改建、改造，达到村庄规划的要求"⟩
theorem rule_8cf4d2f42fa4_19 (e : Evidence) :
    review check_8cf4d2f42fa4_19 e = .supports ↔ e.scope check_8cf4d2f42fa4_19.lead = .yes ∧
      e.subject check_8cf4d2f42fa4_19.lead = .yes ∧ frameMatches check_8cf4d2f42fa4_19 e = .yes ∧ e.excepted = .no ∧
      found check_8cf4d2f42fa4_19 e true = true ∧ found check_8cf4d2f42fa4_19 e false = false :=
  support_iff check_8cf4d2f42fa4_19 e
example : tests check_8cf4d2f42fa4_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第十二条（节选）　常务委员会组成人员在常务委员会会议上，应当围绕会议议题积极发表意见。
主语或事项与履行记录
-/
def check_91fc532e592d_12 : Rule :=
  ⟨"常务委员会组成人员在常务委员会会议上，", .subject, "应当围绕会议议题积极发表意见"⟩
theorem rule_91fc532e592d_12 (e : Evidence) :
    review check_91fc532e592d_12 e = .supports ↔ e.scope check_91fc532e592d_12.lead = .yes ∧
      e.subject check_91fc532e592d_12.lead = .yes ∧ frameMatches check_91fc532e592d_12 e = .yes ∧ e.excepted = .no ∧
      found check_91fc532e592d_12 e true = true ∧ found check_91fc532e592d_12 e false = false :=
  support_iff check_91fc532e592d_12 e
example : tests check_91fc532e592d_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第十八条（节选）　妇女节、青年节、少数民族传统节日等部分公民节日期间,用人单位安排劳动者休息或者参加节日活动的,应当视同其正常劳动支付工资。
主语或事项与履行记录
-/
def check_0abbfd823baa_18 : Rule :=
  ⟨"妇女节、青年节、少数民族传统节日等部分公民节日期间,用人单位安排劳动者休息或者参加节日活动的,", .subject, "应当视同其正常劳动支付工资"⟩
theorem rule_0abbfd823baa_18 (e : Evidence) :
    review check_0abbfd823baa_18 e = .supports ↔ e.scope check_0abbfd823baa_18.lead = .yes ∧
      e.subject check_0abbfd823baa_18.lead = .yes ∧ frameMatches check_0abbfd823baa_18 e = .yes ∧ e.excepted = .no ∧
      found check_0abbfd823baa_18 e true = true ∧ found check_0abbfd823baa_18 e false = false :=
  support_iff check_0abbfd823baa_18 e
example : tests check_0abbfd823baa_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第三十九条（节选）　区域性行业性工资集体协商内容应当包括本区域或者本行业的劳动报酬、工资调整幅度、工资支付办法、劳动定额、劳动条件、工作时间等相关事项。
主语或事项与履行记录
-/
def check_99a20e2e8c05_39 : Rule :=
  ⟨"区域性行业性工资集体协商内容", .subject, "应当包括本区域或者本行业的劳动报酬、工资调整幅度、工资支付办法、劳动定额、劳动条件、工作时间等相关事项"⟩
theorem rule_99a20e2e8c05_39 (e : Evidence) :
    review check_99a20e2e8c05_39 e = .supports ↔ e.scope check_99a20e2e8c05_39.lead = .yes ∧
      e.subject check_99a20e2e8c05_39.lead = .yes ∧ frameMatches check_99a20e2e8c05_39 e = .yes ∧ e.excepted = .no ∧
      found check_99a20e2e8c05_39 e true = true ∧ found check_99a20e2e8c05_39 e false = false :=
  support_iff check_99a20e2e8c05_39 e
example : tests check_99a20e2e8c05_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第八条（节选）　参加集体协商的双方代表人数应当对等，每方代表为三至十名，并各确定一名首席代表。
主语或事项与履行记录
-/
def check_2ad3164c83ee_8 : Rule :=
  ⟨"参加集体协商的双方代表人数", .subject, "应当对等，每方代表为三至十名，并各确定一名首席代表"⟩
theorem rule_2ad3164c83ee_8 (e : Evidence) :
    review check_2ad3164c83ee_8 e = .supports ↔ e.scope check_2ad3164c83ee_8.lead = .yes ∧
      e.subject check_2ad3164c83ee_8.lead = .yes ∧ frameMatches check_2ad3164c83ee_8 e = .yes ∧ e.excepted = .no ∧
      found check_2ad3164c83ee_8 e true = true ∧ found check_2ad3164c83ee_8 e false = false :=
  support_iff check_2ad3164c83ee_8 e
example : tests check_2ad3164c83ee_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第九条（节选）　各类市场主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，自觉维护市场秩序，履行安全、质量、卫生、资源环境、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则。
主语或事项与履行记录
-/
def check_7d5f79c19065_9 : Rule :=
  ⟨"各类市场主体", .subject, "应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，自觉维护市场秩序，履行安全、质量、卫生、资源环境、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则"⟩
theorem rule_7d5f79c19065_9 (e : Evidence) :
    review check_7d5f79c19065_9 e = .supports ↔ e.scope check_7d5f79c19065_9.lead = .yes ∧
      e.subject check_7d5f79c19065_9.lead = .yes ∧ frameMatches check_7d5f79c19065_9 e = .yes ∧ e.excepted = .no ∧
      found check_7d5f79c19065_9 e true = true ∧ found check_7d5f79c19065_9 e false = false :=
  support_iff check_7d5f79c19065_9 e
example : tests check_7d5f79c19065_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第六十九条（节选）　县级以上人民政府及有关部门制定产业发展、资金支持、招商引资、招标投标、政府采购、经营行为规范、资质标准等与市场主体生产经营活动密切相关的政策措施，应当进行公平竞争审查。
主语或事项与履行记录
-/
def check_7d5f79c19065_69 : Rule :=
  ⟨"县级以上人民政府及有关部门制定产业发展、资金支持、招商引资、招标投标、政府采购、经营行为规范、资质标准等与市场主体生产经营活动密切相关的政策措施，", .subject, "应当进行公平竞争审查"⟩
theorem rule_7d5f79c19065_69 (e : Evidence) :
    review check_7d5f79c19065_69 e = .supports ↔ e.scope check_7d5f79c19065_69.lead = .yes ∧
      e.subject check_7d5f79c19065_69.lead = .yes ∧ frameMatches check_7d5f79c19065_69 e = .yes ∧ e.excepted = .no ∧
      found check_7d5f79c19065_69 e true = true ∧ found check_7d5f79c19065_69 e false = false :=
  support_iff check_7d5f79c19065_69 e
example : tests check_7d5f79c19065_69 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第四十五条（节选）　县级以上残联应当创新残疾人康复健身形式和方法，推广残疾人康复健身项目，开展适合各类别残疾人不同特点和需求的健身活动，组织和支持残疾人参加国内、国际赛事和交流活动。
主语或事项与履行记录
-/
def check_754ec10b081f_45 : Rule :=
  ⟨"县级以上残联", .subject, "应当创新残疾人康复健身形式和方法，推广残疾人康复健身项目，开展适合各类别残疾人不同特点和需求的健身活动，组织和支持残疾人参加国内、国际赛事和交流活动"⟩
theorem rule_754ec10b081f_45 (e : Evidence) :
    review check_754ec10b081f_45 e = .supports ↔ e.scope check_754ec10b081f_45.lead = .yes ∧
      e.subject check_754ec10b081f_45.lead = .yes ∧ frameMatches check_754ec10b081f_45 e = .yes ∧ e.excepted = .no ∧
      found check_754ec10b081f_45 e true = true ∧ found check_754ec10b081f_45 e false = false :=
  support_iff check_754ec10b081f_45 e
example : tests check_754ec10b081f_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第三十一条（节选）　〔企业信用信息使用〕行政机关、行使管理公共事务职能的组织在日常监督管理以及政府采购、招标投标、项目审批、专项资金安排、政府资金补贴、招商引资等涉及公共利益的领域和重点工作中，应当将企业信用信息作为行政决策的重要依据，推行企业信用评价制度，拓展企业信用评价信息的应用范围，提高社会管理和公共服务水平。
主语或事项与履行记录
-/
def check_dc5012fa6e24_31 : Rule :=
  ⟨"〔企业信用信息使用〕行政机关、行使管理公共事务职能的组织在日常监督管理以及政府采购、招标投标、项目审批、专项资金安排、政府资金补贴、招商引资等涉及公共利益的领域和重点工作中，", .subject, "应当将企业信用信息作为行政决策的重要依据，推行企业信用评价制度，拓展企业信用评价信息的应用范围，提高社会管理和公共服务水平"⟩
theorem rule_dc5012fa6e24_31 (e : Evidence) :
    review check_dc5012fa6e24_31 e = .supports ↔ e.scope check_dc5012fa6e24_31.lead = .yes ∧
      e.subject check_dc5012fa6e24_31.lead = .yes ∧ frameMatches check_dc5012fa6e24_31 e = .yes ∧ e.excepted = .no ∧
      found check_dc5012fa6e24_31 e true = true ∧ found check_dc5012fa6e24_31 e false = false :=
  support_iff check_dc5012fa6e24_31 e
example : tests check_dc5012fa6e24_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第十六条（节选）　公路建设项目的设计单位、施工单位和工程监理单位等，应当遵循公开、公平、公正的原则，通过招标投标方式确定。
主语或事项与履行记录
-/
def check_d932bb9df816_16 : Rule :=
  ⟨"公路建设项目的设计单位、施工单位和工程监理单位等，", .subject, "应当遵循公开、公平、公正的原则，通过招标投标方式确定"⟩
theorem rule_d932bb9df816_16 (e : Evidence) :
    review check_d932bb9df816_16 e = .supports ↔ e.scope check_d932bb9df816_16.lead = .yes ∧
      e.subject check_d932bb9df816_16.lead = .yes ∧ frameMatches check_d932bb9df816_16 e = .yes ∧ e.excepted = .no ∧
      found check_d932bb9df816_16 e true = true ∧ found check_d932bb9df816_16 e false = false :=
  support_iff check_d932bb9df816_16 e
example : tests check_d932bb9df816_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第七条（节选）　交通运输行政执法人员执行公务，应当统一着装，佩戴标志，持证上岗。
主语或事项与履行记录
-/
def check_ac112346eb59_7 : Rule :=
  ⟨"交通运输行政执法人员执行公务，", .subject, "应当统一着装，佩戴标志，持证上岗"⟩
theorem rule_ac112346eb59_7 (e : Evidence) :
    review check_ac112346eb59_7 e = .supports ↔ e.scope check_ac112346eb59_7.lead = .yes ∧
      e.subject check_ac112346eb59_7.lead = .yes ∧ frameMatches check_ac112346eb59_7 e = .yes ∧ e.excepted = .no ∧
      found check_ac112346eb59_7 e true = true ∧ found check_ac112346eb59_7 e false = false :=
  support_iff check_ac112346eb59_7 e
example : tests check_ac112346eb59_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第二十一条（节选）　公路改建、扩建和养护作业，应当按照公路施工、养护规范堆放物料，设置施工标志、安全标志或者绕道行驶标志，竣工后及时清理现场，保证车辆和行人安全通行。
主语或事项与履行记录
-/
def check_ac112346eb59_21 : Rule :=
  ⟨"公路改建、扩建和养护作业，", .subject, "应当按照公路施工、养护规范堆放物料，设置施工标志、安全标志或者绕道行驶标志，竣工后及时清理现场，保证车辆和行人安全通行"⟩
theorem rule_ac112346eb59_21 (e : Evidence) :
    review check_ac112346eb59_21 e = .supports ↔ e.scope check_ac112346eb59_21.lead = .yes ∧
      e.subject check_ac112346eb59_21.lead = .yes ∧ frameMatches check_ac112346eb59_21 e = .yes ∧ e.excepted = .no ∧
      found check_ac112346eb59_21 e true = true ∧ found check_ac112346eb59_21 e false = false :=
  support_iff check_ac112346eb59_21 e
example : tests check_ac112346eb59_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第三十条（节选）　自然资源、住房城乡建设主管部门审批临近公路建筑控制区的建设项目和建设用地，应当按照本条例规定注明建筑物、构筑物与公路的控制距离。
主语或事项与履行记录
-/
def check_ac112346eb59_30 : Rule :=
  ⟨"自然资源、住房城乡建设主管部门审批临近公路建筑控制区的建设项目和建设用地，", .subject, "应当按照本条例规定注明建筑物、构筑物与公路的控制距离"⟩
theorem rule_ac112346eb59_30 (e : Evidence) :
    review check_ac112346eb59_30 e = .supports ↔ e.scope check_ac112346eb59_30.lead = .yes ∧
      e.subject check_ac112346eb59_30.lead = .yes ∧ frameMatches check_ac112346eb59_30 e = .yes ∧ e.excepted = .no ∧
      found check_ac112346eb59_30 e true = true ∧ found check_ac112346eb59_30 e false = false :=
  support_iff check_ac112346eb59_30 e
example : tests check_ac112346eb59_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第二十五条（节选）　劳动保障行政部门对工会提出的处理请求，应当依法办理。
主语或事项与履行记录
-/
def check_f5b1dab6d0c9_25 : Rule :=
  ⟨"劳动保障行政部门对工会提出的处理请求，", .subject, "应当依法办理"⟩
theorem rule_f5b1dab6d0c9_25 (e : Evidence) :
    review check_f5b1dab6d0c9_25 e = .supports ↔ e.scope check_f5b1dab6d0c9_25.lead = .yes ∧
      e.subject check_f5b1dab6d0c9_25.lead = .yes ∧ frameMatches check_f5b1dab6d0c9_25 e = .yes ∧ e.excepted = .no ∧
      found check_f5b1dab6d0c9_25 e true = true ∧ found check_f5b1dab6d0c9_25 e false = false :=
  support_iff check_f5b1dab6d0c9_25 e
example : tests check_f5b1dab6d0c9_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第二十六条（节选）　笔录应当由劳动监察员和被询问人或者用人单位的有关人员签名或者盖章。
主语或事项与履行记录
-/
def check_f5b1dab6d0c9_26 : Rule :=
  ⟨"笔录", .subject, "应当由劳动监察员和被询问人或者用人单位的有关人员签名或者盖章"⟩
theorem rule_f5b1dab6d0c9_26 (e : Evidence) :
    review check_f5b1dab6d0c9_26 e = .supports ↔ e.scope check_f5b1dab6d0c9_26.lead = .yes ∧
      e.subject check_f5b1dab6d0c9_26.lead = .yes ∧ frameMatches check_f5b1dab6d0c9_26 e = .yes ∧ e.excepted = .no ∧
      found check_f5b1dab6d0c9_26 e true = true ∧ found check_f5b1dab6d0c9_26 e false = false :=
  support_iff check_f5b1dab6d0c9_26 e
example : tests check_f5b1dab6d0c9_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第四十八条（节选）　历史文化名城、名镇、名村所在地的市、县（区）人民政府应当依托各类历史文化遗产，培育区域特色文旅产业和品牌建设，加快历史文化资源优势向产业优势转变，助力乡村振兴，推动县域经济高质量发展。
主语或事项与履行记录
-/
def check_d3e0ed22b841_48 : Rule :=
  ⟨"历史文化名城、名镇、名村所在地的市、县（区）人民政府", .subject, "应当依托各类历史文化遗产，培育区域特色文旅产业和品牌建设，加快历史文化资源优势向产业优势转变，助力乡村振兴，推动县域经济高质量发展"⟩
theorem rule_d3e0ed22b841_48 (e : Evidence) :
    review check_d3e0ed22b841_48 e = .supports ↔ e.scope check_d3e0ed22b841_48.lead = .yes ∧
      e.subject check_d3e0ed22b841_48.lead = .yes ∧ frameMatches check_d3e0ed22b841_48 e = .yes ∧ e.excepted = .no ∧
      found check_d3e0ed22b841_48 e true = true ∧ found check_d3e0ed22b841_48 e false = false :=
  support_iff check_d3e0ed22b841_48 e
example : tests check_d3e0ed22b841_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第二十一条（节选）　国有自然资源资产报表应当从数量、质量、分布、权属、用途、价值、收益等方面，全面、准确反映土地、矿产、森林、草原、湿地、水、野生动植物资源等各类国有自然资源资产情况。
主语或事项与履行记录
-/
def check_b507347d699a_21 : Rule :=
  ⟨"国有自然资源资产报表", .subject, "应当从数量、质量、分布、权属、用途、价值、收益等方面，全面、准确反映土地、矿产、森林、草原、湿地、水、野生动植物资源等各类国有自然资源资产情况"⟩
theorem rule_b507347d699a_21 (e : Evidence) :
    review check_b507347d699a_21 e = .supports ↔ e.scope check_b507347d699a_21.lead = .yes ∧
      e.subject check_b507347d699a_21.lead = .yes ∧ frameMatches check_b507347d699a_21 e = .yes ∧ e.excepted = .no ∧
      found check_b507347d699a_21 e true = true ∧ found check_b507347d699a_21 e false = false :=
  support_iff check_b507347d699a_21 e
example : tests check_b507347d699a_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第二十条（节选）　以地下水作为供水水源或者对地下水环境可能产生影响的建设项目，其依法编制的生态环境影响评价报告应当包括地下水影响评价的内容。
主语或事项与履行记录
-/
def check_5cbe3c1717c0_20 : Rule :=
  ⟨"以地下水作为供水水源或者对地下水环境可能产生影响的建设项目，其依法编制的生态环境影响评价报告", .subject, "应当包括地下水影响评价的内容"⟩
theorem rule_5cbe3c1717c0_20 (e : Evidence) :
    review check_5cbe3c1717c0_20 e = .supports ↔ e.scope check_5cbe3c1717c0_20.lead = .yes ∧
      e.subject check_5cbe3c1717c0_20.lead = .yes ∧ frameMatches check_5cbe3c1717c0_20 e = .yes ∧ e.excepted = .no ∧
      found check_5cbe3c1717c0_20 e true = true ∧ found check_5cbe3c1717c0_20 e false = false :=
  support_iff check_5cbe3c1717c0_20 e
example : tests check_5cbe3c1717c0_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第四条（节选）　地方病防治工作应当坚持政府领导，部门协作，预防为主，防治结合，因地制宜，综合施策的原则。
主语或事项与履行记录
-/
def check_b07df037f05a_4 : Rule :=
  ⟨"地方病防治工作", .subject, "应当坚持政府领导，部门协作，预防为主，防治结合，因地制宜，综合施策的原则"⟩
theorem rule_b07df037f05a_4 (e : Evidence) :
    review check_b07df037f05a_4 e = .supports ↔ e.scope check_b07df037f05a_4.lead = .yes ∧
      e.subject check_b07df037f05a_4.lead = .yes ∧ frameMatches check_b07df037f05a_4 e = .yes ∧ e.excepted = .no ∧
      found check_b07df037f05a_4 e true = true ∧ found check_b07df037f05a_4 e false = false :=
  support_iff check_b07df037f05a_4 e
example : tests check_b07df037f05a_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第十二条（节选）　县级以上人民政府对不宜人群生存的地方病重病区，应当有计划地采取移民措施。
主语或事项与履行记录
-/
def check_b07df037f05a_12 : Rule :=
  ⟨"县级以上人民政府对不宜人群生存的地方病重病区，", .subject, "应当有计划地采取移民措施"⟩
theorem rule_b07df037f05a_12 (e : Evidence) :
    review check_b07df037f05a_12 e = .supports ↔ e.scope check_b07df037f05a_12.lead = .yes ∧
      e.subject check_b07df037f05a_12.lead = .yes ∧ frameMatches check_b07df037f05a_12 e = .yes ∧ e.excepted = .no ∧
      found check_b07df037f05a_12 e true = true ∧ found check_b07df037f05a_12 e false = false :=
  support_iff check_b07df037f05a_12 e
example : tests check_b07df037f05a_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第二十九条（节选）　设区的市、县（市）、镇人民政府应当根据区域性城镇体系规划、城乡一体化建设规划、城市总体规划、镇总体规划、土地利用总体规划和年度计划、国民经济和社会发展规划，制定近期建设规划，报总体规划审批机关和本级人民代表大会常务委员会或者镇人民代表大会备案。
主语或事项与履行记录
-/
def check_ec7ce2025d74_29 : Rule :=
  ⟨"设区的市、县（市）、镇人民政府", .subject, "应当根据区域性城镇体系规划、城乡一体化建设规划、城市总体规划、镇总体规划、土地利用总体规划和年度计划、国民经济和社会发展规划，制定近期建设规划，报总体规划审批机关和本级人民代表大会常务委员会或者镇人民代表大会备案"⟩
theorem rule_ec7ce2025d74_29 (e : Evidence) :
    review check_ec7ce2025d74_29 e = .supports ↔ e.scope check_ec7ce2025d74_29.lead = .yes ∧
      e.subject check_ec7ce2025d74_29.lead = .yes ∧ frameMatches check_ec7ce2025d74_29 e = .yes ∧ e.excepted = .no ∧
      found check_ec7ce2025d74_29 e true = true ∧ found check_ec7ce2025d74_29 e false = false :=
  support_iff check_ec7ce2025d74_29 e
example : tests check_ec7ce2025d74_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第八条（节选）　编制国土空间总体规划，应当根据城市空间结构、功能布局、使用需求、景观保护控制等，结合城市地域特色、文化内涵合理规划，科学布局城市公共空间。
主语或事项与履行记录
-/
def check_36bb073df22f_8 : Rule :=
  ⟨"编制国土空间总体规划，", .subject, "应当根据城市空间结构、功能布局、使用需求、景观保护控制等，结合城市地域特色、文化内涵合理规划，科学布局城市公共空间"⟩
theorem rule_36bb073df22f_8 (e : Evidence) :
    review check_36bb073df22f_8 e = .supports ↔ e.scope check_36bb073df22f_8.lead = .yes ∧
      e.subject check_36bb073df22f_8.lead = .yes ∧ frameMatches check_36bb073df22f_8 e = .yes ∧ e.excepted = .no ∧
      found check_36bb073df22f_8 e true = true ∧ found check_36bb073df22f_8 e false = false :=
  support_iff check_36bb073df22f_8 e
example : tests check_36bb073df22f_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第二十九条（节选）　公共停车场收费实行政府定价，应当区别不同区域、不同停车时间确定停车收费标准。
主语或事项与履行记录
-/
def check_36bb073df22f_29 : Rule :=
  ⟨"公共停车场收费实行政府定价，", .subject, "应当区别不同区域、不同停车时间确定停车收费标准"⟩
theorem rule_36bb073df22f_29 (e : Evidence) :
    review check_36bb073df22f_29 e = .supports ↔ e.scope check_36bb073df22f_29.lead = .yes ∧
      e.subject check_36bb073df22f_29.lead = .yes ∧ frameMatches check_36bb073df22f_29 e = .yes ∧ e.excepted = .no ∧
      found check_36bb073df22f_29 e true = true ∧ found check_36bb073df22f_29 e false = false :=
  support_iff check_36bb073df22f_29 e
example : tests check_36bb073df22f_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第十八条（节选）　城市管理综合执法人员从事执法活动，应当着统一制式服装，配带统一标志标识，做到仪容严整、举止端庄、语言文明、行为规范。
主语或事项与履行记录
-/
def check_472d861e4bd9_18 : Rule :=
  ⟨"城市管理综合执法人员从事执法活动，", .subject, "应当着统一制式服装，配带统一标志标识，做到仪容严整、举止端庄、语言文明、行为规范"⟩
theorem rule_472d861e4bd9_18 (e : Evidence) :
    review check_472d861e4bd9_18 e = .supports ↔ e.scope check_472d861e4bd9_18.lead = .yes ∧
      e.subject check_472d861e4bd9_18.lead = .yes ∧ frameMatches check_472d861e4bd9_18 e = .yes ∧ e.excepted = .no ∧
      found check_472d861e4bd9_18 e true = true ∧ found check_472d861e4bd9_18 e false = false :=
  support_iff check_472d861e4bd9_18 e
example : tests check_472d861e4bd9_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第三十一条（节选）　见义勇为奖励和保护资金、见义勇为基金应当严格管理，专款专用，每年向社会公布使用情况，依法接受财政、审计等有关部门和社会的监督。
主语或事项与履行记录
-/
def check_4ca281ff9f8d_31 : Rule :=
  ⟨"见义勇为奖励和保护资金、见义勇为基金", .subject, "应当严格管理，专款专用，每年向社会公布使用情况，依法接受财政、审计等有关部门和社会的监督"⟩
theorem rule_4ca281ff9f8d_31 (e : Evidence) :
    review check_4ca281ff9f8d_31 e = .supports ↔ e.scope check_4ca281ff9f8d_31.lead = .yes ∧
      e.subject check_4ca281ff9f8d_31.lead = .yes ∧ frameMatches check_4ca281ff9f8d_31 e = .yes ∧ e.excepted = .no ∧
      found check_4ca281ff9f8d_31 e true = true ∧ found check_4ca281ff9f8d_31 e false = false :=
  support_iff check_4ca281ff9f8d_31 e
example : tests check_4ca281ff9f8d_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第四十条（节选）　县级以上人民政府用于实施义务教育财政拨款的增长比例应当高于财政经常性收入的增长比例，保证按照在校学生人数平均的义务教育费用逐步增长，保证教职工工资和学生人均公用经费逐步增长。
主语或事项与履行记录
-/
def check_d267e6151080_40 : Rule :=
  ⟨"县级以上人民政府用于实施义务教育财政拨款的增长比例", .subject, "应当高于财政经常性收入的增长比例，保证按照在校学生人数平均的义务教育费用逐步增长，保证教职工工资和学生人均公用经费逐步增长"⟩
theorem rule_d267e6151080_40 (e : Evidence) :
    review check_d267e6151080_40 e = .supports ↔ e.scope check_d267e6151080_40.lead = .yes ∧
      e.subject check_d267e6151080_40.lead = .yes ∧ frameMatches check_d267e6151080_40 e = .yes ∧ e.excepted = .no ∧
      found check_d267e6151080_40 e true = true ∧ found check_d267e6151080_40 e false = false :=
  support_iff check_d267e6151080_40 e
example : tests check_d267e6151080_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第十六条（节选）　承包方家庭成员因年龄、身体、就业等原因无法继续耕种的，发包方应当引导、支持承包方通过农业生产托管、土地经营权依法流转等方式进行耕种。
前件与履行记录
-/
def check_f9e96bf302b1_16 : Rule :=
  ⟨"承包方家庭成员因年龄、身体、就业等原因无法继续耕种的，发包方", .condition, "应当引导、支持承包方通过农业生产托管、土地经营权依法流转等方式进行耕种"⟩
theorem rule_f9e96bf302b1_16 (e : Evidence) :
    review check_f9e96bf302b1_16 e = .supports ↔ e.scope check_f9e96bf302b1_16.lead = .yes ∧
      e.subject check_f9e96bf302b1_16.lead = .yes ∧ frameMatches check_f9e96bf302b1_16 e = .yes ∧ e.excepted = .no ∧
      found check_f9e96bf302b1_16 e true = true ∧ found check_f9e96bf302b1_16 e false = false :=
  support_iff check_f9e96bf302b1_16 e
example : tests check_f9e96bf302b1_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第五十五条（节选）　撤职案应当写明撤职的对象和理由并提供有关事实材料。
主语或事项与履行记录
-/
def check_221747cf4789_55 : Rule :=
  ⟨"撤职案", .subject, "应当写明撤职的对象和理由并提供有关事实材料"⟩
theorem rule_221747cf4789_55 (e : Evidence) :
    review check_221747cf4789_55 e = .supports ↔ e.scope check_221747cf4789_55.lead = .yes ∧
      e.subject check_221747cf4789_55.lead = .yes ∧ frameMatches check_221747cf4789_55 e = .yes ∧ e.excepted = .no ∧
      found check_221747cf4789_55 e true = true ∧ found check_221747cf4789_55 e false = false :=
  support_iff check_221747cf4789_55 e
example : tests check_221747cf4789_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第十五条（节选）　妇女联合会应当畅通诉求表达渠道，倾听妇女意见，反映妇女诉求。
主语或事项与履行记录
-/
def check_14f4b20b85f3_15 : Rule :=
  ⟨"妇女联合会", .subject, "应当畅通诉求表达渠道，倾听妇女意见，反映妇女诉求"⟩
theorem rule_14f4b20b85f3_15 (e : Evidence) :
    review check_14f4b20b85f3_15 e = .supports ↔ e.scope check_14f4b20b85f3_15.lead = .yes ∧
      e.subject check_14f4b20b85f3_15.lead = .yes ∧ frameMatches check_14f4b20b85f3_15 e = .yes ∧ e.excepted = .no ∧
      found check_14f4b20b85f3_15 e true = true ∧ found check_14f4b20b85f3_15 e false = false :=
  support_iff check_14f4b20b85f3_15 e
example : tests check_14f4b20b85f3_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第二十六条（节选）　图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地、法治教育实践基地应当为开展家庭教育活动提供支持，每年定期开展公益性家庭教育宣传、指导服务，组织培训讲座、亲子活动、家庭读书等活动，开发多样化家庭教育类公共文化服务产品。
主语或事项与履行记录
-/
def check_46d9e6c60d7d_26 : Rule :=
  ⟨"图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地、法治教育实践基地", .subject, "应当为开展家庭教育活动提供支持，每年定期开展公益性家庭教育宣传、指导服务，组织培训讲座、亲子活动、家庭读书等活动，开发多样化家庭教育类公共文化服务产品"⟩
theorem rule_46d9e6c60d7d_26 (e : Evidence) :
    review check_46d9e6c60d7d_26 e = .supports ↔ e.scope check_46d9e6c60d7d_26.lead = .yes ∧
      e.subject check_46d9e6c60d7d_26.lead = .yes ∧ frameMatches check_46d9e6c60d7d_26 e = .yes ∧ e.excepted = .no ∧
      found check_46d9e6c60d7d_26 e true = true ∧ found check_46d9e6c60d7d_26 e false = false :=
  support_iff check_46d9e6c60d7d_26 e
example : tests check_46d9e6c60d7d_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第七条（节选）　省和归侨、侨眷人数较多的设区的市、县（市、区）人民代表大会应当有适当名额的归侨、侨眷代表。
主语或事项与履行记录
-/
def check_00cac4a9806e_7 : Rule :=
  ⟨"省和归侨、侨眷人数较多的设区的市、县（市、区）人民代表大会", .subject, "应当有适当名额的归侨、侨眷代表"⟩
theorem rule_00cac4a9806e_7 (e : Evidence) :
    review check_00cac4a9806e_7 e = .supports ↔ e.scope check_00cac4a9806e_7.lead = .yes ∧
      e.subject check_00cac4a9806e_7.lead = .yes ∧ frameMatches check_00cac4a9806e_7 e = .yes ∧ e.excepted = .no ∧
      found check_00cac4a9806e_7 e true = true ∧ found check_00cac4a9806e_7 e false = false :=
  support_iff check_00cac4a9806e_7 e
example : tests check_00cac4a9806e_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第四条（节选）　教师应当忠诚于人民的教育事业，遵守职业道德规范，教书育人，为人师表，关心和爱护学生，完成教育教学工作任务。
主语或事项与履行记录
-/
def check_e0bc554e1d1d_4 : Rule :=
  ⟨"教师", .subject, "应当忠诚于人民的教育事业，遵守职业道德规范，教书育人，为人师表，关心和爱护学生，完成教育教学工作任务"⟩
theorem rule_e0bc554e1d1d_4 (e : Evidence) :
    review check_e0bc554e1d1d_4 e = .supports ↔ e.scope check_e0bc554e1d1d_4.lead = .yes ∧
      e.subject check_e0bc554e1d1d_4.lead = .yes ∧ frameMatches check_e0bc554e1d1d_4 e = .yes ∧ e.excepted = .no ∧
      found check_e0bc554e1d1d_4 e true = true ∧ found check_e0bc554e1d1d_4 e false = false :=
  support_iff check_e0bc554e1d1d_4 e
example : tests check_e0bc554e1d1d_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第二十四条（节选）　教育费附加收入应当按一定比例用于义务教育阶段的特殊教育。
主语或事项与履行记录
-/
def check_bed25dc007e5_24 : Rule :=
  ⟨"教育费附加收入", .subject, "应当按一定比例用于义务教育阶段的特殊教育"⟩
theorem rule_bed25dc007e5_24 (e : Evidence) :
    review check_bed25dc007e5_24 e = .supports ↔ e.scope check_bed25dc007e5_24.lead = .yes ∧
      e.subject check_bed25dc007e5_24.lead = .yes ∧ frameMatches check_bed25dc007e5_24 e = .yes ∧ e.excepted = .no ∧
      found check_bed25dc007e5_24 e true = true ∧ found check_bed25dc007e5_24 e false = false :=
  support_iff check_bed25dc007e5_24 e
example : tests check_bed25dc007e5_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第二十七条（节选）　县级以上人民政府通过政府出资、政策扶持或者社会筹资等多种形式增加的公益性岗位，应当按10%的比例安排符合条件的残疾人就业。
主语或事项与履行记录
-/
def check_bed25dc007e5_27 : Rule :=
  ⟨"县级以上人民政府通过政府出资、政策扶持或者社会筹资等多种形式增加的公益性岗位，", .subject, "应当按10%的比例安排符合条件的残疾人就业"⟩
theorem rule_bed25dc007e5_27 (e : Evidence) :
    review check_bed25dc007e5_27 e = .supports ↔ e.scope check_bed25dc007e5_27.lead = .yes ∧
      e.subject check_bed25dc007e5_27.lead = .yes ∧ frameMatches check_bed25dc007e5_27 e = .yes ∧ e.excepted = .no ∧
      found check_bed25dc007e5_27 e true = true ∧ found check_bed25dc007e5_27 e false = false :=
  support_iff check_bed25dc007e5_27 e
example : tests check_bed25dc007e5_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第十三条（节选）　筛查出的高危孕产妇应当到有条件的母婴保健服务机构接受产前检查和监护。
主语或事项与履行记录
-/
def check_9bcc500c60e1_13 : Rule :=
  ⟨"筛查出的高危孕产妇", .subject, "应当到有条件的母婴保健服务机构接受产前检查和监护"⟩
theorem rule_9bcc500c60e1_13 (e : Evidence) :
    review check_9bcc500c60e1_13 e = .supports ↔ e.scope check_9bcc500c60e1_13.lead = .yes ∧
      e.subject check_9bcc500c60e1_13.lead = .yes ∧ frameMatches check_9bcc500c60e1_13 e = .yes ∧ e.excepted = .no ∧
      found check_9bcc500c60e1_13 e true = true ∧ found check_9bcc500c60e1_13 e false = false :=
  support_iff check_9bcc500c60e1_13 e
example : tests check_9bcc500c60e1_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第十八条（节选）　孕产妇应当到母婴保健服务机构住院分娩。
主语或事项与履行记录
-/
def check_9bcc500c60e1_18 : Rule :=
  ⟨"孕产妇", .subject, "应当到母婴保健服务机构住院分娩"⟩
theorem rule_9bcc500c60e1_18 (e : Evidence) :
    review check_9bcc500c60e1_18 e = .supports ↔ e.scope check_9bcc500c60e1_18.lead = .yes ∧
      e.subject check_9bcc500c60e1_18.lead = .yes ∧ frameMatches check_9bcc500c60e1_18 e = .yes ∧ e.excepted = .no ∧
      found check_9bcc500c60e1_18 e true = true ∧ found check_9bcc500c60e1_18 e false = false :=
  support_iff check_9bcc500c60e1_18 e
example : tests check_9bcc500c60e1_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第五条（节选）　大中城市的水净化设施、供水管网、雨水和下水排放管网、污水处理、中水回用、节约用水等设施，应当与其他市政设施统一规划、建设和管理。
主语或事项与履行记录
-/
def check_c8ac1cd755d4_5 : Rule :=
  ⟨"大中城市的水净化设施、供水管网、雨水和下水排放管网、污水处理、中水回用、节约用水等设施，", .subject, "应当与其他市政设施统一规划、建设和管理"⟩
theorem rule_c8ac1cd755d4_5 (e : Evidence) :
    review check_c8ac1cd755d4_5 e = .supports ↔ e.scope check_c8ac1cd755d4_5.lead = .yes ∧
      e.subject check_c8ac1cd755d4_5.lead = .yes ∧ frameMatches check_c8ac1cd755d4_5 e = .yes ∧ e.excepted = .no ∧
      found check_c8ac1cd755d4_5 e true = true ∧ found check_c8ac1cd755d4_5 e false = false :=
  support_iff check_c8ac1cd755d4_5 e
example : tests check_c8ac1cd755d4_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第十五条（节选）　开发利用地表水应当兼顾地区之间的利益关系，有计划地建设控制性水工程，充分发挥城乡供水、灌溉用水、防洪减淤、水力发电和生态保护等水资源综合效益。
主语或事项与履行记录
-/
def check_c8ac1cd755d4_15 : Rule :=
  ⟨"开发利用地表水", .subject, "应当兼顾地区之间的利益关系，有计划地建设控制性水工程，充分发挥城乡供水、灌溉用水、防洪减淤、水力发电和生态保护等水资源综合效益"⟩
theorem rule_c8ac1cd755d4_15 (e : Evidence) :
    review check_c8ac1cd755d4_15 e = .supports ↔ e.scope check_c8ac1cd755d4_15.lead = .yes ∧
      e.subject check_c8ac1cd755d4_15.lead = .yes ∧ frameMatches check_c8ac1cd755d4_15 e = .yes ∧ e.excepted = .no ∧
      found check_c8ac1cd755d4_15 e true = true ∧ found check_c8ac1cd755d4_15 e false = false :=
  support_iff check_c8ac1cd755d4_15 e
example : tests check_c8ac1cd755d4_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第三条（节选）　县级以上红十字会是中国共产党领导下的群团组织，作为党和政府在人道领域的助手和联系群众的桥梁纽带，应当在工作中培育和践行社会主义核心价值观。
主语或事项与履行记录
-/
def check_16098ed68b90_3 : Rule :=
  ⟨"县级以上红十字会是中国共产党领导下的群团组织，作为党和政府在人道领域的助手和联系群众的桥梁纽带，", .subject, "应当在工作中培育和践行社会主义核心价值观"⟩
theorem rule_16098ed68b90_3 (e : Evidence) :
    review check_16098ed68b90_3 e = .supports ↔ e.scope check_16098ed68b90_3.lead = .yes ∧
      e.subject check_16098ed68b90_3.lead = .yes ∧ frameMatches check_16098ed68b90_3 e = .yes ∧ e.excepted = .no ∧
      found check_16098ed68b90_3 e true = true ∧ found check_16098ed68b90_3 e false = false :=
  support_iff check_16098ed68b90_3 e
example : tests check_16098ed68b90_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第十一条（节选）　老年人应当遵纪守法，依法行使权利、履行义务，遵守社会公德。
主语或事项与履行记录
-/
def check_d8db80da7842_11 : Rule :=
  ⟨"老年人", .subject, "应当遵纪守法，依法行使权利、履行义务，遵守社会公德"⟩
theorem rule_d8db80da7842_11 (e : Evidence) :
    review check_d8db80da7842_11 e = .supports ↔ e.scope check_d8db80da7842_11.lead = .yes ∧
      e.subject check_d8db80da7842_11.lead = .yes ∧ frameMatches check_d8db80da7842_11 e = .yes ∧ e.excepted = .no ∧
      found check_d8db80da7842_11 e true = true ∧ found check_d8db80da7842_11 e false = false :=
  support_iff check_d8db80da7842_11 e
example : tests check_d8db80da7842_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第十三条（节选）　对无经济收入或者低收入单独居住的老年人，赡养人应当按月或者按约定时间给付赡养费。
主语或事项与履行记录
-/
def check_d8db80da7842_13 : Rule :=
  ⟨"对无经济收入或者低收入单独居住的老年人，赡养人", .subject, "应当按月或者按约定时间给付赡养费"⟩
theorem rule_d8db80da7842_13 (e : Evidence) :
    review check_d8db80da7842_13 e = .supports ↔ e.scope check_d8db80da7842_13.lead = .yes ∧
      e.subject check_d8db80da7842_13.lead = .yes ∧ frameMatches check_d8db80da7842_13 e = .yes ∧ e.excepted = .no ∧
      found check_d8db80da7842_13 e true = true ∧ found check_d8db80da7842_13 e false = false :=
  support_iff check_d8db80da7842_13 e
example : tests check_d8db80da7842_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第十九条（节选）　设区的市、县（市、区）人民政府应当增加草原建设的投入，加强饲草饲料基地、草原围栏、飞播草场、饮水和灌溉设施等建设，逐步形成草原畜牧业生产基地。
主语或事项与履行记录
-/
def check_f7d01ea47b07_19 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", .subject, "应当增加草原建设的投入，加强饲草饲料基地、草原围栏、飞播草场、饮水和灌溉设施等建设，逐步形成草原畜牧业生产基地"⟩
theorem rule_f7d01ea47b07_19 (e : Evidence) :
    review check_f7d01ea47b07_19 e = .supports ↔ e.scope check_f7d01ea47b07_19.lead = .yes ∧
      e.subject check_f7d01ea47b07_19.lead = .yes ∧ frameMatches check_f7d01ea47b07_19 e = .yes ∧ e.excepted = .no ∧
      found check_f7d01ea47b07_19 e true = true ∧ found check_f7d01ea47b07_19 e false = false :=
  support_iff check_f7d01ea47b07_19 e
example : tests check_f7d01ea47b07_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第二十八条（节选）　招标工程合同中的工程造价必须与中标价格一致。
主语或事项与履行记录
-/
def check_7e62a9b07b49_28 : Rule :=
  ⟨"招标工程合同中的工程造价", .subject, "必须与中标价格一致"⟩
theorem rule_7e62a9b07b49_28 (e : Evidence) :
    review check_7e62a9b07b49_28 e = .supports ↔ e.scope check_7e62a9b07b49_28.lead = .yes ∧
      e.subject check_7e62a9b07b49_28.lead = .yes ∧ frameMatches check_7e62a9b07b49_28 e = .yes ∧ e.excepted = .no ∧
      found check_7e62a9b07b49_28 e true = true ∧ found check_7e62a9b07b49_28 e false = false :=
  support_iff check_7e62a9b07b49_28 e
example : tests check_7e62a9b07b49_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第五十四条（节选）　省生态环境行政主管部门、财政部门对符合排污费征收使用管理规定的循环经济项目，应当在排污费资金中给予优先安排。
主语或事项与履行记录
-/
def check_3d8e0b707c23_54 : Rule :=
  ⟨"省生态环境行政主管部门、财政部门对符合排污费征收使用管理规定的循环经济项目，", .subject, "应当在排污费资金中给予优先安排"⟩
theorem rule_3d8e0b707c23_54 (e : Evidence) :
    review check_3d8e0b707c23_54 e = .supports ↔ e.scope check_3d8e0b707c23_54.lead = .yes ∧
      e.subject check_3d8e0b707c23_54.lead = .yes ∧ frameMatches check_3d8e0b707c23_54 e = .yes ∧ e.excepted = .no ∧
      found check_3d8e0b707c23_54 e true = true ∧ found check_3d8e0b707c23_54 e false = false :=
  support_iff check_3d8e0b707c23_54 e
example : tests check_3d8e0b707c23_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第三十三条（节选）　广播、电视、报刊、网站等新闻媒体应当积极、无偿开展志愿服务公益性宣传活动，提高社会公众的志愿服务意识，形成全社会支持和鼓励志愿服务活动的氛围。
主语或事项与履行记录
-/
def check_9a8640773da2_33 : Rule :=
  ⟨"广播、电视、报刊、网站等新闻媒体", .subject, "应当积极、无偿开展志愿服务公益性宣传活动，提高社会公众的志愿服务意识，形成全社会支持和鼓励志愿服务活动的氛围"⟩
theorem rule_9a8640773da2_33 (e : Evidence) :
    review check_9a8640773da2_33 e = .supports ↔ e.scope check_9a8640773da2_33.lead = .yes ∧
      e.subject check_9a8640773da2_33.lead = .yes ∧ frameMatches check_9a8640773da2_33 e = .yes ∧ e.excepted = .no ∧
      found check_9a8640773da2_33 e true = true ∧ found check_9a8640773da2_33 e false = false :=
  support_iff check_9a8640773da2_33 e
example : tests check_9a8640773da2_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第五十三条（节选）　设区的市、县（市、区）人民政府应当以区域旅游品牌打造、线路整合、设施完善为重点，结合实际，突出特色，编制并实施乡村旅游发展规划，规范乡村旅游开发建设，推动乡村旅游有序健康发展。
主语或事项与履行记录
-/
def check_115f71d614de_53 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", .subject, "应当以区域旅游品牌打造、线路整合、设施完善为重点，结合实际，突出特色，编制并实施乡村旅游发展规划，规范乡村旅游开发建设，推动乡村旅游有序健康发展"⟩
theorem rule_115f71d614de_53 (e : Evidence) :
    review check_115f71d614de_53 e = .supports ↔ e.scope check_115f71d614de_53.lead = .yes ∧
      e.subject check_115f71d614de_53.lead = .yes ∧ frameMatches check_115f71d614de_53 e = .yes ∧ e.excepted = .no ∧
      found check_115f71d614de_53 e true = true ∧ found check_115f71d614de_53 e false = false :=
  support_iff check_115f71d614de_53 e
example : tests check_115f71d614de_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第二十七条（节选）　各单位和各级各类档案馆应当按年度或者规定的时间，向本级档案行政管理部门和主管部门报送档案统计报表和档案目录。
主语或事项与履行记录
-/
def check_39788490fa08_27 : Rule :=
  ⟨"各单位和各级各类档案馆", .subject, "应当按年度或者规定的时间，向本级档案行政管理部门和主管部门报送档案统计报表和档案目录"⟩
theorem rule_39788490fa08_27 (e : Evidence) :
    review check_39788490fa08_27 e = .supports ↔ e.scope check_39788490fa08_27.lead = .yes ∧
      e.subject check_39788490fa08_27.lead = .yes ∧ frameMatches check_39788490fa08_27 e = .yes ∧ e.excepted = .no ∧
      found check_39788490fa08_27 e true = true ∧ found check_39788490fa08_27 e false = false :=
  support_iff check_39788490fa08_27 e
example : tests check_39788490fa08_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第三十一条（节选）　各级各类档案馆对所保存的重要、珍贵档案，应当用复制品代替原件提供利用。
主语或事项与履行记录
-/
def check_39788490fa08_31 : Rule :=
  ⟨"各级各类档案馆对所保存的重要、珍贵档案，", .subject, "应当用复制品代替原件提供利用"⟩
theorem rule_39788490fa08_31 (e : Evidence) :
    review check_39788490fa08_31 e = .supports ↔ e.scope check_39788490fa08_31.lead = .yes ∧
      e.subject check_39788490fa08_31.lead = .yes ∧ frameMatches check_39788490fa08_31 e = .yes ∧ e.excepted = .no ∧
      found check_39788490fa08_31 e true = true ∧ found check_39788490fa08_31 e false = false :=
  support_iff check_39788490fa08_31 e
example : tests check_39788490fa08_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第三十二条（节选）　单位和个人利用其移交、捐赠的档案，档案馆应当优先和无偿提供利用。
主语或事项与履行记录
-/
def check_39788490fa08_32 : Rule :=
  ⟨"单位和个人利用其移交、捐赠的档案，档案馆", .subject, "应当优先和无偿提供利用"⟩
theorem rule_39788490fa08_32 (e : Evidence) :
    review check_39788490fa08_32 e = .supports ↔ e.scope check_39788490fa08_32.lead = .yes ∧
      e.subject check_39788490fa08_32.lead = .yes ∧ frameMatches check_39788490fa08_32 e = .yes ∧ e.excepted = .no ∧
      found check_39788490fa08_32 e true = true ∧ found check_39788490fa08_32 e false = false :=
  support_iff check_39788490fa08_32 e
example : tests check_39788490fa08_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第五条（节选）　确定和实施民生实事项目，应当聚焦人民群众普遍关注的民生领域的突出问题，坚持尽力而为、量力而行，体现普惠性、均衡性、公益性、可持续性。
主语或事项与履行记录
-/
def check_5eb254539494_5 : Rule :=
  ⟨"确定和实施民生实事项目，", .subject, "应当聚焦人民群众普遍关注的民生领域的突出问题，坚持尽力而为、量力而行，体现普惠性、均衡性、公益性、可持续性"⟩
theorem rule_5eb254539494_5 (e : Evidence) :
    review check_5eb254539494_5 e = .supports ↔ e.scope check_5eb254539494_5.lead = .yes ∧
      e.subject check_5eb254539494_5.lead = .yes ∧ frameMatches check_5eb254539494_5 e = .yes ∧ e.excepted = .no ∧
      found check_5eb254539494_5 e true = true ∧ found check_5eb254539494_5 e false = false :=
  support_iff check_5eb254539494_5 e
example : tests check_5eb254539494_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第三十七条（节选）　实施既有建筑节能改造应当与城市更新、老旧小区改造等工作统筹推进。
主语或事项与履行记录
-/
def check_60dc079f50f2_37 : Rule :=
  ⟨"实施既有建筑节能改造", .subject, "应当与城市更新、老旧小区改造等工作统筹推进"⟩
theorem rule_60dc079f50f2_37 (e : Evidence) :
    review check_60dc079f50f2_37 e = .supports ↔ e.scope check_60dc079f50f2_37.lead = .yes ∧
      e.subject check_60dc079f50f2_37.lead = .yes ∧ frameMatches check_60dc079f50f2_37 e = .yes ∧ e.excepted = .no ∧
      found check_60dc079f50f2_37 e true = true ∧ found check_60dc079f50f2_37 e false = false :=
  support_iff check_60dc079f50f2_37 e
example : tests check_60dc079f50f2_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第十五条（节选）　设区的市和县（市、区）气象主管机构所属的气象台站在提供公众气象信息服务的同时，应当重点做好农业生产气象信息服务。
办理场合与履行记录
-/
def check_b8f78d49542e_15 : Rule :=
  ⟨"设区的市和县（市、区）气象主管机构所属的气象台站在提供公众气象信息服务的同时，", .event, "应当重点做好农业生产气象信息服务"⟩
theorem rule_b8f78d49542e_15 (e : Evidence) :
    review check_b8f78d49542e_15 e = .supports ↔ e.scope check_b8f78d49542e_15.lead = .yes ∧
      e.subject check_b8f78d49542e_15.lead = .yes ∧ frameMatches check_b8f78d49542e_15 e = .yes ∧ e.excepted = .no ∧
      found check_b8f78d49542e_15 e true = true ∧ found check_b8f78d49542e_15 e false = false :=
  support_iff check_b8f78d49542e_15 e
example : tests check_b8f78d49542e_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第二十二条（节选）　征占地面积五公顷以上或者挖填土石方总量五万立方米以上的生产建设项目，应当编制水土保持方案报告书。
主语或事项与履行记录
-/
def check_882d21ad74e2_22 : Rule :=
  ⟨"征占地面积五公顷以上或者挖填土石方总量五万立方米以上的生产建设项目，", .subject, "应当编制水土保持方案报告书"⟩
theorem rule_882d21ad74e2_22 (e : Evidence) :
    review check_882d21ad74e2_22 e = .supports ↔ e.scope check_882d21ad74e2_22.lead = .yes ∧
      e.subject check_882d21ad74e2_22.lead = .yes ∧ frameMatches check_882d21ad74e2_22 e = .yes ∧ e.excepted = .no ∧
      found check_882d21ad74e2_22 e true = true ∧ found check_882d21ad74e2_22 e false = false :=
  support_iff check_882d21ad74e2_22 e
example : tests check_882d21ad74e2_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第二十五条（节选）　渭河流域设区的市、县（市、区）人民政府开展生态保护与修复，应当坚持山水林田湖草沙综合治理，实行自然恢复为主、自然恢复与人工修复相结合的系统治理，采取水域岸线保护修复、入河口河道综合治理、滩区综合提升治理、水系连通、水源涵养、水土流失防治等措施，实施重大生态环境修复治理工程，统筹推进渭河流域生态保护治理与修复工作。
主语或事项与履行记录
-/
def check_872bf1468634_25 : Rule :=
  ⟨"渭河流域设区的市、县（市、区）人民政府开展生态保护与修复，", .subject, "应当坚持山水林田湖草沙综合治理，实行自然恢复为主、自然恢复与人工修复相结合的系统治理，采取水域岸线保护修复、入河口河道综合治理、滩区综合提升治理、水系连通、水源涵养、水土流失防治等措施，实施重大生态环境修复治理工程，统筹推进渭河流域生态保护治理与修复工作"⟩
theorem rule_872bf1468634_25 (e : Evidence) :
    review check_872bf1468634_25 e = .supports ↔ e.scope check_872bf1468634_25.lead = .yes ∧
      e.subject check_872bf1468634_25.lead = .yes ∧ frameMatches check_872bf1468634_25 e = .yes ∧ e.excepted = .no ∧
      found check_872bf1468634_25 e true = true ∧ found check_872bf1468634_25 e false = false :=
  support_iff check_872bf1468634_25 e
set_option maxRecDepth 4096 in
example : tests check_872bf1468634_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第三十二条（节选）　渭河流域水资源节约集约利用应当坚持节水优先、统筹兼顾、集约使用、精打细算，按照以水定城、以水定地、以水定人、以水定产的要求，实行水资源开发利用总量控制、用水效率控制、水功能区限制纳污制度，统筹配置水资源，优先满足城乡居民生活用水，保障基本生态用水，统筹安排农业、工业和服务业用水。
主语或事项与履行记录
-/
def check_872bf1468634_32 : Rule :=
  ⟨"渭河流域水资源节约集约利用", .subject, "应当坚持节水优先、统筹兼顾、集约使用、精打细算，按照以水定城、以水定地、以水定人、以水定产的要求，实行水资源开发利用总量控制、用水效率控制、水功能区限制纳污制度，统筹配置水资源，优先满足城乡居民生活用水，保障基本生态用水，统筹安排农业、工业和服务业用水"⟩
theorem rule_872bf1468634_32 (e : Evidence) :
    review check_872bf1468634_32 e = .supports ↔ e.scope check_872bf1468634_32.lead = .yes ∧
      e.subject check_872bf1468634_32.lead = .yes ∧ frameMatches check_872bf1468634_32 e = .yes ∧ e.excepted = .no ∧
      found check_872bf1468634_32 e true = true ∧ found check_872bf1468634_32 e false = false :=
  support_iff check_872bf1468634_32 e
set_option maxRecDepth 4096 in
example : tests check_872bf1468634_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第七十条（节选）　渭河生态区保护应当以自然修复为主，辅以必要的人工措施，分区分类开展生态系统维持、改善和修复，建设生态廊道，维护重要栖息地，改善和提升渭河自然生态调节功能。
主语或事项与履行记录
-/
def check_872bf1468634_70 : Rule :=
  ⟨"渭河生态区保护", .subject, "应当以自然修复为主，辅以必要的人工措施，分区分类开展生态系统维持、改善和修复，建设生态廊道，维护重要栖息地，改善和提升渭河自然生态调节功能"⟩
theorem rule_872bf1468634_70 (e : Evidence) :
    review check_872bf1468634_70 e = .supports ↔ e.scope check_872bf1468634_70.lead = .yes ∧
      e.subject check_872bf1468634_70.lead = .yes ∧ frameMatches check_872bf1468634_70 e = .yes ∧ e.excepted = .no ∧
      found check_872bf1468634_70 e true = true ∧ found check_872bf1468634_70 e false = false :=
  support_iff check_872bf1468634_70 e
example : tests check_872bf1468634_70 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第八十条（节选）　渭河滩区治理与岸线利用应当因地制宜、以自然修复为主，符合渭河生态区保护利用规划要求和基本建设程序，保障河势稳定、行洪畅通，维护河流生态系统健康。
主语或事项与履行记录
-/
def check_872bf1468634_80 : Rule :=
  ⟨"渭河滩区治理与岸线利用", .subject, "应当因地制宜、以自然修复为主，符合渭河生态区保护利用规划要求和基本建设程序，保障河势稳定、行洪畅通，维护河流生态系统健康"⟩
theorem rule_872bf1468634_80 (e : Evidence) :
    review check_872bf1468634_80 e = .supports ↔ e.scope check_872bf1468634_80.lead = .yes ∧
      e.subject check_872bf1468634_80.lead = .yes ∧ frameMatches check_872bf1468634_80 e = .yes ∧ e.excepted = .no ∧
      found check_872bf1468634_80 e true = true ∧ found check_872bf1468634_80 e false = false :=
  support_iff check_872bf1468634_80 e
example : tests check_872bf1468634_80 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第十二条（节选）　在管道燃气供气规划区域内，新建、改建、扩建市政工程，配套建设的管道燃气设施，应当与主体工程同时设计、同时施工、同时竣工验收。
主语或事项与履行记录
-/
def check_5a07a741cbbe_12 : Rule :=
  ⟨"在管道燃气供气规划区域内，新建、改建、扩建市政工程，配套建设的管道燃气设施，", .subject, "应当与主体工程同时设计、同时施工、同时竣工验收"⟩
theorem rule_5a07a741cbbe_12 (e : Evidence) :
    review check_5a07a741cbbe_12 e = .supports ↔ e.scope check_5a07a741cbbe_12.lead = .yes ∧
      e.subject check_5a07a741cbbe_12.lead = .yes ∧ frameMatches check_5a07a741cbbe_12 e = .yes ∧ e.excepted = .no ∧
      found check_5a07a741cbbe_12 e true = true ∧ found check_5a07a741cbbe_12 e false = false :=
  support_iff check_5a07a741cbbe_12 e
example : tests check_5a07a741cbbe_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第三十三条（节选）　县（市、区）住房和城乡建设主管部门应当予以指导和协助。
主语或事项与履行记录
-/
def check_8fbd45f5ed53_33 : Rule :=
  ⟨"县（市、区）住房和城乡建设主管部门", .subject, "应当予以指导和协助"⟩
theorem rule_8fbd45f5ed53_33 (e : Evidence) :
    review check_8fbd45f5ed53_33 e = .supports ↔ e.scope check_8fbd45f5ed53_33.lead = .yes ∧
      e.subject check_8fbd45f5ed53_33.lead = .yes ∧ frameMatches check_8fbd45f5ed53_33 e = .yes ∧ e.excepted = .no ∧
      found check_8fbd45f5ed53_33 e true = true ∧ found check_8fbd45f5ed53_33 e false = false :=
  support_iff check_8fbd45f5ed53_33 e
example : tests check_8fbd45f5ed53_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第二十五条（节选）　物业服务合同（含前期物业服务合同）应当在物业管理服务事项中约定生活垃圾分类投放的内容。
主语或事项与履行记录
-/
def check_8c4495325ef9_25 : Rule :=
  ⟨"物业服务合同（含前期物业服务合同）", .subject, "应当在物业管理服务事项中约定生活垃圾分类投放的内容"⟩
theorem rule_8c4495325ef9_25 (e : Evidence) :
    review check_8c4495325ef9_25 e = .supports ↔ e.scope check_8c4495325ef9_25.lead = .yes ∧
      e.subject check_8c4495325ef9_25.lead = .yes ∧ frameMatches check_8c4495325ef9_25 e = .yes ∧ e.excepted = .no ∧
      found check_8c4495325ef9_25 e true = true ∧ found check_8c4495325ef9_25 e false = false :=
  support_iff check_8c4495325ef9_25 e
example : tests check_8c4495325ef9_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第二十一条（节选）　用户应当和供电企业依法签订供用电合同，明确双方的权利和义务。
主语或事项与履行记录
-/
def check_4fd6db380f87_21 : Rule :=
  ⟨"用户", .subject, "应当和供电企业依法签订供用电合同，明确双方的权利和义务"⟩
theorem rule_4fd6db380f87_21 (e : Evidence) :
    review check_4fd6db380f87_21 e = .supports ↔ e.scope check_4fd6db380f87_21.lead = .yes ∧
      e.subject check_4fd6db380f87_21.lead = .yes ∧ frameMatches check_4fd6db380f87_21 e = .yes ∧ e.excepted = .no ∧
      found check_4fd6db380f87_21 e true = true ∧ found check_4fd6db380f87_21 e false = false :=
  support_iff check_4fd6db380f87_21 e
example : tests check_4fd6db380f87_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第三十九条（节选）　依法继承个人取得的探矿权、采矿权，应当持继承证明和被继承人的勘查许可证、采矿许可证，到原发证机关办理变更登记手续。
主语或事项与履行记录
-/
def check_eca64a133a9b_39 : Rule :=
  ⟨"依法继承个人取得的探矿权、采矿权，", .subject, "应当持继承证明和被继承人的勘查许可证、采矿许可证，到原发证机关办理变更登记手续"⟩
theorem rule_eca64a133a9b_39 (e : Evidence) :
    review check_eca64a133a9b_39 e = .supports ↔ e.scope check_eca64a133a9b_39.lead = .yes ∧
      e.subject check_eca64a133a9b_39.lead = .yes ∧ frameMatches check_eca64a133a9b_39 e = .yes ∧ e.excepted = .no ∧
      found check_eca64a133a9b_39 e true = true ∧ found check_eca64a133a9b_39 e false = false :=
  support_iff check_eca64a133a9b_39 e
example : tests check_eca64a133a9b_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第十三条（节选）　旅游、文物行政管理部门应当利用本地旅游、文物资源开展科普宣传，用科学思想指导、规范旅游景点的宣传行为。
主语或事项与履行记录
-/
def check_e3264b2340ff_13 : Rule :=
  ⟨"旅游、文物行政管理部门", .subject, "应当利用本地旅游、文物资源开展科普宣传，用科学思想指导、规范旅游景点的宣传行为"⟩
theorem rule_e3264b2340ff_13 (e : Evidence) :
    review check_e3264b2340ff_13 e = .supports ↔ e.scope check_e3264b2340ff_13.lead = .yes ∧
      e.subject check_e3264b2340ff_13.lead = .yes ∧ frameMatches check_e3264b2340ff_13 e = .yes ∧ e.excepted = .no ∧
      found check_e3264b2340ff_13 e true = true ∧ found check_e3264b2340ff_13 e false = false :=
  support_iff check_e3264b2340ff_13 e
example : tests check_e3264b2340ff_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第四十四条（节选）　杨凌农业高新技术产业示范区应当以农业科技创新、示范推广为重点，建设农业科技创新推广核心区和新时代乡村振兴、特色现代农业发展引领示范区，深化区域农业科技合作，布局建设示范推广基地。
主语或事项与履行记录
-/
def check_44af9bd304ee_44 : Rule :=
  ⟨"杨凌农业高新技术产业示范区", .subject, "应当以农业科技创新、示范推广为重点，建设农业科技创新推广核心区和新时代乡村振兴、特色现代农业发展引领示范区，深化区域农业科技合作，布局建设示范推广基地"⟩
theorem rule_44af9bd304ee_44 (e : Evidence) :
    review check_44af9bd304ee_44 e = .supports ↔ e.scope check_44af9bd304ee_44.lead = .yes ∧
      e.subject check_44af9bd304ee_44.lead = .yes ∧ frameMatches check_44af9bd304ee_44 e = .yes ∧ e.excepted = .no ∧
      found check_44af9bd304ee_44 e true = true ∧ found check_44af9bd304ee_44 e false = false :=
  support_iff check_44af9bd304ee_44 e
example : tests check_44af9bd304ee_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第十八条（节选）　秦腔院团应当发挥自身优势，加强秦腔艺术人才培养，重视青年人才培养使用，发挥老艺术家传帮带作用，不断提升秦腔院团创作、表演水平。
主语或事项与履行记录
-/
def check_e4bf013a2fbe_18 : Rule :=
  ⟨"秦腔院团", .subject, "应当发挥自身优势，加强秦腔艺术人才培养，重视青年人才培养使用，发挥老艺术家传帮带作用，不断提升秦腔院团创作、表演水平"⟩
theorem rule_e4bf013a2fbe_18 (e : Evidence) :
    review check_e4bf013a2fbe_18 e = .supports ↔ e.scope check_e4bf013a2fbe_18.lead = .yes ∧
      e.subject check_e4bf013a2fbe_18.lead = .yes ∧ frameMatches check_e4bf013a2fbe_18 e = .yes ∧ e.excepted = .no ∧
      found check_e4bf013a2fbe_18 e true = true ∧ found check_e4bf013a2fbe_18 e false = false :=
  support_iff check_e4bf013a2fbe_18 e
example : tests check_e4bf013a2fbe_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第十一条（节选）　依照本条例改制为股份合作企业的国有企业、集体企业，必须经资产所有者或者其代表同意，职工大会或者职工代表大会通过，并按照有关规定对企业现有资产进行清产核资、资产评估、产权界定。
主语或事项与履行记录
-/
def check_10fc39ce3a38_11 : Rule :=
  ⟨"依照本条例改制为股份合作企业的国有企业、集体企业，", .subject, "必须经资产所有者或者其代表同意，职工大会或者职工代表大会通过，并按照有关规定对企业现有资产进行清产核资、资产评估、产权界定"⟩
theorem rule_10fc39ce3a38_11 (e : Evidence) :
    review check_10fc39ce3a38_11 e = .supports ↔ e.scope check_10fc39ce3a38_11.lead = .yes ∧
      e.subject check_10fc39ce3a38_11.lead = .yes ∧ frameMatches check_10fc39ce3a38_11 e = .yes ∧ e.excepted = .no ∧
      found check_10fc39ce3a38_11 e true = true ∧ found check_10fc39ce3a38_11 e false = false :=
  support_iff check_10fc39ce3a38_11 e
example : tests check_10fc39ce3a38_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第三十五条（节选）　股份合作企业的合并、分立，应当由股东会或者股东代表会做出决议，并将决议事项通知债权人。
主语或事项与履行记录
-/
def check_10fc39ce3a38_35 : Rule :=
  ⟨"股份合作企业的合并、分立，", .subject, "应当由股东会或者股东代表会做出决议，并将决议事项通知债权人"⟩
theorem rule_10fc39ce3a38_35 (e : Evidence) :
    review check_10fc39ce3a38_35 e = .supports ↔ e.scope check_10fc39ce3a38_35.lead = .yes ∧
      e.subject check_10fc39ce3a38_35.lead = .yes ∧ frameMatches check_10fc39ce3a38_35 e = .yes ∧ e.excepted = .no ∧
      found check_10fc39ce3a38_35 e true = true ∧ found check_10fc39ce3a38_35 e false = false :=
  support_iff check_10fc39ce3a38_35 e
example : tests check_10fc39ce3a38_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第十五条（节选）　安装或者出租的计量器具，应当依法检定。
主语或事项与履行记录
-/
def check_8f2b8b2069c3_15 : Rule :=
  ⟨"安装或者出租的计量器具，", .subject, "应当依法检定"⟩
theorem rule_8f2b8b2069c3_15 (e : Evidence) :
    review check_8f2b8b2069c3_15 e = .supports ↔ e.scope check_8f2b8b2069c3_15.lead = .yes ∧
      e.subject check_8f2b8b2069c3_15.lead = .yes ∧ frameMatches check_8f2b8b2069c3_15 e = .yes ∧ e.excepted = .no ∧
      found check_8f2b8b2069c3_15 e true = true ∧ found check_8f2b8b2069c3_15 e false = false :=
  support_iff check_8f2b8b2069c3_15 e
example : tests check_8f2b8b2069c3_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第十七条（节选）　县级以上人民代表大会对预算草案及其报告、预算执行情况报告，应当按照《中华人民共和国预算法》第四十八条规定的内容进行审查，加强对支出预算和政策的全口径审查和全过程监督，着重对支出预算的总量与结构、重点支出与重大投资项目、部门预算、财政转移支付、民生领域投入、政府债务等开展审查监督。
主语或事项与履行记录
-/
def check_6fa6cdae210a_17 : Rule :=
  ⟨"县级以上人民代表大会对预算草案及其报告、预算执行情况报告，", .subject, "应当按照《中华人民共和国预算法》第四十八条规定的内容进行审查，加强对支出预算和政策的全口径审查和全过程监督，着重对支出预算的总量与结构、重点支出与重大投资项目、部门预算、财政转移支付、民生领域投入、政府债务等开展审查监督"⟩
theorem rule_6fa6cdae210a_17 (e : Evidence) :
    review check_6fa6cdae210a_17 e = .supports ↔ e.scope check_6fa6cdae210a_17.lead = .yes ∧
      e.subject check_6fa6cdae210a_17.lead = .yes ∧ frameMatches check_6fa6cdae210a_17 e = .yes ∧ e.excepted = .no ∧
      found check_6fa6cdae210a_17 e true = true ∧ found check_6fa6cdae210a_17 e false = false :=
  support_iff check_6fa6cdae210a_17 e
set_option maxRecDepth 4096 in
example : tests check_6fa6cdae210a_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第六十条（节选）　乡（镇）人民代表大会的预算审查监督工作，应当结合本行政区域实际情况，参照本条例执行。
主语或事项与履行记录
-/
def check_6fa6cdae210a_60 : Rule :=
  ⟨"乡（镇）人民代表大会的预算审查监督工作，", .subject, "应当结合本行政区域实际情况，参照本条例执行"⟩
theorem rule_6fa6cdae210a_60 (e : Evidence) :
    review check_6fa6cdae210a_60 e = .supports ↔ e.scope check_6fa6cdae210a_60.lead = .yes ∧
      e.subject check_6fa6cdae210a_60.lead = .yes ∧ frameMatches check_6fa6cdae210a_60 e = .yes ∧ e.excepted = .no ∧
      found check_6fa6cdae210a_60 e true = true ∧ found check_6fa6cdae210a_60 e false = false :=
  support_iff check_6fa6cdae210a_60 e
example : tests check_6fa6cdae210a_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第十二条（节选）　风景名胜区规划的编制，应当采取招标等公平竞争的方式，选择具有相应资质等级的单位承担。
主语或事项与履行记录
-/
def check_d47ff023e80b_12 : Rule :=
  ⟨"风景名胜区规划的编制，", .subject, "应当采取招标等公平竞争的方式，选择具有相应资质等级的单位承担"⟩
theorem rule_d47ff023e80b_12 (e : Evidence) :
    review check_d47ff023e80b_12 e = .supports ↔ e.scope check_d47ff023e80b_12.lead = .yes ∧
      e.subject check_d47ff023e80b_12.lead = .yes ∧ frameMatches check_d47ff023e80b_12 e = .yes ∧ e.excepted = .no ∧
      found check_d47ff023e80b_12 e true = true ∧ found check_d47ff023e80b_12 e false = false :=
  support_iff check_d47ff023e80b_12 e
example : tests check_d47ff023e80b_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第十六条（节选）　在国家级风景名胜区内修建缆车、索道等重大建设工程，项目的选址方案应当报省林业主管部门核准。
主语或事项与履行记录
-/
def check_d47ff023e80b_16 : Rule :=
  ⟨"在国家级风景名胜区内修建缆车、索道等重大建设工程，项目的选址方案", .subject, "应当报省林业主管部门核准"⟩
theorem rule_d47ff023e80b_16 (e : Evidence) :
    review check_d47ff023e80b_16 e = .supports ↔ e.scope check_d47ff023e80b_16.lead = .yes ∧
      e.subject check_d47ff023e80b_16.lead = .yes ∧ frameMatches check_d47ff023e80b_16 e = .yes ∧ e.excepted = .no ∧
      found check_d47ff023e80b_16 e true = true ∧ found check_d47ff023e80b_16 e false = false :=
  support_iff check_d47ff023e80b_16 e
example : tests check_d47ff023e80b_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第十八条（节选）　对黄帝陵保护区域内已有的影响黄帝陵历史风貌和周边自然环境的建筑物、构筑物等设施，应当依法处理。
主语或事项与履行记录
-/
def check_8a1329c7f4f4_18 : Rule :=
  ⟨"对黄帝陵保护区域内已有的影响黄帝陵历史风貌和周边自然环境的建筑物、构筑物等设施，", .subject, "应当依法处理"⟩
theorem rule_8a1329c7f4f4_18 (e : Evidence) :
    review check_8a1329c7f4f4_18 e = .supports ↔ e.scope check_8a1329c7f4f4_18.lead = .yes ∧
      e.subject check_8a1329c7f4f4_18.lead = .yes ∧ frameMatches check_8a1329c7f4f4_18 e = .yes ∧ e.excepted = .no ∧
      found check_8a1329c7f4f4_18 e true = true ∧ found check_8a1329c7f4f4_18 e false = false :=
  support_iff check_8a1329c7f4f4_18 e
example : tests check_8a1329c7f4f4_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
