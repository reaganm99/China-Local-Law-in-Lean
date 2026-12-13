import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第三条（节选）　凡在风景区范围内从事有关活动的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_df2e58e35d50_3 : Rule :=
  ⟨"凡在风景区范围内从事有关活动的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_df2e58e35d50_3 (e : Evidence) :
    review check_df2e58e35d50_3 e = .supports ↔ e.scope check_df2e58e35d50_3.lead = .yes ∧
      e.subject check_df2e58e35d50_3.lead = .yes ∧ frameMatches check_df2e58e35d50_3 e = .yes ∧ e.excepted = .no ∧
      found check_df2e58e35d50_3 e true = true ∧ found check_df2e58e35d50_3 e false = false :=
  support_iff check_df2e58e35d50_3 e
example : tests check_df2e58e35d50_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
