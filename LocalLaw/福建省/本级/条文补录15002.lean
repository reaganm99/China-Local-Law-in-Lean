import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第二十九条（节选）　恢复或者建设湿地，应当符合国家和本省有关湿地保护的标准和技术规范，采用自然方法或者环保的材料和工艺，维护湿地生态功能。
主语或事项与履行记录
-/
def check_34bc449f8e32_29 : Rule :=
  ⟨"恢复或者建设湿地，", .subject, "应当符合国家和本省有关湿地保护的标准和技术规范，采用自然方法或者环保的材料和工艺，维护湿地生态功能"⟩
theorem rule_34bc449f8e32_29 (e : Evidence) :
    review check_34bc449f8e32_29 e = .supports ↔ e.scope check_34bc449f8e32_29.lead = .yes ∧
      e.subject check_34bc449f8e32_29.lead = .yes ∧ frameMatches check_34bc449f8e32_29 e = .yes ∧ e.excepted = .no ∧
      found check_34bc449f8e32_29 e true = true ∧ found check_34bc449f8e32_29 e false = false :=
  support_iff check_34bc449f8e32_29 e
example : tests check_34bc449f8e32_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
