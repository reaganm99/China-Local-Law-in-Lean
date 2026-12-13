import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第十六条（节选）　装载有毒有害物质的车辆和船舶通过饮用水水源保护区应当采取防溢、防漏、防渗措施。
明确要求的主语或事项与履行记录
-/
def check_ce9b5e1b2b82_16 : Rule :=
  ⟨"装载有毒有害物质的车辆和船舶通过饮用水水源保护区", .subject, "应当采取防溢、防漏、防渗措施"⟩
theorem rule_ce9b5e1b2b82_16 (e : Evidence) :
    review check_ce9b5e1b2b82_16 e = .supports ↔ e.scope check_ce9b5e1b2b82_16.lead = .yes ∧
      e.subject check_ce9b5e1b2b82_16.lead = .yes ∧ frameMatches check_ce9b5e1b2b82_16 e = .yes ∧ e.excepted = .no ∧
      found check_ce9b5e1b2b82_16 e true = true ∧ found check_ce9b5e1b2b82_16 e false = false :=
  support_iff check_ce9b5e1b2b82_16 e
example : tests check_ce9b5e1b2b82_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
