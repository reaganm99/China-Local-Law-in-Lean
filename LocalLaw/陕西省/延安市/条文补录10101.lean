import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第六十四条（节选）　没有法律、行政法规和省、市地方性法规的依据，市人民政府规章不得设定减损公民、法人和其他组织权利或者增加其义务的规范。
单项禁止记录核对
-/
def check_eda75d09a9c1_64 : Rule :=
  ⟨"没有法律、行政法规和省、市地方性法规的依据，市人民政府规章", ["不得设定减损公民、法人和其他组织权利或者增加其义务的规范"]⟩
theorem rule_eda75d09a9c1_64 (e : Evidence) :
    (review check_eda75d09a9c1_64 e = .noneOccurred ↔
      check_eda75d09a9c1_64.prohibitions ≠ [] ∧ e.scope check_eda75d09a9c1_64.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eda75d09a9c1_64.prohibitions, e.occurred s = .no) ∧
    (review check_eda75d09a9c1_64 e = .prohibitedSeen ↔
      check_eda75d09a9c1_64.prohibitions ≠ [] ∧ e.scope check_eda75d09a9c1_64.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eda75d09a9c1_64.prohibitions, e.occurred s = .yes) :=
  outcomes check_eda75d09a9c1_64 e
example : tests check_eda75d09a9c1_64 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
