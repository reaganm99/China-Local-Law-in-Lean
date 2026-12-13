import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第十六条（节选）　教育督导结论应当作为对被督导对象及其主要负责人考核、奖惩的主要依据之一。
明确要求的主语或事项与履行记录
-/
def check_193bb6ef1ee3_16 : Rule :=
  ⟨"教育督导结论", .subject, "应当作为对被督导对象及其主要负责人考核、奖惩的主要依据之一"⟩
theorem rule_193bb6ef1ee3_16 (e : Evidence) :
    review check_193bb6ef1ee3_16 e = .supports ↔ e.scope check_193bb6ef1ee3_16.lead = .yes ∧
      e.subject check_193bb6ef1ee3_16.lead = .yes ∧ frameMatches check_193bb6ef1ee3_16 e = .yes ∧ e.excepted = .no ∧
      found check_193bb6ef1ee3_16 e true = true ∧ found check_193bb6ef1ee3_16 e false = false :=
  support_iff check_193bb6ef1ee3_16 e
example : tests check_193bb6ef1ee3_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第三十一条（节选）　自荐或者联名推荐的业主委员会候选人较多时，应当由其自主商定；
明确要求的办理场合与履行记录
-/
def check_6a0924ef5b6d_31 : Rule :=
  ⟨"自荐或者联名推荐的业主委员会候选人较多时，", .event, "应当由其自主商定"⟩
theorem rule_6a0924ef5b6d_31 (e : Evidence) :
    review check_6a0924ef5b6d_31 e = .supports ↔ e.scope check_6a0924ef5b6d_31.lead = .yes ∧
      e.subject check_6a0924ef5b6d_31.lead = .yes ∧ frameMatches check_6a0924ef5b6d_31 e = .yes ∧ e.excepted = .no ∧
      found check_6a0924ef5b6d_31 e true = true ∧ found check_6a0924ef5b6d_31 e false = false :=
  support_iff check_6a0924ef5b6d_31 e
example : tests check_6a0924ef5b6d_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第八十五条（节选）　物业服务人应当执行政府依法实施的应急处置措施和其他管理措施，积极配合开展相关工作。
明确要求的主语或事项与履行记录
-/
def check_6a0924ef5b6d_85 : Rule :=
  ⟨"物业服务人", .subject, "应当执行政府依法实施的应急处置措施和其他管理措施，积极配合开展相关工作"⟩
theorem rule_6a0924ef5b6d_85 (e : Evidence) :
    review check_6a0924ef5b6d_85 e = .supports ↔ e.scope check_6a0924ef5b6d_85.lead = .yes ∧
      e.subject check_6a0924ef5b6d_85.lead = .yes ∧ frameMatches check_6a0924ef5b6d_85 e = .yes ∧ e.excepted = .no ∧
      found check_6a0924ef5b6d_85 e true = true ∧ found check_6a0924ef5b6d_85 e false = false :=
  support_iff check_6a0924ef5b6d_85 e
example : tests check_6a0924ef5b6d_85 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市献血管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
原文节选
第十二条（节选）　必要时通知有关单位组织献血，被通知单位应当立即动员、组织适龄公民献血。
明确要求的主语或事项与履行记录
-/
def check_f680082836e5_12 : Rule :=
  ⟨"必要时通知有关单位组织献血，被通知单位", .subject, "应当立即动员、组织适龄公民献血"⟩
theorem rule_f680082836e5_12 (e : Evidence) :
    review check_f680082836e5_12 e = .supports ↔ e.scope check_f680082836e5_12.lead = .yes ∧
      e.subject check_f680082836e5_12.lead = .yes ∧ frameMatches check_f680082836e5_12 e = .yes ∧ e.excepted = .no ∧
      found check_f680082836e5_12 e true = true ∧ found check_f680082836e5_12 e false = false :=
  support_iff check_f680082836e5_12 e
example : tests check_f680082836e5_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第二十一条（节选）　道路限速标志的设置应当综合考虑道路设计速度、交通流量、沿线交通安全设施、交通事故情况等因素。
明确要求的主语或事项与履行记录
-/
def check_4e3e1f2a03cc_21 : Rule :=
  ⟨"道路限速标志的设置", .subject, "应当综合考虑道路设计速度、交通流量、沿线交通安全设施、交通事故情况等因素"⟩
theorem rule_4e3e1f2a03cc_21 (e : Evidence) :
    review check_4e3e1f2a03cc_21 e = .supports ↔ e.scope check_4e3e1f2a03cc_21.lead = .yes ∧
      e.subject check_4e3e1f2a03cc_21.lead = .yes ∧ frameMatches check_4e3e1f2a03cc_21 e = .yes ∧ e.excepted = .no ∧
      found check_4e3e1f2a03cc_21 e true = true ∧ found check_4e3e1f2a03cc_21 e false = false :=
  support_iff check_4e3e1f2a03cc_21 e
example : tests check_4e3e1f2a03cc_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第三条（节选）　院前医疗急救事业应当坚持生命至上原则，坚持政府主导、保障基本的原则，坚持属地管理、分级负责的原则。
明确要求的主语或事项与履行记录
-/
def check_cbf5d8cc7190_3 : Rule :=
  ⟨"院前医疗急救事业", .subject, "应当坚持生命至上原则，坚持政府主导、保障基本的原则，坚持属地管理、分级负责的原则"⟩
theorem rule_cbf5d8cc7190_3 (e : Evidence) :
    review check_cbf5d8cc7190_3 e = .supports ↔ e.scope check_cbf5d8cc7190_3.lead = .yes ∧
      e.subject check_cbf5d8cc7190_3.lead = .yes ∧ frameMatches check_cbf5d8cc7190_3 e = .yes ∧ e.excepted = .no ∧
      found check_cbf5d8cc7190_3 e true = true ∧ found check_cbf5d8cc7190_3 e false = false :=
  support_iff check_cbf5d8cc7190_3 e
example : tests check_cbf5d8cc7190_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第二十四条（节选）　市急救中心在受理急救医疗呼救时，急救调度人员应当在八秒内接听呼救电话，一分钟内向急救站发出调度指令，并对患者或者现场其他人员提供必要的急救指导建议。
明确要求的办理场合与履行记录
-/
def check_cbf5d8cc7190_24 : Rule :=
  ⟨"市急救中心在受理急救医疗呼救时，急救调度人员", .event, "应当在八秒内接听呼救电话，一分钟内向急救站发出调度指令，并对患者或者现场其他人员提供必要的急救指导建议"⟩
theorem rule_cbf5d8cc7190_24 (e : Evidence) :
    review check_cbf5d8cc7190_24 e = .supports ↔ e.scope check_cbf5d8cc7190_24.lead = .yes ∧
      e.subject check_cbf5d8cc7190_24.lead = .yes ∧ frameMatches check_cbf5d8cc7190_24 e = .yes ∧ e.excepted = .no ∧
      found check_cbf5d8cc7190_24 e true = true ∧ found check_cbf5d8cc7190_24 e false = false :=
  support_iff check_cbf5d8cc7190_24 e
example : tests check_cbf5d8cc7190_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第二十五条（节选）　市急救中心、急救站应当做好呼救受理及调度、现场抢救、转运途中救治、监护等急救过程的信息记录。
明确要求的主语或事项与履行记录
-/
def check_cbf5d8cc7190_25 : Rule :=
  ⟨"市急救中心、急救站", .subject, "应当做好呼救受理及调度、现场抢救、转运途中救治、监护等急救过程的信息记录"⟩
theorem rule_cbf5d8cc7190_25 (e : Evidence) :
    review check_cbf5d8cc7190_25 e = .supports ↔ e.scope check_cbf5d8cc7190_25.lead = .yes ∧
      e.subject check_cbf5d8cc7190_25.lead = .yes ∧ frameMatches check_cbf5d8cc7190_25 e = .yes ∧ e.excepted = .no ∧
      found check_cbf5d8cc7190_25 e true = true ∧ found check_cbf5d8cc7190_25 e false = false :=
  support_iff check_cbf5d8cc7190_25 e
example : tests check_cbf5d8cc7190_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第二十六条（节选）　急救站应当为急救车配备医师、护士和驾驶员、担架员等院前医疗急救人员。
明确要求的主语或事项与履行记录
-/
def check_cbf5d8cc7190_26 : Rule :=
  ⟨"急救站", .subject, "应当为急救车配备医师、护士和驾驶员、担架员等院前医疗急救人员"⟩
theorem rule_cbf5d8cc7190_26 (e : Evidence) :
    review check_cbf5d8cc7190_26 e = .supports ↔ e.scope check_cbf5d8cc7190_26.lead = .yes ∧
      e.subject check_cbf5d8cc7190_26.lead = .yes ∧ frameMatches check_cbf5d8cc7190_26 e = .yes ∧ e.excepted = .no ∧
      found check_cbf5d8cc7190_26 e true = true ∧ found check_cbf5d8cc7190_26 e false = false :=
  support_iff check_cbf5d8cc7190_26 e
example : tests check_cbf5d8cc7190_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
