import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第五条（节选）　已实现雨污分流排放的区域，不得将生活污水通过穿凿、设置管道等方式排入雨水管网，不得将污水管与雨水管混接。
并列禁止记录核对
-/
def check_0ab94f3eed60_5 : Rule :=
  ⟨"已实现雨污分流排放的区域，", ["不得将生活污水通过穿凿、设置管道等方式排入雨水管网", "不得将污水管与雨水管混接"]⟩
theorem rule_0ab94f3eed60_5 (e : Evidence) :
    (review check_0ab94f3eed60_5 e = .noneOccurred ↔
      check_0ab94f3eed60_5.prohibitions ≠ [] ∧ e.scope check_0ab94f3eed60_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0ab94f3eed60_5.prohibitions, e.occurred s = .no) ∧
    (review check_0ab94f3eed60_5 e = .prohibitedSeen ↔
      check_0ab94f3eed60_5.prohibitions ≠ [] ∧ e.scope check_0ab94f3eed60_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0ab94f3eed60_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_0ab94f3eed60_5 e
example : tests check_0ab94f3eed60_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
