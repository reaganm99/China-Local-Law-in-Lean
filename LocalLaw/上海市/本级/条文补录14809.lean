import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第二十条（节选）　网络接入单位、服务单位及上网服务场所应当依法履行安全管理责任。
主语或事项与履行记录
-/
def check_b665fd80fd95_20 : Rule :=
  ⟨"网络接入单位、服务单位及上网服务场所", .subject, "应当依法履行安全管理责任"⟩
theorem rule_b665fd80fd95_20 (e : Evidence) :
    review check_b665fd80fd95_20 e = .supports ↔ e.scope check_b665fd80fd95_20.lead = .yes ∧
      e.subject check_b665fd80fd95_20.lead = .yes ∧ frameMatches check_b665fd80fd95_20 e = .yes ∧ e.excepted = .no ∧
      found check_b665fd80fd95_20 e true = true ∧ found check_b665fd80fd95_20 e false = false :=
  support_iff check_b665fd80fd95_20 e
example : tests check_b665fd80fd95_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
