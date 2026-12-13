import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第十五条（节选）　携带犬只出户应当佩戴犬牌并采取系犬绳（链）牵引等安全措施，即时清除犬只粪便。
明确要求的主语或事项与履行记录
-/
def check_fadb820f5d6d_15 : Rule :=
  ⟨"携带犬只出户", .subject, "应当佩戴犬牌并采取系犬绳（链）牵引等安全措施，即时清除犬只粪便"⟩
theorem rule_fadb820f5d6d_15 (e : Evidence) :
    review check_fadb820f5d6d_15 e = .supports ↔ e.scope check_fadb820f5d6d_15.lead = .yes ∧
      e.subject check_fadb820f5d6d_15.lead = .yes ∧ frameMatches check_fadb820f5d6d_15 e = .yes ∧ e.excepted = .no ∧
      found check_fadb820f5d6d_15 e true = true ∧ found check_fadb820f5d6d_15 e false = false :=
  support_iff check_fadb820f5d6d_15 e
example : tests check_fadb820f5d6d_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
