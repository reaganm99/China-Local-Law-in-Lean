import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《松原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b77feb34a3f
原文节选
第十五条（节选）　商品经营者和服务提供者应当诚信经营，公平竞争，文明服务，履行法定和约定义务，保障消费者合法权益。
主语或事项与履行记录
-/
def check_6158e2e1cca6_15 : Rule :=
  ⟨"商品经营者和服务提供者", .subject, "应当诚信经营，公平竞争，文明服务，履行法定和约定义务，保障消费者合法权益"⟩
theorem rule_6158e2e1cca6_15 (e : Evidence) :
    review check_6158e2e1cca6_15 e = .supports ↔ e.scope check_6158e2e1cca6_15.lead = .yes ∧
      e.subject check_6158e2e1cca6_15.lead = .yes ∧ frameMatches check_6158e2e1cca6_15 e = .yes ∧ e.excepted = .no ∧
      found check_6158e2e1cca6_15 e true = true ∧ found check_6158e2e1cca6_15 e false = false :=
  support_iff check_6158e2e1cca6_15 e
example : tests check_6158e2e1cca6_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
