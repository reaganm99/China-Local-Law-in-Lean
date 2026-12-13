import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第二十六条（节选）　流入卫河的工业废水、生活污水应当经过处理，实现达标排放。
主语或事项与履行记录
-/
def check_47cf90c40795_26 : Rule :=
  ⟨"流入卫河的工业废水、生活污水", .subject, "应当经过处理，实现达标排放"⟩
theorem rule_47cf90c40795_26 (e : Evidence) :
    review check_47cf90c40795_26 e = .supports ↔ e.scope check_47cf90c40795_26.lead = .yes ∧
      e.subject check_47cf90c40795_26.lead = .yes ∧ frameMatches check_47cf90c40795_26 e = .yes ∧ e.excepted = .no ∧
      found check_47cf90c40795_26 e true = true ∧ found check_47cf90c40795_26 e false = false :=
  support_iff check_47cf90c40795_26 e
example : tests check_47cf90c40795_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第三十五条（节选）　单位和餐饮经营者产生的厨余垃圾、废弃食用油脂等，应当由具备相应资质条件的单位统一收集、运输和处置。
主语或事项与履行记录
-/
def check_9c84fe52b9f0_35 : Rule :=
  ⟨"单位和餐饮经营者产生的厨余垃圾、废弃食用油脂等，", .subject, "应当由具备相应资质条件的单位统一收集、运输和处置"⟩
theorem rule_9c84fe52b9f0_35 (e : Evidence) :
    review check_9c84fe52b9f0_35 e = .supports ↔ e.scope check_9c84fe52b9f0_35.lead = .yes ∧
      e.subject check_9c84fe52b9f0_35.lead = .yes ∧ frameMatches check_9c84fe52b9f0_35 e = .yes ∧ e.excepted = .no ∧
      found check_9c84fe52b9f0_35 e true = true ∧ found check_9c84fe52b9f0_35 e false = false :=
  support_iff check_9c84fe52b9f0_35 e
example : tests check_9c84fe52b9f0_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第十条（节选）　原行政管理部门的其他行政管理职责，应当依法继续履行。
主语或事项与履行记录
-/
def check_075d1a84ec31_10 : Rule :=
  ⟨"原行政管理部门的其他行政管理职责，", .subject, "应当依法继续履行"⟩
theorem rule_075d1a84ec31_10 (e : Evidence) :
    review check_075d1a84ec31_10 e = .supports ↔ e.scope check_075d1a84ec31_10.lead = .yes ∧
      e.subject check_075d1a84ec31_10.lead = .yes ∧ frameMatches check_075d1a84ec31_10 e = .yes ∧ e.excepted = .no ∧
      found check_075d1a84ec31_10 e true = true ∧ found check_075d1a84ec31_10 e false = false :=
  support_iff check_075d1a84ec31_10 e
example : tests check_075d1a84ec31_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第二十七条（节选）　对开展非营利性养老服务的社区养老服务机构，县（市）、区人民政府人力资源社会保障部门应当根据其服务的老年人数量，按照有关规定设置公益性岗位。
主语或事项与履行记录
-/
def check_0f3e22b9d0dd_27 : Rule :=
  ⟨"对开展非营利性养老服务的社区养老服务机构，县（市）、区人民政府人力资源社会保障部门", .subject, "应当根据其服务的老年人数量，按照有关规定设置公益性岗位"⟩
theorem rule_0f3e22b9d0dd_27 (e : Evidence) :
    review check_0f3e22b9d0dd_27 e = .supports ↔ e.scope check_0f3e22b9d0dd_27.lead = .yes ∧
      e.subject check_0f3e22b9d0dd_27.lead = .yes ∧ frameMatches check_0f3e22b9d0dd_27 e = .yes ∧ e.excepted = .no ∧
      found check_0f3e22b9d0dd_27 e true = true ∧ found check_0f3e22b9d0dd_27 e false = false :=
  support_iff check_0f3e22b9d0dd_27 e
example : tests check_0f3e22b9d0dd_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第二十条（节选）　机关、企业事业单位、村（居）民委员会和其他组织应当在其工作场所、营业场所或者服务区域设置文明行为规范宣传栏，积极引导文明行为，宣传文明先进典型，抵制不文明行为。
主语或事项与履行记录
-/
def check_72fe52c6eb0c_20 : Rule :=
  ⟨"机关、企业事业单位、村（居）民委员会和其他组织", .subject, "应当在其工作场所、营业场所或者服务区域设置文明行为规范宣传栏，积极引导文明行为，宣传文明先进典型，抵制不文明行为"⟩
theorem rule_72fe52c6eb0c_20 (e : Evidence) :
    review check_72fe52c6eb0c_20 e = .supports ↔ e.scope check_72fe52c6eb0c_20.lead = .yes ∧
      e.subject check_72fe52c6eb0c_20.lead = .yes ∧ frameMatches check_72fe52c6eb0c_20 e = .yes ∧ e.excepted = .no ∧
      found check_72fe52c6eb0c_20 e true = true ∧ found check_72fe52c6eb0c_20 e false = false :=
  support_iff check_72fe52c6eb0c_20 e
example : tests check_72fe52c6eb0c_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第二十一条（节选）　报刊、广播、电视、网络和户外广告设施经营管理单位应当刊登、播出公益广告，开办文明行为宣传栏目、专题节目，宣传和褒扬文明行为，曝光和批评不文明行为。
主语或事项与履行记录
-/
def check_72fe52c6eb0c_21 : Rule :=
  ⟨"报刊、广播、电视、网络和户外广告设施经营管理单位", .subject, "应当刊登、播出公益广告，开办文明行为宣传栏目、专题节目，宣传和褒扬文明行为，曝光和批评不文明行为"⟩
theorem rule_72fe52c6eb0c_21 (e : Evidence) :
    review check_72fe52c6eb0c_21 e = .supports ↔ e.scope check_72fe52c6eb0c_21.lead = .yes ∧
      e.subject check_72fe52c6eb0c_21.lead = .yes ∧ frameMatches check_72fe52c6eb0c_21 e = .yes ∧ e.excepted = .no ∧
      found check_72fe52c6eb0c_21 e true = true ∧ found check_72fe52c6eb0c_21 e false = false :=
  support_iff check_72fe52c6eb0c_21 e
example : tests check_72fe52c6eb0c_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第九条（节选）　市、县（市）人民政府自然资源和规划主管部门应当将雨水年径流总量控制率等海绵城市建设主要指标依法纳入规划条件。
主语或事项与履行记录
-/
def check_91f45789c93e_9 : Rule :=
  ⟨"市、县（市）人民政府自然资源和规划主管部门", .subject, "应当将雨水年径流总量控制率等海绵城市建设主要指标依法纳入规划条件"⟩
theorem rule_91f45789c93e_9 (e : Evidence) :
    review check_91f45789c93e_9 e = .supports ↔ e.scope check_91f45789c93e_9.lead = .yes ∧
      e.subject check_91f45789c93e_9.lead = .yes ∧ frameMatches check_91f45789c93e_9 e = .yes ∧ e.excepted = .no ∧
      found check_91f45789c93e_9 e true = true ∧ found check_91f45789c93e_9 e false = false :=
  support_iff check_91f45789c93e_9 e
example : tests check_91f45789c93e_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
