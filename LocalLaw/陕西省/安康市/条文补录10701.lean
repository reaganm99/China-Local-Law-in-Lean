import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第二十九条（节选）　图书馆、博物馆、文化馆、科技馆、纪念馆、青少年活动中心、基层综合性文化服务中心等公共服务场所，以及爱国主义教育基地、新时代文明实践中心、科普教育基地等，应当为开展公益性中小学劳动教育主题实践活动提供便利。
主语或事项与履行记录
-/
def check_5861900f2674_29 : Rule :=
  ⟨"图书馆、博物馆、文化馆、科技馆、纪念馆、青少年活动中心、基层综合性文化服务中心等公共服务场所，以及爱国主义教育基地、新时代文明实践中心、科普教育基地等，", .subject, "应当为开展公益性中小学劳动教育主题实践活动提供便利"⟩
theorem rule_5861900f2674_29 (e : Evidence) :
    review check_5861900f2674_29 e = .supports ↔ e.scope check_5861900f2674_29.lead = .yes ∧
      e.subject check_5861900f2674_29.lead = .yes ∧ frameMatches check_5861900f2674_29 e = .yes ∧ e.excepted = .no ∧
      found check_5861900f2674_29 e true = true ∧ found check_5861900f2674_29 e false = false :=
  support_iff check_5861900f2674_29 e
example : tests check_5861900f2674_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第二十五条（节选）　化龙山保护区区域内原有居民的生产生活活动，应当以不超出现有规模和利用强度、合理改善生产生活条件为前提。
主语或事项与履行记录
-/
def check_bc198767c740_25 : Rule :=
  ⟨"化龙山保护区区域内原有居民的生产生活活动，", .subject, "应当以不超出现有规模和利用强度、合理改善生产生活条件为前提"⟩
theorem rule_bc198767c740_25 (e : Evidence) :
    review check_bc198767c740_25 e = .supports ↔ e.scope check_bc198767c740_25.lead = .yes ∧
      e.subject check_bc198767c740_25.lead = .yes ∧ frameMatches check_bc198767c740_25 e = .yes ∧ e.excepted = .no ∧
      found check_bc198767c740_25 e true = true ∧ found check_bc198767c740_25 e false = false :=
  support_iff check_bc198767c740_25 e
example : tests check_bc198767c740_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第九条（节选）　工会、共青团、妇联、残联、红十字会以及老年人组织、慈善组织、志愿服务组织等，应当发挥各自优势，按照职责或者章程做好居家养老服务相关工作。
主语或事项与履行记录
-/
def check_7b9186209e1a_9 : Rule :=
  ⟨"工会、共青团、妇联、残联、红十字会以及老年人组织、慈善组织、志愿服务组织等，", .subject, "应当发挥各自优势，按照职责或者章程做好居家养老服务相关工作"⟩
theorem rule_7b9186209e1a_9 (e : Evidence) :
    review check_7b9186209e1a_9 e = .supports ↔ e.scope check_7b9186209e1a_9.lead = .yes ∧
      e.subject check_7b9186209e1a_9.lead = .yes ∧ frameMatches check_7b9186209e1a_9 e = .yes ∧ e.excepted = .no ∧
      found check_7b9186209e1a_9 e true = true ∧ found check_7b9186209e1a_9 e false = false :=
  support_iff check_7b9186209e1a_9 e
example : tests check_7b9186209e1a_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第二十五条（节选）　市、县（市、区）城市管理行政主管部门与其他有关部门在户外广告设施的监督管理中，应当互通信息，协作配合。
主语或事项与履行记录
-/
def check_551502af1f56_25 : Rule :=
  ⟨"市、县（市、区）城市管理行政主管部门与其他有关部门在户外广告设施的监督管理中，", .subject, "应当互通信息，协作配合"⟩
theorem rule_551502af1f56_25 (e : Evidence) :
    review check_551502af1f56_25 e = .supports ↔ e.scope check_551502af1f56_25.lead = .yes ∧
      e.subject check_551502af1f56_25.lead = .yes ∧ frameMatches check_551502af1f56_25 e = .yes ∧ e.excepted = .no ∧
      found check_551502af1f56_25 e true = true ∧ found check_551502af1f56_25 e false = false :=
  support_iff check_551502af1f56_25 e
example : tests check_551502af1f56_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第三十三条（节选）　政务服务、公共服务等窗口单位应当制定和实施文明服务规范，落实便民措施，合理设置服务窗口，完善并公开办事流程，推广网上预约、网上办理等信息化、大数据技术应用，为服务对象提供便捷高效服务。
主语或事项与履行记录
-/
def check_a08ed858e78d_33 : Rule :=
  ⟨"政务服务、公共服务等窗口单位", .subject, "应当制定和实施文明服务规范，落实便民措施，合理设置服务窗口，完善并公开办事流程，推广网上预约、网上办理等信息化、大数据技术应用，为服务对象提供便捷高效服务"⟩
theorem rule_a08ed858e78d_33 (e : Evidence) :
    review check_a08ed858e78d_33 e = .supports ↔ e.scope check_a08ed858e78d_33.lead = .yes ∧
      e.subject check_a08ed858e78d_33.lead = .yes ∧ frameMatches check_a08ed858e78d_33 e = .yes ∧ e.excepted = .no ∧
      found check_a08ed858e78d_33 e true = true ∧ found check_a08ed858e78d_33 e false = false :=
  support_iff check_a08ed858e78d_33 e
example : tests check_a08ed858e78d_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第七十条（节选）　物业服务区域内，规划用于停放机动车辆的车位、车库，应当通过出售、附赠、出租等方式首先满足业主的需要。
主语或事项与履行记录
-/
def check_653562bb8a03_70 : Rule :=
  ⟨"物业服务区域内，规划用于停放机动车辆的车位、车库，", .subject, "应当通过出售、附赠、出租等方式首先满足业主的需要"⟩
theorem rule_653562bb8a03_70 (e : Evidence) :
    review check_653562bb8a03_70 e = .supports ↔ e.scope check_653562bb8a03_70.lead = .yes ∧
      e.subject check_653562bb8a03_70.lead = .yes ∧ frameMatches check_653562bb8a03_70 e = .yes ∧ e.excepted = .no ∧
      found check_653562bb8a03_70 e true = true ∧ found check_653562bb8a03_70 e false = false :=
  support_iff check_653562bb8a03_70 e
example : tests check_653562bb8a03_70 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
