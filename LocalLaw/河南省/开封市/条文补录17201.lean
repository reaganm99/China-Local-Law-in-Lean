import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第二十八条（节选）　政务服务和金融、医疗、供水、供电、供热、燃气、有线电视、电信、邮政、快递等各类服务行业的智能化服务应当兼顾老年人需求，保留人工服务、现金支付等传统服务方式，配备方便老年人使用的工具设备。
明确要求的主语或事项与履行记录
-/
def check_31f37b2dcf2a_28 : Rule :=
  ⟨"政务服务和金融、医疗、供水、供电、供热、燃气、有线电视、电信、邮政、快递等各类服务行业的智能化服务", .subject, "应当兼顾老年人需求，保留人工服务、现金支付等传统服务方式，配备方便老年人使用的工具设备"⟩
theorem rule_31f37b2dcf2a_28 (e : Evidence) :
    review check_31f37b2dcf2a_28 e = .supports ↔ e.scope check_31f37b2dcf2a_28.lead = .yes ∧
      e.subject check_31f37b2dcf2a_28.lead = .yes ∧ frameMatches check_31f37b2dcf2a_28 e = .yes ∧ e.excepted = .no ∧
      found check_31f37b2dcf2a_28 e true = true ∧ found check_31f37b2dcf2a_28 e false = false :=
  support_iff check_31f37b2dcf2a_28 e
example : tests check_31f37b2dcf2a_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
