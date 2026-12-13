import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《曲靖市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e
原文节选
第五条（节选）　负有网格化服务管理职能的县（市、区）各部门及其派出机构工作人员应当按照县（市、区）、乡镇（街道）的统一安排担任网格员。
主语或事项与履行记录
-/
def check_618d67787c0f_5 : Rule :=
  ⟨"负有网格化服务管理职能的县（市、区）各部门及其派出机构工作人员", .subject, "应当按照县（市、区）、乡镇（街道）的统一安排担任网格员"⟩
theorem rule_618d67787c0f_5 (e : Evidence) :
    review check_618d67787c0f_5 e = .supports ↔ e.scope check_618d67787c0f_5.lead = .yes ∧
      e.subject check_618d67787c0f_5.lead = .yes ∧ frameMatches check_618d67787c0f_5 e = .yes ∧ e.excepted = .no ∧
      found check_618d67787c0f_5 e true = true ∧ found check_618d67787c0f_5 e false = false :=
  support_iff check_618d67787c0f_5 e
example : tests check_618d67787c0f_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第九条（节选）　相关行政主管部门法定的日常监管等行业管理职责，应当依法继续履行。
主语或事项与履行记录
-/
def check_41f9608dc501_9 : Rule :=
  ⟨"相关行政主管部门法定的日常监管等行业管理职责，", .subject, "应当依法继续履行"⟩
theorem rule_41f9608dc501_9 (e : Evidence) :
    review check_41f9608dc501_9 e = .supports ↔ e.scope check_41f9608dc501_9.lead = .yes ∧
      e.subject check_41f9608dc501_9.lead = .yes ∧ frameMatches check_41f9608dc501_9 e = .yes ∧ e.excepted = .no ∧
      found check_41f9608dc501_9 e true = true ∧ found check_41f9608dc501_9 e false = false :=
  support_iff check_41f9608dc501_9 e
example : tests check_41f9608dc501_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
