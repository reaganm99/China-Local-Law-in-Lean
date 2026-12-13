import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第四条（节选）　凡有劳动能力的公民，都应当按照规定履行植树造林和其它城市绿化义务。
主语或事项与履行记录
-/
def check_f6ee7d367eff_4 : Rule :=
  ⟨"凡有劳动能力的公民，都", .subject, "应当按照规定履行植树造林和其它城市绿化义务"⟩
theorem rule_f6ee7d367eff_4 (e : Evidence) :
    review check_f6ee7d367eff_4 e = .supports ↔ e.scope check_f6ee7d367eff_4.lead = .yes ∧
      e.subject check_f6ee7d367eff_4.lead = .yes ∧ frameMatches check_f6ee7d367eff_4 e = .yes ∧ e.excepted = .no ∧
      found check_f6ee7d367eff_4 e true = true ∧ found check_f6ee7d367eff_4 e false = false :=
  support_iff check_f6ee7d367eff_4 e
example : tests check_f6ee7d367eff_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
