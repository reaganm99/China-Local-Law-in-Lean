import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加大现代农业科技投入，搭建新品种新技术试验示范基地，加强科技特派员队伍建设。
明确要求的主语或事项与履行记录
-/
def check_736701d5a470_24 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当加大现代农业科技投入，搭建新品种新技术试验示范基地，加强科技特派员队伍建设"⟩
theorem rule_736701d5a470_24 (e : Evidence) :
    review check_736701d5a470_24 e = .supports ↔ e.scope check_736701d5a470_24.lead = .yes ∧
      e.subject check_736701d5a470_24.lead = .yes ∧ frameMatches check_736701d5a470_24 e = .yes ∧ e.excepted = .no ∧
      found check_736701d5a470_24 e true = true ∧ found check_736701d5a470_24 e false = false :=
  support_iff check_736701d5a470_24 e
example : tests check_736701d5a470_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
