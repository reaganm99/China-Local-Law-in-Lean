import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第九条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，增强立法的系统性、整体性、协同性、时效性，发挥地方性法规的实施性、补充性、探索性作用。
并列措施记录核对
-/
def check_7b2fa61a8f39_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，增强立法的系统性、整体性、协同性、时效性，发挥地方性法规的实施性、补充性、探索性作用。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_7b2fa61a8f39_9 (e : Evidence) :
    review check_7b2fa61a8f39_9 e = .recorded ↔ e.scope check_7b2fa61a8f39_9.passage = .yes ∧ e.sameCase = .yes ∧
      check_7b2fa61a8f39_9.items ≠ [] ∧ (∀ x ∈ check_7b2fa61a8f39_9.items, e.item x = .yes) ∧
      relationFact check_7b2fa61a8f39_9 e = .yes :=
  recorded_iff check_7b2fa61a8f39_9 e
example : tests check_7b2fa61a8f39_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第三条（节选）　坚持生态优先、绿色发展、创新驱动、共治共享的原则，严守生态保护红线，严格实行生态空间管控，将太湖生态岛建设成为低碳、美丽、富裕、文明、和谐的生态示范岛。
并列工作原则逐项记录
-/
def check_a43f45a88a07_3 : Rule :=
  ⟨"坚持生态优先、绿色发展、创新驱动、共治共享的原则，严守生态保护红线，严格实行生态空间管控，将太湖生态岛建设成为低碳、美丽、富裕、文明、和谐的生态示范岛。", ["生态优先", "绿色发展", "创新驱动", "共治共享"], .plain⟩
theorem rule_a43f45a88a07_3 (e : Evidence) :
    review check_a43f45a88a07_3 e = .recorded ↔ e.scope check_a43f45a88a07_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_a43f45a88a07_3.items ≠ [] ∧ (∀ x ∈ check_a43f45a88a07_3.items, e.item x = .yes) ∧
      relationFact check_a43f45a88a07_3 e = .yes :=
  recorded_iff check_a43f45a88a07_3 e
example : tests check_a43f45a88a07_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
