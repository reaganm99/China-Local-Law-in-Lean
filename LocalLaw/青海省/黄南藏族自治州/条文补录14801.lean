import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第二十条（节选）　举办文娱、体育等大型群众性活动，应当遵循安全第一、预防为主的方针，坚持承办者负责、政府监管的原则。
主语或事项与履行记录
-/
def check_f6c8d4063a37_20 : Rule :=
  ⟨"举办文娱、体育等大型群众性活动，", .subject, "应当遵循安全第一、预防为主的方针，坚持承办者负责、政府监管的原则"⟩
theorem rule_f6c8d4063a37_20 (e : Evidence) :
    review check_f6c8d4063a37_20 e = .supports ↔ e.scope check_f6c8d4063a37_20.lead = .yes ∧
      e.subject check_f6c8d4063a37_20.lead = .yes ∧ frameMatches check_f6c8d4063a37_20 e = .yes ∧ e.excepted = .no ∧
      found check_f6c8d4063a37_20 e true = true ∧ found check_f6c8d4063a37_20 e false = false :=
  support_iff check_f6c8d4063a37_20 e
example : tests check_f6c8d4063a37_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
