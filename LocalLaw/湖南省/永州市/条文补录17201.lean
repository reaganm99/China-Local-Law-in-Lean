import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第十五条（节选）　经营活禽及活禽加工宰杀的市场，应当遵守存放区、宰杀区、售卖区相隔离、定期休市的相关规定。
明确要求的主语或事项与履行记录
-/
def check_24c5a6cae68f_15 : Rule :=
  ⟨"经营活禽及活禽加工宰杀的市场，", .subject, "应当遵守存放区、宰杀区、售卖区相隔离、定期休市的相关规定"⟩
theorem rule_24c5a6cae68f_15 (e : Evidence) :
    review check_24c5a6cae68f_15 e = .supports ↔ e.scope check_24c5a6cae68f_15.lead = .yes ∧
      e.subject check_24c5a6cae68f_15.lead = .yes ∧ frameMatches check_24c5a6cae68f_15 e = .yes ∧ e.excepted = .no ∧
      found check_24c5a6cae68f_15 e true = true ∧ found check_24c5a6cae68f_15 e false = false :=
  support_iff check_24c5a6cae68f_15 e
example : tests check_24c5a6cae68f_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
