import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第三十四条（节选）　船舶从事油类作业、散装有毒液体货物作业和船舶垃圾的处理，应当按规定在相应的记录簿上如实记载操作情况。
明确要求的主语或事项与履行记录
-/
def check_0624062ffdf0_34 : Rule :=
  ⟨"船舶从事油类作业、散装有毒液体货物作业和船舶垃圾的处理，", .subject, "应当按规定在相应的记录簿上如实记载操作情况"⟩
theorem rule_0624062ffdf0_34 (e : Evidence) :
    review check_0624062ffdf0_34 e = .supports ↔ e.scope check_0624062ffdf0_34.lead = .yes ∧
      e.subject check_0624062ffdf0_34.lead = .yes ∧ frameMatches check_0624062ffdf0_34 e = .yes ∧ e.excepted = .no ∧
      found check_0624062ffdf0_34 e true = true ∧ found check_0624062ffdf0_34 e false = false :=
  support_iff check_0624062ffdf0_34 e
example : tests check_0624062ffdf0_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
