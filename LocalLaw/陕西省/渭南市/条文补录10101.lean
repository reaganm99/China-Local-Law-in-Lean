import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第六十五条（节选）　没有法律、行政法规、省地方性法规和市地方性法规的依据，市人民政府规章不得设定减损公民、法人和其他组织权利或者增加其义务的规范。
单项禁止记录核对
-/
def check_c2820e8b8453_65 : Rule :=
  ⟨"没有法律、行政法规、省地方性法规和市地方性法规的依据，市人民政府规章", ["不得设定减损公民、法人和其他组织权利或者增加其义务的规范"]⟩
theorem rule_c2820e8b8453_65 (e : Evidence) :
    (review check_c2820e8b8453_65 e = .noneOccurred ↔
      check_c2820e8b8453_65.prohibitions ≠ [] ∧ e.scope check_c2820e8b8453_65.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c2820e8b8453_65.prohibitions, e.occurred s = .no) ∧
    (review check_c2820e8b8453_65 e = .prohibitedSeen ↔
      check_c2820e8b8453_65.prohibitions ≠ [] ∧ e.scope check_c2820e8b8453_65.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c2820e8b8453_65.prohibitions, e.occurred s = .yes) :=
  outcomes check_c2820e8b8453_65 e
example : tests check_c2820e8b8453_65 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第十七条（节选）　保护和展示山水环境、街巷格局、历史风貌，保持传统格局，不得改变与其相互依存的自然景观和人文环境。
单项禁止记录核对
-/
def check_8710586137b1_17 : Rule :=
  ⟨"保护和展示山水环境、街巷格局、历史风貌，保持传统格局，", ["不得改变与其相互依存的自然景观和人文环境"]⟩
theorem rule_8710586137b1_17 (e : Evidence) :
    (review check_8710586137b1_17 e = .noneOccurred ↔
      check_8710586137b1_17.prohibitions ≠ [] ∧ e.scope check_8710586137b1_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8710586137b1_17.prohibitions, e.occurred s = .no) ∧
    (review check_8710586137b1_17 e = .prohibitedSeen ↔
      check_8710586137b1_17.prohibitions ≠ [] ∧ e.scope check_8710586137b1_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8710586137b1_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_8710586137b1_17 e
example : tests check_8710586137b1_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
