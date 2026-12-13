import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《青岛市应缴公物处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181
原文节选
第七条（节选）　按上列规定核准处理的应缴公物，有关部门和单位应当开列清单，随缴库凭证存档备查。
主语或事项与履行记录
-/
def check_d24206c59446_7 : Rule :=
  ⟨"按上列规定核准处理的应缴公物，有关部门和单位", .subject, "应当开列清单，随缴库凭证存档备查"⟩
theorem rule_d24206c59446_7 (e : Evidence) :
    review check_d24206c59446_7 e = .supports ↔ e.scope check_d24206c59446_7.lead = .yes ∧
      e.subject check_d24206c59446_7.lead = .yes ∧ frameMatches check_d24206c59446_7 e = .yes ∧ e.excepted = .no ∧
      found check_d24206c59446_7 e true = true ∧ found check_d24206c59446_7 e false = false :=
  support_iff check_d24206c59446_7 e
example : tests check_d24206c59446_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
