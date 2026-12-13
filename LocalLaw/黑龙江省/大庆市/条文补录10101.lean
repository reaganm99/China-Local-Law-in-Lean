import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第二十条（节选）　数据处理者加工使用数据，不得危害国家安全和公共利益，不得损害数据来源者的合法权益。
并列禁止记录核对
-/
def check_b7eb3b047e78_20 : Rule :=
  ⟨"数据处理者加工使用数据，", ["不得危害国家安全和公共利益", "不得损害数据来源者的合法权益"]⟩
theorem rule_b7eb3b047e78_20 (e : Evidence) :
    (review check_b7eb3b047e78_20 e = .noneOccurred ↔
      check_b7eb3b047e78_20.prohibitions ≠ [] ∧ e.scope check_b7eb3b047e78_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b7eb3b047e78_20.prohibitions, e.occurred s = .no) ∧
    (review check_b7eb3b047e78_20 e = .prohibitedSeen ↔
      check_b7eb3b047e78_20.prohibitions ≠ [] ∧ e.scope check_b7eb3b047e78_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b7eb3b047e78_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_b7eb3b047e78_20 e
example : tests check_b7eb3b047e78_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
