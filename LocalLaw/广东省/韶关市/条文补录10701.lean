import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第五条（节选）　制定地方性法规应当丰富立法形式，突出地方特色，具有针对性和可执行性。
主语或事项与履行记录
-/
def check_a8ca1805338b_5 : Rule :=
  ⟨"制定地方性法规", .subject, "应当丰富立法形式，突出地方特色，具有针对性和可执行性"⟩
theorem rule_a8ca1805338b_5 (e : Evidence) :
    review check_a8ca1805338b_5 e = .supports ↔ e.scope check_a8ca1805338b_5.lead = .yes ∧
      e.subject check_a8ca1805338b_5.lead = .yes ∧ frameMatches check_a8ca1805338b_5 e = .yes ∧ e.excepted = .no ∧
      found check_a8ca1805338b_5 e true = true ∧ found check_a8ca1805338b_5 e false = false :=
  support_iff check_a8ca1805338b_5 e
example : tests check_a8ca1805338b_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
