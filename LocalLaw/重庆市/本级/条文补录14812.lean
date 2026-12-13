import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第十一条（节选）　河道管理范围内拦水、蓄水工程，应当按照经批准的调度方案运行，保证河道合理生态流量，保护河道生态环境。
主语或事项与履行记录
-/
def check_d67616795869_11 : Rule :=
  ⟨"河道管理范围内拦水、蓄水工程，", .subject, "应当按照经批准的调度方案运行，保证河道合理生态流量，保护河道生态环境"⟩
theorem rule_d67616795869_11 (e : Evidence) :
    review check_d67616795869_11 e = .supports ↔ e.scope check_d67616795869_11.lead = .yes ∧
      e.subject check_d67616795869_11.lead = .yes ∧ frameMatches check_d67616795869_11 e = .yes ∧ e.excepted = .no ∧
      found check_d67616795869_11 e true = true ∧ found check_d67616795869_11 e false = false :=
  support_iff check_d67616795869_11 e
example : tests check_d67616795869_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
