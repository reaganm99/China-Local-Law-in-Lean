import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第六条（节选）　城市绿化应当符合海绵城市有关建设要求，因地制宜推广海绵型公园和绿地，增强公园和绿地系统的城市海绵体功能。
主语或事项与履行记录
-/
def check_de93a6ce8d7a_6 : Rule :=
  ⟨"城市绿化", .subject, "应当符合海绵城市有关建设要求，因地制宜推广海绵型公园和绿地，增强公园和绿地系统的城市海绵体功能"⟩
theorem rule_de93a6ce8d7a_6 (e : Evidence) :
    review check_de93a6ce8d7a_6 e = .supports ↔ e.scope check_de93a6ce8d7a_6.lead = .yes ∧
      e.subject check_de93a6ce8d7a_6.lead = .yes ∧ frameMatches check_de93a6ce8d7a_6 e = .yes ∧ e.excepted = .no ∧
      found check_de93a6ce8d7a_6 e true = true ∧ found check_de93a6ce8d7a_6 e false = false :=
  support_iff check_de93a6ce8d7a_6 e
example : tests check_de93a6ce8d7a_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
