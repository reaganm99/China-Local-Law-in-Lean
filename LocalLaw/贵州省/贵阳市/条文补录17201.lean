import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第十七条（节选）　市急救中心接到紧急呼叫电话，应当在接听完呼叫信息后1分钟内，按照就近就急、满足专业需要的原则向急救网络医疗机构发出调度指令。
明确要求的主语或事项与履行记录
-/
def check_6f5108229b78_17 : Rule :=
  ⟨"市急救中心接到紧急呼叫电话，", .subject, "应当在接听完呼叫信息后1分钟内，按照就近就急、满足专业需要的原则向急救网络医疗机构发出调度指令"⟩
theorem rule_6f5108229b78_17 (e : Evidence) :
    review check_6f5108229b78_17 e = .supports ↔ e.scope check_6f5108229b78_17.lead = .yes ∧
      e.subject check_6f5108229b78_17.lead = .yes ∧ frameMatches check_6f5108229b78_17 e = .yes ∧ e.excepted = .no ∧
      found check_6f5108229b78_17 e true = true ∧ found check_6f5108229b78_17 e false = false :=
  support_iff check_6f5108229b78_17 e
example : tests check_6f5108229b78_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第二十条（节选）　患者或者其家属要求送往其指定医疗机构的，医疗急救人员应当告知可能存在的风险。
明确要求的前件与履行记录
-/
def check_6f5108229b78_20 : Rule :=
  ⟨"患者或者其家属要求送往其指定医疗机构的，医疗急救人员", .condition, "应当告知可能存在的风险"⟩
theorem rule_6f5108229b78_20 (e : Evidence) :
    review check_6f5108229b78_20 e = .supports ↔ e.scope check_6f5108229b78_20.lead = .yes ∧
      e.subject check_6f5108229b78_20.lead = .yes ∧ frameMatches check_6f5108229b78_20 e = .yes ∧ e.excepted = .no ∧
      found check_6f5108229b78_20 e true = true ∧ found check_6f5108229b78_20 e false = false :=
  support_iff check_6f5108229b78_20 e
example : tests check_6f5108229b78_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第三十二条（节选）　人员密集场所、物业服务企业应当按照灭火和应急疏散预案实施消防演练，有针对性地培训员工在火灾或者灾害事故发生时组织、引导在场人员有序疏散的技能。
明确要求的主语或事项与履行记录
-/
def check_cf892b4be120_32 : Rule :=
  ⟨"人员密集场所、物业服务企业", .subject, "应当按照灭火和应急疏散预案实施消防演练，有针对性地培训员工在火灾或者灾害事故发生时组织、引导在场人员有序疏散的技能"⟩
theorem rule_cf892b4be120_32 (e : Evidence) :
    review check_cf892b4be120_32 e = .supports ↔ e.scope check_cf892b4be120_32.lead = .yes ∧
      e.subject check_cf892b4be120_32.lead = .yes ∧ frameMatches check_cf892b4be120_32 e = .yes ∧ e.excepted = .no ∧
      found check_cf892b4be120_32 e true = true ∧ found check_cf892b4be120_32 e false = false :=
  support_iff check_cf892b4be120_32 e
example : tests check_cf892b4be120_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第二十一条（节选）　情况紧急时，应当先行告知用户须采取的应急措施，并且立即派人到现场处理;
明确要求的办理场合与履行记录
-/
def check_2daf069caf0e_21 : Rule :=
  ⟨"情况紧急时，", .event, "应当先行告知用户须采取的应急措施，并且立即派人到现场处理"⟩
theorem rule_2daf069caf0e_21 (e : Evidence) :
    review check_2daf069caf0e_21 e = .supports ↔ e.scope check_2daf069caf0e_21.lead = .yes ∧
      e.subject check_2daf069caf0e_21.lead = .yes ∧ frameMatches check_2daf069caf0e_21 e = .yes ∧ e.excepted = .no ∧
      found check_2daf069caf0e_21 e true = true ∧ found check_2daf069caf0e_21 e false = false :=
  support_iff check_2daf069caf0e_21 e
example : tests check_2daf069caf0e_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第七条（节选）　社区戒毒康复人员的个人信息应当依法予以保密。
明确要求的主语或事项与履行记录
-/
def check_454554ce01c4_7 : Rule :=
  ⟨"社区戒毒康复人员的个人信息", .subject, "应当依法予以保密"⟩
theorem rule_454554ce01c4_7 (e : Evidence) :
    review check_454554ce01c4_7 e = .supports ↔ e.scope check_454554ce01c4_7.lead = .yes ∧
      e.subject check_454554ce01c4_7.lead = .yes ∧ frameMatches check_454554ce01c4_7 e = .yes ∧ e.excepted = .no ∧
      found check_454554ce01c4_7 e true = true ∧ found check_454554ce01c4_7 e false = false :=
  support_iff check_454554ce01c4_7 e
example : tests check_454554ce01c4_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第二十三条（节选）　公安机关对发现的吸毒人员，应当自行或者委托具有相应资质的戒毒医疗机构进行吸毒成瘾认定。
明确要求的主语或事项与履行记录
-/
def check_454554ce01c4_23 : Rule :=
  ⟨"公安机关对发现的吸毒人员，", .subject, "应当自行或者委托具有相应资质的戒毒医疗机构进行吸毒成瘾认定"⟩
theorem rule_454554ce01c4_23 (e : Evidence) :
    review check_454554ce01c4_23 e = .supports ↔ e.scope check_454554ce01c4_23.lead = .yes ∧
      e.subject check_454554ce01c4_23.lead = .yes ∧ frameMatches check_454554ce01c4_23 e = .yes ∧ e.excepted = .no ∧
      found check_454554ce01c4_23 e true = true ∧ found check_454554ce01c4_23 e false = false :=
  support_iff check_454554ce01c4_23 e
example : tests check_454554ce01c4_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
