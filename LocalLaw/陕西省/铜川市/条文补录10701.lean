import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第八条（节选）　本市特别重大事项或者法律规定由市人民代表大会制定地方性法规的事项，应当由市人民代表大会制定。
主语或事项与履行记录
-/
def check_75f8636c416e_8 : Rule :=
  ⟨"本市特别重大事项或者法律规定由市人民代表大会制定地方性法规的事项，", .subject, "应当由市人民代表大会制定"⟩
theorem rule_75f8636c416e_8 (e : Evidence) :
    review check_75f8636c416e_8 e = .supports ↔ e.scope check_75f8636c416e_8.lead = .yes ∧
      e.subject check_75f8636c416e_8.lead = .yes ∧ frameMatches check_75f8636c416e_8 e = .yes ∧ e.excepted = .no ∧
      found check_75f8636c416e_8 e true = true ∧ found check_75f8636c416e_8 e false = false :=
  support_iff check_75f8636c416e_8 e
example : tests check_75f8636c416e_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第八条（节选）　市、县（区）人民政府应当对具有较高历史、艺术、科学价值，且面临失传风险的耀州窑陶瓷文化资源，采取必要措施，加强支持和保护。
主语或事项与履行记录
-/
def check_5f837c21fe33_8 : Rule :=
  ⟨"市、县（区）人民政府", .subject, "应当对具有较高历史、艺术、科学价值，且面临失传风险的耀州窑陶瓷文化资源，采取必要措施，加强支持和保护"⟩
theorem rule_5f837c21fe33_8 (e : Evidence) :
    review check_5f837c21fe33_8 e = .supports ↔ e.scope check_5f837c21fe33_8.lead = .yes ∧
      e.subject check_5f837c21fe33_8.lead = .yes ∧ frameMatches check_5f837c21fe33_8 e = .yes ∧ e.excepted = .no ∧
      found check_5f837c21fe33_8 e true = true ∧ found check_5f837c21fe33_8 e false = false :=
  support_iff check_5f837c21fe33_8 e
example : tests check_5f837c21fe33_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
