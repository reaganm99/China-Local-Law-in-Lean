import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第十四条（节选）　岩溶泉域保护范围内取用地下水、地表水，应当按照权限向行政审批部门提出申请，依法办理取水许可。
主语或事项与履行记录
-/
def check_d0f08edf5771_14 : Rule :=
  ⟨"岩溶泉域保护范围内取用地下水、地表水，", .subject, "应当按照权限向行政审批部门提出申请，依法办理取水许可"⟩
theorem rule_d0f08edf5771_14 (e : Evidence) :
    review check_d0f08edf5771_14 e = .supports ↔ e.scope check_d0f08edf5771_14.lead = .yes ∧
      e.subject check_d0f08edf5771_14.lead = .yes ∧ frameMatches check_d0f08edf5771_14 e = .yes ∧ e.excepted = .no ∧
      found check_d0f08edf5771_14 e true = true ∧ found check_d0f08edf5771_14 e false = false :=
  support_iff check_d0f08edf5771_14 e
example : tests check_d0f08edf5771_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
