import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第二条（节选）　本市行政区域内的文物保护管理工作均须遵守本办法。
单字义务词与主语或事项与履行记录
-/
def check_c63d367dcba8_2 : Rule :=
  ⟨"本市行政区域内的文物保护管理工作均", .subject, "须遵守本办法"⟩
theorem rule_c63d367dcba8_2 (e : Evidence) :
    review check_c63d367dcba8_2 e = .supports ↔ e.scope check_c63d367dcba8_2.lead = .yes ∧
      e.subject check_c63d367dcba8_2.lead = .yes ∧ frameMatches check_c63d367dcba8_2 e = .yes ∧ e.excepted = .no ∧
      found check_c63d367dcba8_2 e true = true ∧ found check_c63d367dcba8_2 e false = false :=
  support_iff check_c63d367dcba8_2 e
example : tests check_c63d367dcba8_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
