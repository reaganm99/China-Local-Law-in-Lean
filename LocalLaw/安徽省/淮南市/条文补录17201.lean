import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第二十二条（节选）　淮南牛肉汤餐饮门店、摊点生产经营应当符合与其生产经营规模、条件相适应的食品安全要求，保证所生产经营的食品卫生、无毒、无害。
明确要求的主语或事项与履行记录
-/
def check_ee3e9f77467a_22 : Rule :=
  ⟨"淮南牛肉汤餐饮门店、摊点生产经营", .subject, "应当符合与其生产经营规模、条件相适应的食品安全要求，保证所生产经营的食品卫生、无毒、无害"⟩
theorem rule_ee3e9f77467a_22 (e : Evidence) :
    review check_ee3e9f77467a_22 e = .supports ↔ e.scope check_ee3e9f77467a_22.lead = .yes ∧
      e.subject check_ee3e9f77467a_22.lead = .yes ∧ frameMatches check_ee3e9f77467a_22 e = .yes ∧ e.excepted = .no ∧
      found check_ee3e9f77467a_22 e true = true ∧ found check_ee3e9f77467a_22 e false = false :=
  support_iff check_ee3e9f77467a_22 e
example : tests check_ee3e9f77467a_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第二十一条（节选）　道路交通安全设施供电应当纳入城市供电公网。
明确要求的主语或事项与履行记录
-/
def check_1310f342a142_21 : Rule :=
  ⟨"道路交通安全设施供电", .subject, "应当纳入城市供电公网"⟩
theorem rule_1310f342a142_21 (e : Evidence) :
    review check_1310f342a142_21 e = .supports ↔ e.scope check_1310f342a142_21.lead = .yes ∧
      e.subject check_1310f342a142_21.lead = .yes ∧ frameMatches check_1310f342a142_21 e = .yes ∧ e.excepted = .no ∧
      found check_1310f342a142_21 e true = true ∧ found check_1310f342a142_21 e false = false :=
  support_iff check_1310f342a142_21 e
example : tests check_1310f342a142_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
