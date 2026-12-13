import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第十八条（节选）　开发和经营旅游景区（点），应当保护当地居民的合法权益。
主语或事项与履行记录
-/
def check_00a1e21648f1_18 : Rule :=
  ⟨"开发和经营旅游景区（点），", .subject, "应当保护当地居民的合法权益"⟩
theorem rule_00a1e21648f1_18 (e : Evidence) :
    review check_00a1e21648f1_18 e = .supports ↔ e.scope check_00a1e21648f1_18.lead = .yes ∧
      e.subject check_00a1e21648f1_18.lead = .yes ∧ frameMatches check_00a1e21648f1_18 e = .yes ∧ e.excepted = .no ∧
      found check_00a1e21648f1_18 e true = true ∧ found check_00a1e21648f1_18 e false = false :=
  support_iff check_00a1e21648f1_18 e
example : tests check_00a1e21648f1_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第十条（节选）　供水单位从事生产或者供应活动，应当依法取得卫生许可证。
主语或事项与履行记录
-/
def check_793aa82f8cb6_10 : Rule :=
  ⟨"供水单位从事生产或者供应活动，", .subject, "应当依法取得卫生许可证"⟩
theorem rule_793aa82f8cb6_10 (e : Evidence) :
    review check_793aa82f8cb6_10 e = .supports ↔ e.scope check_793aa82f8cb6_10.lead = .yes ∧
      e.subject check_793aa82f8cb6_10.lead = .yes ∧ frameMatches check_793aa82f8cb6_10 e = .yes ∧ e.excepted = .no ∧
      found check_793aa82f8cb6_10 e true = true ∧ found check_793aa82f8cb6_10 e false = false :=
  support_iff check_793aa82f8cb6_10 e
example : tests check_793aa82f8cb6_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
