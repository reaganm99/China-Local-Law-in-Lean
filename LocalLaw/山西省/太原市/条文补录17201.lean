import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第十九条（节选）　跨省、自治区、直辖市引进的种用、乳用动物到达目的地后，应当在隔离场或者饲养场内的隔离舍进行隔离观察，大中型种用、乳用动物隔离期为四十五天，小型种用、乳用动物隔离期为三十天。
明确要求的办理场合与履行记录
-/
def check_6db6170ec30e_19 : Rule :=
  ⟨"跨省、自治区、直辖市引进的种用、乳用动物到达目的地后，", .event, "应当在隔离场或者饲养场内的隔离舍进行隔离观察，大中型种用、乳用动物隔离期为四十五天，小型种用、乳用动物隔离期为三十天"⟩
theorem rule_6db6170ec30e_19 (e : Evidence) :
    review check_6db6170ec30e_19 e = .supports ↔ e.scope check_6db6170ec30e_19.lead = .yes ∧
      e.subject check_6db6170ec30e_19.lead = .yes ∧ frameMatches check_6db6170ec30e_19 e = .yes ∧ e.excepted = .no ∧
      found check_6db6170ec30e_19 e true = true ∧ found check_6db6170ec30e_19 e false = false :=
  support_iff check_6db6170ec30e_19 e
example : tests check_6db6170ec30e_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第三条（节选）　医疗急救服务应当遵循以人民为中心、生命至上的理念，坚持统一调度、救急就近、合理施救的原则。
明确要求的主语或事项与履行记录
-/
def check_02613bc8e383_3 : Rule :=
  ⟨"医疗急救服务", .subject, "应当遵循以人民为中心、生命至上的理念，坚持统一调度、救急就近、合理施救的原则"⟩
theorem rule_02613bc8e383_3 (e : Evidence) :
    review check_02613bc8e383_3 e = .supports ↔ e.scope check_02613bc8e383_3.lead = .yes ∧
      e.subject check_02613bc8e383_3.lead = .yes ∧ frameMatches check_02613bc8e383_3 e = .yes ∧ e.excepted = .no ∧
      found check_02613bc8e383_3 e true = true ∧ found check_02613bc8e383_3 e false = false :=
  support_iff check_02613bc8e383_3 e
example : tests check_02613bc8e383_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第十条（节选）　市、县（市、区）人民政府应当推动多方位、立体化医疗急救体系建设。
明确要求的主语或事项与履行记录
-/
def check_02613bc8e383_10 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当推动多方位、立体化医疗急救体系建设"⟩
theorem rule_02613bc8e383_10 (e : Evidence) :
    review check_02613bc8e383_10 e = .supports ↔ e.scope check_02613bc8e383_10.lead = .yes ∧
      e.subject check_02613bc8e383_10.lead = .yes ∧ frameMatches check_02613bc8e383_10 e = .yes ∧ e.excepted = .no ∧
      found check_02613bc8e383_10 e true = true ∧ found check_02613bc8e383_10 e false = false :=
  support_iff check_02613bc8e383_10 e
example : tests check_02613bc8e383_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第二十九条（节选）　每辆救护车应当配备医师、护士、驾驶员、担架员等急救人员，配带相应的急救药品和设备设施。
明确要求的主语或事项与履行记录
-/
def check_02613bc8e383_29 : Rule :=
  ⟨"每辆救护车", .subject, "应当配备医师、护士、驾驶员、担架员等急救人员，配带相应的急救药品和设备设施"⟩
theorem rule_02613bc8e383_29 (e : Evidence) :
    review check_02613bc8e383_29 e = .supports ↔ e.scope check_02613bc8e383_29.lead = .yes ∧
      e.subject check_02613bc8e383_29.lead = .yes ∧ frameMatches check_02613bc8e383_29 e = .yes ∧ e.excepted = .no ∧
      found check_02613bc8e383_29 e true = true ∧ found check_02613bc8e383_29 e false = false :=
  support_iff check_02613bc8e383_29 e
example : tests check_02613bc8e383_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第四十条（节选）　机动车、非机动车驾驶人在行驶中遇有执行医疗急救任务的救护车，应当采取让行、停车、减速等方式主动避让。
明确要求的主语或事项与履行记录
-/
def check_02613bc8e383_40 : Rule :=
  ⟨"机动车、非机动车驾驶人在行驶中遇有执行医疗急救任务的救护车，", .subject, "应当采取让行、停车、减速等方式主动避让"⟩
theorem rule_02613bc8e383_40 (e : Evidence) :
    review check_02613bc8e383_40 e = .supports ↔ e.scope check_02613bc8e383_40.lead = .yes ∧
      e.subject check_02613bc8e383_40.lead = .yes ∧ frameMatches check_02613bc8e383_40 e = .yes ∧ e.excepted = .no ∧
      found check_02613bc8e383_40 e true = true ∧ found check_02613bc8e383_40 e false = false :=
  support_iff check_02613bc8e383_40 e
example : tests check_02613bc8e383_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第四十三条（节选）　给献血者健康造成损害的，应当依法赔偿，对相关责任人员，依法给予处分；
明确要求的前件与履行记录
-/
def check_0d1e46b165a9_43 : Rule :=
  ⟨"给献血者健康造成损害的，", .condition, "应当依法赔偿，对相关责任人员，依法给予处分"⟩
theorem rule_0d1e46b165a9_43 (e : Evidence) :
    review check_0d1e46b165a9_43 e = .supports ↔ e.scope check_0d1e46b165a9_43.lead = .yes ∧
      e.subject check_0d1e46b165a9_43.lead = .yes ∧ frameMatches check_0d1e46b165a9_43 e = .yes ∧ e.excepted = .no ∧
      found check_0d1e46b165a9_43 e true = true ∧ found check_0d1e46b165a9_43 e false = false :=
  support_iff check_0d1e46b165a9_43 e
example : tests check_0d1e46b165a9_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第三十二条（节选）　10.驾驶载货机动车时应当防止货物脱落、泄漏、遗撒；
明确要求的办理场合与履行记录
-/
def check_58a46af76686_32 : Rule :=
  ⟨"10.驾驶载货机动车时", .event, "应当防止货物脱落、泄漏、遗撒"⟩
theorem rule_58a46af76686_32 (e : Evidence) :
    review check_58a46af76686_32 e = .supports ↔ e.scope check_58a46af76686_32.lead = .yes ∧
      e.subject check_58a46af76686_32.lead = .yes ∧ frameMatches check_58a46af76686_32 e = .yes ∧ e.excepted = .no ∧
      found check_58a46af76686_32 e true = true ∧ found check_58a46af76686_32 e false = false :=
  support_iff check_58a46af76686_32 e
example : tests check_58a46af76686_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
