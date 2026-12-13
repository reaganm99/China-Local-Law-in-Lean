import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第三条（节选）　城市更新应当坚持以人民为中心，践行人民城市理念，遵循规划引领、体检先行，全域推进、有机更新，政府统筹、多元参与，科技赋能、保护传承的原则。
主语或事项与履行记录
-/
def check_3c89a3d34a41_3 : Rule :=
  ⟨"城市更新", .subject, "应当坚持以人民为中心，践行人民城市理念，遵循规划引领、体检先行，全域推进、有机更新，政府统筹、多元参与，科技赋能、保护传承的原则"⟩
theorem rule_3c89a3d34a41_3 (e : Evidence) :
    review check_3c89a3d34a41_3 e = .supports ↔ e.scope check_3c89a3d34a41_3.lead = .yes ∧
      e.subject check_3c89a3d34a41_3.lead = .yes ∧ frameMatches check_3c89a3d34a41_3 e = .yes ∧ e.excepted = .no ∧
      found check_3c89a3d34a41_3 e true = true ∧ found check_3c89a3d34a41_3 e false = false :=
  support_iff check_3c89a3d34a41_3 e
example : tests check_3c89a3d34a41_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第九条（节选）　市、县（区）住房和城乡建设部门应当一体推进城市体检和城市更新，开展城市体检评估，形成城市体检报告，作为编制城市更新专项规划和年度实施计划的依据。
主语或事项与履行记录
-/
def check_3c89a3d34a41_9 : Rule :=
  ⟨"市、县（区）住房和城乡建设部门", .subject, "应当一体推进城市体检和城市更新，开展城市体检评估，形成城市体检报告，作为编制城市更新专项规划和年度实施计划的依据"⟩
theorem rule_3c89a3d34a41_9 (e : Evidence) :
    review check_3c89a3d34a41_9 e = .supports ↔ e.scope check_3c89a3d34a41_9.lead = .yes ∧
      e.subject check_3c89a3d34a41_9.lead = .yes ∧ frameMatches check_3c89a3d34a41_9 e = .yes ∧ e.excepted = .no ∧
      found check_3c89a3d34a41_9 e true = true ∧ found check_3c89a3d34a41_9 e false = false :=
  support_iff check_3c89a3d34a41_9 e
example : tests check_3c89a3d34a41_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
