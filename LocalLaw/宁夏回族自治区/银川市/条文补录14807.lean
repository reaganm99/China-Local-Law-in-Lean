import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第三十六条（节选）　在物业管理区域内，业主大会、业主委员会应当积极配合社区居（村）民委员会依法履行自治管理职责，支持社区居（村）民委员会开展工作，在物业管理职责范围内接受其指导和监督。
主语或事项与履行记录
-/
def check_c722dd296872_36 : Rule :=
  ⟨"在物业管理区域内，业主大会、业主委员会", .subject, "应当积极配合社区居（村）民委员会依法履行自治管理职责，支持社区居（村）民委员会开展工作，在物业管理职责范围内接受其指导和监督"⟩
theorem rule_c722dd296872_36 (e : Evidence) :
    review check_c722dd296872_36 e = .supports ↔ e.scope check_c722dd296872_36.lead = .yes ∧
      e.subject check_c722dd296872_36.lead = .yes ∧ frameMatches check_c722dd296872_36 e = .yes ∧ e.excepted = .no ∧
      found check_c722dd296872_36 e true = true ∧ found check_c722dd296872_36 e false = false :=
  support_iff check_c722dd296872_36 e
example : tests check_c722dd296872_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
