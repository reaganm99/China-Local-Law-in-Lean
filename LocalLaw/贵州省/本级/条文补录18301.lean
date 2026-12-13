import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第二条（节选）　本省行政区域内从事农产品生产及其他与农产品质量安全相关活动的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_3e277fbdb6ae_2 : Rule :=
  ⟨"本省行政区域内从事农产品生产及其他与农产品质量安全相关活动的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_3e277fbdb6ae_2 (e : Evidence) :
    review check_3e277fbdb6ae_2 e = .supports ↔ e.scope check_3e277fbdb6ae_2.lead = .yes ∧
      e.subject check_3e277fbdb6ae_2.lead = .yes ∧ frameMatches check_3e277fbdb6ae_2 e = .yes ∧ e.excepted = .no ∧
      found check_3e277fbdb6ae_2 e true = true ∧ found check_3e277fbdb6ae_2 e false = false :=
  support_iff check_3e277fbdb6ae_2 e
example : tests check_3e277fbdb6ae_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
