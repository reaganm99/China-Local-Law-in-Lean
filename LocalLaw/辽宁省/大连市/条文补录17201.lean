import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第十九条（节选）　必要时，应当组织人员进行现场指导和协调，引导医患双方通过合法途径解决纠纷；
明确要求的办理场合与履行记录
-/
def check_f52d7f10f5c5_19 : Rule :=
  ⟨"必要时，", .event, "应当组织人员进行现场指导和协调，引导医患双方通过合法途径解决纠纷"⟩
theorem rule_f52d7f10f5c5_19 (e : Evidence) :
    review check_f52d7f10f5c5_19 e = .supports ↔ e.scope check_f52d7f10f5c5_19.lead = .yes ∧
      e.subject check_f52d7f10f5c5_19.lead = .yes ∧ frameMatches check_f52d7f10f5c5_19 e = .yes ∧ e.excepted = .no ∧
      found check_f52d7f10f5c5_19 e true = true ∧ found check_f52d7f10f5c5_19 e false = false :=
  support_iff check_f52d7f10f5c5_19 e
example : tests check_f52d7f10f5c5_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
