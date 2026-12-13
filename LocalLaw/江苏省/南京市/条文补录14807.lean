import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第四十四条（节选）　物业管理区域内规划用于停放汽车的车位、车库，应当优先满足本区域内业主的停车需要。
主语或事项与履行记录
-/
def check_d8a6dd6de064_44 : Rule :=
  ⟨"物业管理区域内规划用于停放汽车的车位、车库，", .subject, "应当优先满足本区域内业主的停车需要"⟩
theorem rule_d8a6dd6de064_44 (e : Evidence) :
    review check_d8a6dd6de064_44 e = .supports ↔ e.scope check_d8a6dd6de064_44.lead = .yes ∧
      e.subject check_d8a6dd6de064_44.lead = .yes ∧ frameMatches check_d8a6dd6de064_44 e = .yes ∧ e.excepted = .no ∧
      found check_d8a6dd6de064_44 e true = true ∧ found check_d8a6dd6de064_44 e false = false :=
  support_iff check_d8a6dd6de064_44 e
example : tests check_d8a6dd6de064_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
