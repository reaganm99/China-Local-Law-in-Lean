import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第六十七条（节选）　代表大会通过的法规和决议、决定，发布的公告，以及关于法规草案的说明、审议结果的报告等，应当及时在省主要新闻媒体、常务委员会公报和山西人大网刊载。
明确要求的主语或事项与履行记录
-/
def check_0e2a86c0d302_67 : Rule :=
  ⟨"代表大会通过的法规和决议、决定，发布的公告，以及关于法规草案的说明、审议结果的报告等，", .subject, "应当及时在省主要新闻媒体、常务委员会公报和山西人大网刊载"⟩
theorem rule_0e2a86c0d302_67 (e : Evidence) :
    review check_0e2a86c0d302_67 e = .supports ↔ e.scope check_0e2a86c0d302_67.lead = .yes ∧
      e.subject check_0e2a86c0d302_67.lead = .yes ∧ frameMatches check_0e2a86c0d302_67 e = .yes ∧ e.excepted = .no ∧
      found check_0e2a86c0d302_67 e true = true ∧ found check_0e2a86c0d302_67 e false = false :=
  support_iff check_0e2a86c0d302_67 e
example : tests check_0e2a86c0d302_67 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第五十条（节选）　公共体育场馆、经营性体育场地设施的经营者或者管理者应当加强急救安全保障，配备自动体外除颤仪等必要的急救器械、药品和具备急救技能的工作人员。
明确要求的主语或事项与履行记录
-/
def check_87760d182a8a_50 : Rule :=
  ⟨"公共体育场馆、经营性体育场地设施的经营者或者管理者", .subject, "应当加强急救安全保障，配备自动体外除颤仪等必要的急救器械、药品和具备急救技能的工作人员"⟩
theorem rule_87760d182a8a_50 (e : Evidence) :
    review check_87760d182a8a_50 e = .supports ↔ e.scope check_87760d182a8a_50.lead = .yes ∧
      e.subject check_87760d182a8a_50.lead = .yes ∧ frameMatches check_87760d182a8a_50 e = .yes ∧ e.excepted = .no ∧
      found check_87760d182a8a_50 e true = true ∧ found check_87760d182a8a_50 e false = false :=
  support_iff check_87760d182a8a_50 e
example : tests check_87760d182a8a_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第十五条（节选）　主要农作物品种审定应当进行品种试验。
明确要求的主语或事项与履行记录
-/
def check_9b896986ddf7_15 : Rule :=
  ⟨"主要农作物品种审定", .subject, "应当进行品种试验"⟩
theorem rule_9b896986ddf7_15 (e : Evidence) :
    review check_9b896986ddf7_15 e = .supports ↔ e.scope check_9b896986ddf7_15.lead = .yes ∧
      e.subject check_9b896986ddf7_15.lead = .yes ∧ frameMatches check_9b896986ddf7_15 e = .yes ∧ e.excepted = .no ∧
      found check_9b896986ddf7_15 e true = true ∧ found check_9b896986ddf7_15 e false = false :=
  support_iff check_9b896986ddf7_15 e
example : tests check_9b896986ddf7_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第二十四条（节选）　从省外引进乳用、种用动物到达输入地后，应当在隔离场或者饲养场内的隔离舍进行隔离观察，隔离期为三十天。
明确要求的办理场合与履行记录
-/
def check_3a8f10ad27ae_24 : Rule :=
  ⟨"从省外引进乳用、种用动物到达输入地后，", .event, "应当在隔离场或者饲养场内的隔离舍进行隔离观察，隔离期为三十天"⟩
theorem rule_3a8f10ad27ae_24 (e : Evidence) :
    review check_3a8f10ad27ae_24 e = .supports ↔ e.scope check_3a8f10ad27ae_24.lead = .yes ∧
      e.subject check_3a8f10ad27ae_24.lead = .yes ∧ frameMatches check_3a8f10ad27ae_24 e = .yes ∧ e.excepted = .no ∧
      found check_3a8f10ad27ae_24 e true = true ∧ found check_3a8f10ad27ae_24 e false = false :=
  support_iff check_3a8f10ad27ae_24 e
example : tests check_3a8f10ad27ae_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第十四条（节选）　从事焦化、煤焦油加工、粗苯加工等涉及多环芳烃、酚类化合物、总石油烃、硝基苯等有毒有害有机污染物排放的单位，应当严格落实防渗漏措施，提升污染防治水平。
明确要求的主语或事项与履行记录
-/
def check_a3f3f8843a0e_14 : Rule :=
  ⟨"从事焦化、煤焦油加工、粗苯加工等涉及多环芳烃、酚类化合物、总石油烃、硝基苯等有毒有害有机污染物排放的单位，", .subject, "应当严格落实防渗漏措施，提升污染防治水平"⟩
theorem rule_a3f3f8843a0e_14 (e : Evidence) :
    review check_a3f3f8843a0e_14 e = .supports ↔ e.scope check_a3f3f8843a0e_14.lead = .yes ∧
      e.subject check_a3f3f8843a0e_14.lead = .yes ∧ frameMatches check_a3f3f8843a0e_14 e = .yes ∧ e.excepted = .no ∧
      found check_a3f3f8843a0e_14 e true = true ∧ found check_a3f3f8843a0e_14 e false = false :=
  support_iff check_a3f3f8843a0e_14 e
example : tests check_a3f3f8843a0e_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第十八条（节选）　从事油品以及其他化学品贮存、运输经营活动的单位和个人，其贮存和运输设施应当符合防腐蚀、防渗漏、防挥发等要求，并定期进行维护和检测。
明确要求的主语或事项与履行记录
-/
def check_a3f3f8843a0e_18 : Rule :=
  ⟨"从事油品以及其他化学品贮存、运输经营活动的单位和个人，其贮存和运输设施", .subject, "应当符合防腐蚀、防渗漏、防挥发等要求，并定期进行维护和检测"⟩
theorem rule_a3f3f8843a0e_18 (e : Evidence) :
    review check_a3f3f8843a0e_18 e = .supports ↔ e.scope check_a3f3f8843a0e_18.lead = .yes ∧
      e.subject check_a3f3f8843a0e_18.lead = .yes ∧ frameMatches check_a3f3f8843a0e_18 e = .yes ∧ e.excepted = .no ∧
      found check_a3f3f8843a0e_18 e true = true ∧ found check_a3f3f8843a0e_18 e false = false :=
  support_iff check_a3f3f8843a0e_18 e
example : tests check_a3f3f8843a0e_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第十五条（节选）　消防救援机构应当依法对学校遵守消防法律、法规的情况进行监督检查，指导学校加强日常消防安全管理，协助做好校园消防宣传教育和应急疏散演练，开展火灾扑救、应急救援、火灾事故调查等工作。
明确要求的主语或事项与履行记录
-/
def check_e27fb7a7b4a1_15 : Rule :=
  ⟨"消防救援机构", .subject, "应当依法对学校遵守消防法律、法规的情况进行监督检查，指导学校加强日常消防安全管理，协助做好校园消防宣传教育和应急疏散演练，开展火灾扑救、应急救援、火灾事故调查等工作"⟩
theorem rule_e27fb7a7b4a1_15 (e : Evidence) :
    review check_e27fb7a7b4a1_15 e = .supports ↔ e.scope check_e27fb7a7b4a1_15.lead = .yes ∧
      e.subject check_e27fb7a7b4a1_15.lead = .yes ∧ frameMatches check_e27fb7a7b4a1_15 e = .yes ∧ e.excepted = .no ∧
      found check_e27fb7a7b4a1_15 e true = true ∧ found check_e27fb7a7b4a1_15 e false = false :=
  support_iff check_e27fb7a7b4a1_15 e
example : tests check_e27fb7a7b4a1_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第五十四条（节选）　在交接班时，从业人员应当做好生产设备、设施以及安全设施运行情况的确认工作，做好交接班记录。
明确要求的办理场合与履行记录
-/
def check_d5ea0dcba52e_54 : Rule :=
  ⟨"在交接班时，从业人员", .event, "应当做好生产设备、设施以及安全设施运行情况的确认工作，做好交接班记录"⟩
theorem rule_d5ea0dcba52e_54 (e : Evidence) :
    review check_d5ea0dcba52e_54 e = .supports ↔ e.scope check_d5ea0dcba52e_54.lead = .yes ∧
      e.subject check_d5ea0dcba52e_54.lead = .yes ∧ frameMatches check_d5ea0dcba52e_54 e = .yes ∧ e.excepted = .no ∧
      found check_d5ea0dcba52e_54 e true = true ∧ found check_d5ea0dcba52e_54 e false = false :=
  support_iff check_d5ea0dcba52e_54 e
example : tests check_d5ea0dcba52e_54 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第十一条（节选）　经营者经营高空、高速、水上、探险等高风险旅游、体育或者娱乐项目，应当具有保障消费者人身安全的技术条件，配备必要的安全设备、救护设施、安全保障人员，制定应急救护方案，依法为消费者购买保险。
明确要求的主语或事项与履行记录
-/
def check_1e40c6ff9d63_11 : Rule :=
  ⟨"经营者经营高空、高速、水上、探险等高风险旅游、体育或者娱乐项目，", .subject, "应当具有保障消费者人身安全的技术条件，配备必要的安全设备、救护设施、安全保障人员，制定应急救护方案，依法为消费者购买保险"⟩
theorem rule_1e40c6ff9d63_11 (e : Evidence) :
    review check_1e40c6ff9d63_11 e = .supports ↔ e.scope check_1e40c6ff9d63_11.lead = .yes ∧
      e.subject check_1e40c6ff9d63_11.lead = .yes ∧ frameMatches check_1e40c6ff9d63_11 e = .yes ∧ e.excepted = .no ∧
      found check_1e40c6ff9d63_11 e true = true ∧ found check_1e40c6ff9d63_11 e false = false :=
  support_iff check_1e40c6ff9d63_11 e
example : tests check_1e40c6ff9d63_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第十八条（节选）　县级以上红十字会应当会同教育、卫生健康等部门和共青团组织，指导学校建立红十字会基层组织，发展红十字青少年会员和志愿者，开展红十字运动基本知识、生命健康教育、应急救护技能培训等与青少年特点相符合的教育和实践活动。
明确要求的主语或事项与履行记录
-/
def check_ff18f64d3188_18 : Rule :=
  ⟨"县级以上红十字会", .subject, "应当会同教育、卫生健康等部门和共青团组织，指导学校建立红十字会基层组织，发展红十字青少年会员和志愿者，开展红十字运动基本知识、生命健康教育、应急救护技能培训等与青少年特点相符合的教育和实践活动"⟩
theorem rule_ff18f64d3188_18 (e : Evidence) :
    review check_ff18f64d3188_18 e = .supports ↔ e.scope check_ff18f64d3188_18.lead = .yes ∧
      e.subject check_ff18f64d3188_18.lead = .yes ∧ frameMatches check_ff18f64d3188_18 e = .yes ∧ e.excepted = .no ∧
      found check_ff18f64d3188_18 e true = true ∧ found check_ff18f64d3188_18 e false = false :=
  support_iff check_ff18f64d3188_18 e
example : tests check_ff18f64d3188_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第五条（节选）　食品小作坊、小经营店和小摊点应当依法从事生产经营活动，保证食品卫生、无毒、无害，诚信自律，对社会和公众负责，接受社会监督，承担社会责任。
明确要求的主语或事项与履行记录
-/
def check_e87f9fb5337d_5 : Rule :=
  ⟨"食品小作坊、小经营店和小摊点", .subject, "应当依法从事生产经营活动，保证食品卫生、无毒、无害，诚信自律，对社会和公众负责，接受社会监督，承担社会责任"⟩
theorem rule_e87f9fb5337d_5 (e : Evidence) :
    review check_e87f9fb5337d_5 e = .supports ↔ e.scope check_e87f9fb5337d_5.lead = .yes ∧
      e.subject check_e87f9fb5337d_5.lead = .yes ∧ frameMatches check_e87f9fb5337d_5 e = .yes ∧ e.excepted = .no ∧
      found check_e87f9fb5337d_5 e true = true ∧ found check_e87f9fb5337d_5 e false = false :=
  support_iff check_e87f9fb5337d_5 e
example : tests check_e87f9fb5337d_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
