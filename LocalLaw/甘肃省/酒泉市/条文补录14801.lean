import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第十八条（节选）　公园、广场等大规模的园林绿化工程施工，应当采取本条例第十三条规定的相应扬尘污染防治措施。
主语或事项与履行记录
-/
def check_7b82deb6ddfb_18 : Rule :=
  ⟨"公园、广场等大规模的园林绿化工程施工，", .subject, "应当采取本条例第十三条规定的相应扬尘污染防治措施"⟩
theorem rule_7b82deb6ddfb_18 (e : Evidence) :
    review check_7b82deb6ddfb_18 e = .supports ↔ e.scope check_7b82deb6ddfb_18.lead = .yes ∧
      e.subject check_7b82deb6ddfb_18.lead = .yes ∧ frameMatches check_7b82deb6ddfb_18 e = .yes ∧ e.excepted = .no ∧
      found check_7b82deb6ddfb_18 e true = true ∧ found check_7b82deb6ddfb_18 e false = false :=
  support_iff check_7b82deb6ddfb_18 e
example : tests check_7b82deb6ddfb_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
