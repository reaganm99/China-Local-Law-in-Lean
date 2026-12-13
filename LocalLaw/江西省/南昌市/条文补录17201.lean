import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第二十二条（节选）　本市市区应当合理布局生产、服务、生活区域，市民十分钟步行能够解决日常生活需求，二十分钟步行能够到达区域性教育、医疗、商贸、文化中心。
明确要求的主语或事项与履行记录
-/
def check_ee196aaff2f9_22 : Rule :=
  ⟨"本市市区", .subject, "应当合理布局生产、服务、生活区域，市民十分钟步行能够解决日常生活需求，二十分钟步行能够到达区域性教育、医疗、商贸、文化中心"⟩
theorem rule_ee196aaff2f9_22 (e : Evidence) :
    review check_ee196aaff2f9_22 e = .supports ↔ e.scope check_ee196aaff2f9_22.lead = .yes ∧
      e.subject check_ee196aaff2f9_22.lead = .yes ∧ frameMatches check_ee196aaff2f9_22 e = .yes ∧ e.excepted = .no ∧
      found check_ee196aaff2f9_22 e true = true ∧ found check_ee196aaff2f9_22 e false = false :=
  support_iff check_ee196aaff2f9_22 e
example : tests check_ee196aaff2f9_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第二十条（节选）　乘客未提出要求的，应当选择距目的地最近的路线行驶；
明确要求的前件与履行记录
-/
def check_0f9b0e745a36_20 : Rule :=
  ⟨"乘客未提出要求的，", .condition, "应当选择距目的地最近的路线行驶"⟩
theorem rule_0f9b0e745a36_20 (e : Evidence) :
    review check_0f9b0e745a36_20 e = .supports ↔ e.scope check_0f9b0e745a36_20.lead = .yes ∧
      e.subject check_0f9b0e745a36_20.lead = .yes ∧ frameMatches check_0f9b0e745a36_20 e = .yes ∧ e.excepted = .no ∧
      found check_0f9b0e745a36_20 e true = true ∧ found check_0f9b0e745a36_20 e false = false :=
  support_iff check_0f9b0e745a36_20 e
example : tests check_0f9b0e745a36_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第二十二条（节选）　生产经营单位新建、改建、扩建工程项目的安全设施，应当与主体工程同时设计、同时施工、同时投入生产和使用。
明确要求的主语或事项与履行记录
-/
def check_4731334622b0_22 : Rule :=
  ⟨"生产经营单位新建、改建、扩建工程项目的安全设施，", .subject, "应当与主体工程同时设计、同时施工、同时投入生产和使用"⟩
theorem rule_4731334622b0_22 (e : Evidence) :
    review check_4731334622b0_22 e = .supports ↔ e.scope check_4731334622b0_22.lead = .yes ∧
      e.subject check_4731334622b0_22.lead = .yes ∧ frameMatches check_4731334622b0_22 e = .yes ∧ e.excepted = .no ∧
      found check_4731334622b0_22 e true = true ∧ found check_4731334622b0_22 e false = false :=
  support_iff check_4731334622b0_22 e
example : tests check_4731334622b0_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第三十五条（节选）　市、县（区）人民政府应当组织安全生产监督管理部门和其他负有安全生产监督管理职责的部门，制定本行政区域内生产安全事故应急预案，建立生产经营单位自救、区域互救、政府救援的应急救援体系。
明确要求的主语或事项与履行记录
-/
def check_4731334622b0_35 : Rule :=
  ⟨"市、县（区）人民政府", .subject, "应当组织安全生产监督管理部门和其他负有安全生产监督管理职责的部门，制定本行政区域内生产安全事故应急预案，建立生产经营单位自救、区域互救、政府救援的应急救援体系"⟩
theorem rule_4731334622b0_35 (e : Evidence) :
    review check_4731334622b0_35 e = .supports ↔ e.scope check_4731334622b0_35.lead = .yes ∧
      e.subject check_4731334622b0_35.lead = .yes ∧ frameMatches check_4731334622b0_35 e = .yes ∧ e.excepted = .no ∧
      found check_4731334622b0_35 e true = true ∧ found check_4731334622b0_35 e false = false :=
  support_iff check_4731334622b0_35 e
example : tests check_4731334622b0_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第二十四条（节选）　沟槽回填密实后，施工单位应当及时清理现场，并于2个工作日内书面通知市政行政管理部门。
明确要求的办理场合与履行记录
-/
def check_626236e74fa5_24 : Rule :=
  ⟨"沟槽回填密实后，施工单位", .event, "应当及时清理现场，并于2个工作日内书面通知市政行政管理部门"⟩
theorem rule_626236e74fa5_24 (e : Evidence) :
    review check_626236e74fa5_24 e = .supports ↔ e.scope check_626236e74fa5_24.lead = .yes ∧
      e.subject check_626236e74fa5_24.lead = .yes ∧ frameMatches check_626236e74fa5_24 e = .yes ∧ e.excepted = .no ∧
      found check_626236e74fa5_24 e true = true ∧ found check_626236e74fa5_24 e false = false :=
  support_iff check_626236e74fa5_24 e
example : tests check_626236e74fa5_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
