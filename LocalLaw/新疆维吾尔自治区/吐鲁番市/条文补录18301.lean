import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第二十二条（节选）　出口的葡萄干应符合出口国家（地区）的标准或者达到合同约定的标准。
单字义务词与主语或事项与履行记录
-/
def check_c22d4a6dd07b_22 : Rule :=
  ⟨"出口的葡萄干", .subject, "应符合出口国家（地区）的标准或者达到合同约定的标准"⟩
theorem rule_c22d4a6dd07b_22 (e : Evidence) :
    review check_c22d4a6dd07b_22 e = .supports ↔ e.scope check_c22d4a6dd07b_22.lead = .yes ∧
      e.subject check_c22d4a6dd07b_22.lead = .yes ∧ frameMatches check_c22d4a6dd07b_22 e = .yes ∧ e.excepted = .no ∧
      found check_c22d4a6dd07b_22 e true = true ∧ found check_c22d4a6dd07b_22 e false = false :=
  support_iff check_c22d4a6dd07b_22 e
example : tests check_c22d4a6dd07b_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
