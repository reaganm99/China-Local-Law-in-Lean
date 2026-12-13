import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第二十二条（节选）　城市供水企业工作人员检查计量水表以及维修供水设施时，用户应当给予配合。
办理场合与履行记录
-/
def check_7c72b167ed04_22 : Rule :=
  ⟨"城市供水企业工作人员检查计量水表以及维修供水设施时，用户", .event, "应当给予配合"⟩
theorem rule_7c72b167ed04_22 (e : Evidence) :
    review check_7c72b167ed04_22 e = .supports ↔ e.scope check_7c72b167ed04_22.lead = .yes ∧
      e.subject check_7c72b167ed04_22.lead = .yes ∧ frameMatches check_7c72b167ed04_22 e = .yes ∧ e.excepted = .no ∧
      found check_7c72b167ed04_22 e true = true ∧ found check_7c72b167ed04_22 e false = false :=
  support_iff check_7c72b167ed04_22 e
example : tests check_7c72b167ed04_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第十五条（节选）　城市管理行政执法部门开展行政执法活动，应当使用统一格式的行政执法文书。
主语或事项与履行记录
-/
def check_081176c8c6fd_15 : Rule :=
  ⟨"城市管理行政执法部门开展行政执法活动，", .subject, "应当使用统一格式的行政执法文书"⟩
theorem rule_081176c8c6fd_15 (e : Evidence) :
    review check_081176c8c6fd_15 e = .supports ↔ e.scope check_081176c8c6fd_15.lead = .yes ∧
      e.subject check_081176c8c6fd_15.lead = .yes ∧ frameMatches check_081176c8c6fd_15 e = .yes ∧ e.excepted = .no ∧
      found check_081176c8c6fd_15 e true = true ∧ found check_081176c8c6fd_15 e false = false :=
  support_iff check_081176c8c6fd_15 e
example : tests check_081176c8c6fd_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第八条（节选）　新建、改建、扩建公园、广场、景观绿地等公共场所建设项目以及居民住宅区建设项目，应当按照规定配套建设相应的室外公共体育设施。
主语或事项与履行记录
-/
def check_c542d4b2f023_8 : Rule :=
  ⟨"新建、改建、扩建公园、广场、景观绿地等公共场所建设项目以及居民住宅区建设项目，", .subject, "应当按照规定配套建设相应的室外公共体育设施"⟩
theorem rule_c542d4b2f023_8 (e : Evidence) :
    review check_c542d4b2f023_8 e = .supports ↔ e.scope check_c542d4b2f023_8.lead = .yes ∧
      e.subject check_c542d4b2f023_8.lead = .yes ∧ frameMatches check_c542d4b2f023_8 e = .yes ∧ e.excepted = .no ∧
      found check_c542d4b2f023_8 e true = true ∧ found check_c542d4b2f023_8 e false = false :=
  support_iff check_c542d4b2f023_8 e
example : tests check_c542d4b2f023_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第十六条（节选）　开展纪念活动，应当队伍整齐、肃穆，仪表着装整洁规范，服从工作人员管理。
主语或事项与履行记录
-/
def check_a37af1cb31b6_16 : Rule :=
  ⟨"开展纪念活动，", .subject, "应当队伍整齐、肃穆，仪表着装整洁规范，服从工作人员管理"⟩
theorem rule_a37af1cb31b6_16 (e : Evidence) :
    review check_a37af1cb31b6_16 e = .supports ↔ e.scope check_a37af1cb31b6_16.lead = .yes ∧
      e.subject check_a37af1cb31b6_16.lead = .yes ∧ frameMatches check_a37af1cb31b6_16 e = .yes ∧ e.excepted = .no ∧
      found check_a37af1cb31b6_16 e true = true ∧ found check_a37af1cb31b6_16 e false = false :=
  support_iff check_a37af1cb31b6_16 e
example : tests check_a37af1cb31b6_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
