import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第十五条（节选）　发生突发公共卫生事件时，省人民政府中医药主管部门应当组织中医药专家研究制定防治方案，选派中医药专业技术人员参与紧急医学救援，实行中西医联合救治。
明确要求的办理场合与履行记录
-/
def check_2856aecad94c_15 : Rule :=
  ⟨"发生突发公共卫生事件时，省人民政府中医药主管部门", .event, "应当组织中医药专家研究制定防治方案，选派中医药专业技术人员参与紧急医学救援，实行中西医联合救治"⟩
theorem rule_2856aecad94c_15 (e : Evidence) :
    review check_2856aecad94c_15 e = .supports ↔ e.scope check_2856aecad94c_15.lead = .yes ∧
      e.subject check_2856aecad94c_15.lead = .yes ∧ frameMatches check_2856aecad94c_15 e = .yes ∧ e.excepted = .no ∧
      found check_2856aecad94c_15 e true = true ∧ found check_2856aecad94c_15 e false = false :=
  support_iff check_2856aecad94c_15 e
example : tests check_2856aecad94c_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第二十二条（节选）　各级各类医疗保健机构预防接种人员，对发生的预防接种异常反应和接种事故，应当及时采取措施进行抢救治疗，并按规定报告上级卫生健康行政部门和预防保健机构。
明确要求的主语或事项与履行记录
-/
def check_b889432c816e_22 : Rule :=
  ⟨"各级各类医疗保健机构预防接种人员，对发生的预防接种异常反应和接种事故，", .subject, "应当及时采取措施进行抢救治疗，并按规定报告上级卫生健康行政部门和预防保健机构"⟩
theorem rule_b889432c816e_22 (e : Evidence) :
    review check_b889432c816e_22 e = .supports ↔ e.scope check_b889432c816e_22.lead = .yes ∧
      e.subject check_b889432c816e_22.lead = .yes ∧ frameMatches check_b889432c816e_22 e = .yes ∧ e.excepted = .no ∧
      found check_b889432c816e_22 e true = true ∧ found check_b889432c816e_22 e false = false :=
  support_iff check_b889432c816e_22 e
example : tests check_b889432c816e_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第十八条（节选）　县级以上人民政府出版行政主管部门，应当做好出版物展销活动中突发事件的预警和应急处置工作，在展销活动期间加强巡查和抽样检查，及时处置出版物展销活动中可能发生的突发事件。
明确要求的主语或事项与履行记录
-/
def check_4a241f85d914_18 : Rule :=
  ⟨"县级以上人民政府出版行政主管部门，", .subject, "应当做好出版物展销活动中突发事件的预警和应急处置工作，在展销活动期间加强巡查和抽样检查，及时处置出版物展销活动中可能发生的突发事件"⟩
theorem rule_4a241f85d914_18 (e : Evidence) :
    review check_4a241f85d914_18 e = .supports ↔ e.scope check_4a241f85d914_18.lead = .yes ∧
      e.subject check_4a241f85d914_18.lead = .yes ∧ frameMatches check_4a241f85d914_18 e = .yes ∧ e.excepted = .no ∧
      found check_4a241f85d914_18 e true = true ∧ found check_4a241f85d914_18 e false = false :=
  support_iff check_4a241f85d914_18 e
example : tests check_4a241f85d914_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第七条（节选）　代表议案应写明议案的名称、案由、案据和方案，必要时，还应当附有有关资料。
明确要求的办理场合与履行记录
-/
def check_19b73bc83fbb_7 : Rule :=
  ⟨"代表议案应写明议案的名称、案由、案据和方案，必要时，还", .event, "应当附有有关资料"⟩
theorem rule_19b73bc83fbb_7 (e : Evidence) :
    review check_19b73bc83fbb_7 e = .supports ↔ e.scope check_19b73bc83fbb_7.lead = .yes ∧
      e.subject check_19b73bc83fbb_7.lead = .yes ∧ frameMatches check_19b73bc83fbb_7 e = .yes ∧ e.excepted = .no ∧
      found check_19b73bc83fbb_7 e true = true ∧ found check_19b73bc83fbb_7 e false = false :=
  support_iff check_19b73bc83fbb_7 e
example : tests check_19b73bc83fbb_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第四十五条（节选）　属于永久性建设用地的，建设单位应当在应急处置工作结束后六个月内申请补办建设用地审批手续。
明确要求的前件与履行记录
-/
def check_97e01ac587f5_45 : Rule :=
  ⟨"属于永久性建设用地的，建设单位", .condition, "应当在应急处置工作结束后六个月内申请补办建设用地审批手续"⟩
theorem rule_97e01ac587f5_45 (e : Evidence) :
    review check_97e01ac587f5_45 e = .supports ↔ e.scope check_97e01ac587f5_45.lead = .yes ∧
      e.subject check_97e01ac587f5_45.lead = .yes ∧ frameMatches check_97e01ac587f5_45 e = .yes ∧ e.excepted = .no ∧
      found check_97e01ac587f5_45 e true = true ∧ found check_97e01ac587f5_45 e false = false :=
  support_iff check_97e01ac587f5_45 e
example : tests check_97e01ac587f5_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第四条（节选）　矿山建设工程应当具备保障安全生产、预防事故和防止尘毒危害的安全设施。
明确要求的主语或事项与履行记录
-/
def check_92ee84967417_4 : Rule :=
  ⟨"矿山建设工程", .subject, "应当具备保障安全生产、预防事故和防止尘毒危害的安全设施"⟩
theorem rule_92ee84967417_4 (e : Evidence) :
    review check_92ee84967417_4 e = .supports ↔ e.scope check_92ee84967417_4.lead = .yes ∧
      e.subject check_92ee84967417_4.lead = .yes ∧ frameMatches check_92ee84967417_4 e = .yes ∧ e.excepted = .no ∧
      found check_92ee84967417_4 e true = true ∧ found check_92ee84967417_4 e false = false :=
  support_iff check_92ee84967417_4 e
example : tests check_92ee84967417_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第十二条（节选）　生态环境、交通运输、卫生健康、通信管理、气象、供水、供电、供气等有关部门和单位，应当根据消防救援机构执行火灾扑救或者应急救援工作的需要，依法履行职责并及时无偿提供可能影响消防安全、灭火和抢险救援工作的信息资料。
明确要求的主语或事项与履行记录
-/
def check_355d2b53d59e_12 : Rule :=
  ⟨"生态环境、交通运输、卫生健康、通信管理、气象、供水、供电、供气等有关部门和单位，", .subject, "应当根据消防救援机构执行火灾扑救或者应急救援工作的需要，依法履行职责并及时无偿提供可能影响消防安全、灭火和抢险救援工作的信息资料"⟩
theorem rule_355d2b53d59e_12 (e : Evidence) :
    review check_355d2b53d59e_12 e = .supports ↔ e.scope check_355d2b53d59e_12.lead = .yes ∧
      e.subject check_355d2b53d59e_12.lead = .yes ∧ frameMatches check_355d2b53d59e_12 e = .yes ∧ e.excepted = .no ∧
      found check_355d2b53d59e_12 e true = true ∧ found check_355d2b53d59e_12 e false = false :=
  support_iff check_355d2b53d59e_12 e
example : tests check_355d2b53d59e_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第三十二条（节选）　城市公共汽车、出租车、客运长途汽车等公共交通工具，应当配备完好、有效的消防器材，并设置明显标识和使用说明。
明确要求的主语或事项与履行记录
-/
def check_355d2b53d59e_32 : Rule :=
  ⟨"城市公共汽车、出租车、客运长途汽车等公共交通工具，", .subject, "应当配备完好、有效的消防器材，并设置明显标识和使用说明"⟩
theorem rule_355d2b53d59e_32 (e : Evidence) :
    review check_355d2b53d59e_32 e = .supports ↔ e.scope check_355d2b53d59e_32.lead = .yes ∧
      e.subject check_355d2b53d59e_32.lead = .yes ∧ frameMatches check_355d2b53d59e_32 e = .yes ∧ e.excepted = .no ∧
      found check_355d2b53d59e_32 e true = true ∧ found check_355d2b53d59e_32 e false = false :=
  support_iff check_355d2b53d59e_32 e
example : tests check_355d2b53d59e_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第十三条（节选）　畜禽定点屠宰厂（场）点接受委托从事代宰加工的，应当与委托人签订委托代宰加工协议。
明确要求的前件与履行记录
-/
def check_0c10d2f0eeb1_13 : Rule :=
  ⟨"畜禽定点屠宰厂（场）点接受委托从事代宰加工的，", .condition, "应当与委托人签订委托代宰加工协议"⟩
theorem rule_0c10d2f0eeb1_13 (e : Evidence) :
    review check_0c10d2f0eeb1_13 e = .supports ↔ e.scope check_0c10d2f0eeb1_13.lead = .yes ∧
      e.subject check_0c10d2f0eeb1_13.lead = .yes ∧ frameMatches check_0c10d2f0eeb1_13 e = .yes ∧ e.excepted = .no ∧
      found check_0c10d2f0eeb1_13 e true = true ∧ found check_0c10d2f0eeb1_13 e false = false :=
  support_iff check_0c10d2f0eeb1_13 e
example : tests check_0c10d2f0eeb1_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第十六条（节选）　屠宰的种猪、晚阉猪、种公羊、种公牛、淘汰奶牛等肉品出厂（场）点时，还应当加盖专用检验标识，并在肉品品质检验合格证上标明相关信息。
明确要求的办理场合与履行记录
-/
def check_0c10d2f0eeb1_16 : Rule :=
  ⟨"屠宰的种猪、晚阉猪、种公羊、种公牛、淘汰奶牛等肉品出厂（场）点时，还", .event, "应当加盖专用检验标识，并在肉品品质检验合格证上标明相关信息"⟩
theorem rule_0c10d2f0eeb1_16 (e : Evidence) :
    review check_0c10d2f0eeb1_16 e = .supports ↔ e.scope check_0c10d2f0eeb1_16.lead = .yes ∧
      e.subject check_0c10d2f0eeb1_16.lead = .yes ∧ frameMatches check_0c10d2f0eeb1_16 e = .yes ∧ e.excepted = .no ∧
      found check_0c10d2f0eeb1_16 e true = true ∧ found check_0c10d2f0eeb1_16 e false = false :=
  support_iff check_0c10d2f0eeb1_16 e
example : tests check_0c10d2f0eeb1_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
