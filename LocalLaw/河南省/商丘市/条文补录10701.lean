import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第十四条（节选）　历史建筑的修缮、复建，应当经市住房城乡建设主管部门会同同级文物主管部门、商丘古城保护主管部门批准。
主语或事项与履行记录
-/
def check_a385226236e7_14 : Rule :=
  ⟨"历史建筑的修缮、复建，", .subject, "应当经市住房城乡建设主管部门会同同级文物主管部门、商丘古城保护主管部门批准"⟩
theorem rule_a385226236e7_14 (e : Evidence) :
    review check_a385226236e7_14 e = .supports ↔ e.scope check_a385226236e7_14.lead = .yes ∧
      e.subject check_a385226236e7_14.lead = .yes ∧ frameMatches check_a385226236e7_14 e = .yes ∧ e.excepted = .no ∧
      found check_a385226236e7_14 e true = true ∧ found check_a385226236e7_14 e false = false :=
  support_iff check_a385226236e7_14 e
example : tests check_a385226236e7_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第十条（节选）　三万人口以上的乡镇应当规划建设二所以上公办中心幼儿园。
主语或事项与履行记录
-/
def check_66a9bb86ca12_10 : Rule :=
  ⟨"三万人口以上的乡镇", .subject, "应当规划建设二所以上公办中心幼儿园"⟩
theorem rule_66a9bb86ca12_10 (e : Evidence) :
    review check_66a9bb86ca12_10 e = .supports ↔ e.scope check_66a9bb86ca12_10.lead = .yes ∧
      e.subject check_66a9bb86ca12_10.lead = .yes ∧ frameMatches check_66a9bb86ca12_10 e = .yes ∧ e.excepted = .no ∧
      found check_66a9bb86ca12_10 e true = true ∧ found check_66a9bb86ca12_10 e false = false :=
  support_iff check_66a9bb86ca12_10 e
example : tests check_66a9bb86ca12_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门应当按照国家统一规定，规范并公开工程建设项目报建审批的审查标准、办理流程，为项目单位提供相关咨询服务。
主语或事项与履行记录
-/
def check_fb1d9cc573bc_11 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", .subject, "应当按照国家统一规定，规范并公开工程建设项目报建审批的审查标准、办理流程，为项目单位提供相关咨询服务"⟩
theorem rule_fb1d9cc573bc_11 (e : Evidence) :
    review check_fb1d9cc573bc_11 e = .supports ↔ e.scope check_fb1d9cc573bc_11.lead = .yes ∧
      e.subject check_fb1d9cc573bc_11.lead = .yes ∧ frameMatches check_fb1d9cc573bc_11 e = .yes ∧ e.excepted = .no ∧
      found check_fb1d9cc573bc_11 e true = true ∧ found check_fb1d9cc573bc_11 e false = false :=
  support_iff check_fb1d9cc573bc_11 e
example : tests check_fb1d9cc573bc_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第十六条（节选）　对现有占压人行道路的配（变）电设施应当限期迁移。
主语或事项与履行记录
-/
def check_a6c9aa1e22f1_16 : Rule :=
  ⟨"对现有占压人行道路的配（变）电设施", .subject, "应当限期迁移"⟩
theorem rule_a6c9aa1e22f1_16 (e : Evidence) :
    review check_a6c9aa1e22f1_16 e = .supports ↔ e.scope check_a6c9aa1e22f1_16.lead = .yes ∧
      e.subject check_a6c9aa1e22f1_16.lead = .yes ∧ frameMatches check_a6c9aa1e22f1_16 e = .yes ∧ e.excepted = .no ∧
      found check_a6c9aa1e22f1_16 e true = true ∧ found check_a6c9aa1e22f1_16 e false = false :=
  support_iff check_a6c9aa1e22f1_16 e
example : tests check_a6c9aa1e22f1_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第十一条（节选）　在市区饮用水地下水源保护区内，兴建地下工程设施、进行地下勘探等活动，应当采取分层止水等防止地下水污染的保护性措施。
主语或事项与履行记录
-/
def check_da10778a139f_11 : Rule :=
  ⟨"在市区饮用水地下水源保护区内，兴建地下工程设施、进行地下勘探等活动，", .subject, "应当采取分层止水等防止地下水污染的保护性措施"⟩
theorem rule_da10778a139f_11 (e : Evidence) :
    review check_da10778a139f_11 e = .supports ↔ e.scope check_da10778a139f_11.lead = .yes ∧
      e.subject check_da10778a139f_11.lead = .yes ∧ frameMatches check_da10778a139f_11 e = .yes ∧ e.excepted = .no ∧
      found check_da10778a139f_11 e true = true ∧ found check_da10778a139f_11 e false = false :=
  support_iff check_da10778a139f_11 e
example : tests check_da10778a139f_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第二十条（节选）　市人民政府、市区饮用水地表水源所在地县（区）人民政府及其环境保护、水行政主管部门应当与市区饮用水地表水源相邻的其他市、县人民政府及其环境保护、水行政主管部门互通情况、相互配合，预防和处置跨行政区域的水污染行为和水量、水质等出现的异常情况，逐步建立跨行政区域市区饮用水地表水源保护执法协作机制。
主语或事项与履行记录
-/
def check_da10778a139f_20 : Rule :=
  ⟨"市人民政府、市区饮用水地表水源所在地县（区）人民政府及其环境保护、水行政主管部门", .subject, "应当与市区饮用水地表水源相邻的其他市、县人民政府及其环境保护、水行政主管部门互通情况、相互配合，预防和处置跨行政区域的水污染行为和水量、水质等出现的异常情况，逐步建立跨行政区域市区饮用水地表水源保护执法协作机制"⟩
theorem rule_da10778a139f_20 (e : Evidence) :
    review check_da10778a139f_20 e = .supports ↔ e.scope check_da10778a139f_20.lead = .yes ∧
      e.subject check_da10778a139f_20.lead = .yes ∧ frameMatches check_da10778a139f_20 e = .yes ∧ e.excepted = .no ∧
      found check_da10778a139f_20 e true = true ∧ found check_da10778a139f_20 e false = false :=
  support_iff check_da10778a139f_20 e
example : tests check_da10778a139f_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第十三条（节选）　观看体育比赛、文艺演出等活动，应当尊重运动员、教练员、裁判员、演职员等，服从现场管理，遵守场馆秩序。
主语或事项与履行记录
-/
def check_441ce5c388cc_13 : Rule :=
  ⟨"观看体育比赛、文艺演出等活动，", .subject, "应当尊重运动员、教练员、裁判员、演职员等，服从现场管理，遵守场馆秩序"⟩
theorem rule_441ce5c388cc_13 (e : Evidence) :
    review check_441ce5c388cc_13 e = .supports ↔ e.scope check_441ce5c388cc_13.lead = .yes ∧
      e.subject check_441ce5c388cc_13.lead = .yes ∧ frameMatches check_441ce5c388cc_13 e = .yes ∧ e.excepted = .no ∧
      found check_441ce5c388cc_13 e true = true ∧ found check_441ce5c388cc_13 e false = false :=
  support_iff check_441ce5c388cc_13 e
example : tests check_441ce5c388cc_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第二十四条（节选）　商品经营者和服务提供者应当诚实守信，公平竞争，文明服务。
主语或事项与履行记录
-/
def check_441ce5c388cc_24 : Rule :=
  ⟨"商品经营者和服务提供者", .subject, "应当诚实守信，公平竞争，文明服务"⟩
theorem rule_441ce5c388cc_24 (e : Evidence) :
    review check_441ce5c388cc_24 e = .supports ↔ e.scope check_441ce5c388cc_24.lead = .yes ∧
      e.subject check_441ce5c388cc_24.lead = .yes ∧ frameMatches check_441ce5c388cc_24 e = .yes ∧ e.excepted = .no ∧
      found check_441ce5c388cc_24 e true = true ∧ found check_441ce5c388cc_24 e false = false :=
  support_iff check_441ce5c388cc_24 e
example : tests check_441ce5c388cc_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第三十条（节选）　机关、企业事业单位、居民委员会、村民委员会和其他组织应当在其工作场所、营业场所或者服务区域设置文明行为规范宣传栏，积极引导文明行为，宣传文明先进典型，采取有效措施制止不文明行为。
主语或事项与履行记录
-/
def check_441ce5c388cc_30 : Rule :=
  ⟨"机关、企业事业单位、居民委员会、村民委员会和其他组织", .subject, "应当在其工作场所、营业场所或者服务区域设置文明行为规范宣传栏，积极引导文明行为，宣传文明先进典型，采取有效措施制止不文明行为"⟩
theorem rule_441ce5c388cc_30 (e : Evidence) :
    review check_441ce5c388cc_30 e = .supports ↔ e.scope check_441ce5c388cc_30.lead = .yes ∧
      e.subject check_441ce5c388cc_30.lead = .yes ∧ frameMatches check_441ce5c388cc_30 e = .yes ∧ e.excepted = .no ∧
      found check_441ce5c388cc_30 e true = true ∧ found check_441ce5c388cc_30 e false = false :=
  support_iff check_441ce5c388cc_30 e
example : tests check_441ce5c388cc_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第三十一条（节选）　报刊、广播、电视、网络媒体、移动端媒体和户外广告设施经营管理单位应当刊登、播出公益广告，开办文明行为宣传栏目、专题节目，褒扬和宣传文明行为，曝光和批评不文明行为。
主语或事项与履行记录
-/
def check_441ce5c388cc_31 : Rule :=
  ⟨"报刊、广播、电视、网络媒体、移动端媒体和户外广告设施经营管理单位", .subject, "应当刊登、播出公益广告，开办文明行为宣传栏目、专题节目，褒扬和宣传文明行为，曝光和批评不文明行为"⟩
theorem rule_441ce5c388cc_31 (e : Evidence) :
    review check_441ce5c388cc_31 e = .supports ↔ e.scope check_441ce5c388cc_31.lead = .yes ∧
      e.subject check_441ce5c388cc_31.lead = .yes ∧ frameMatches check_441ce5c388cc_31 e = .yes ∧ e.excepted = .no ∧
      found check_441ce5c388cc_31 e true = true ∧ found check_441ce5c388cc_31 e false = false :=
  support_iff check_441ce5c388cc_31 e
example : tests check_441ce5c388cc_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
