import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第二十二条（节选）　经依法批准的城乡规划是城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_da8b8b846083_22 : Rule :=
  ⟨"经依法批准的城乡规划是城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_da8b8b846083_22 (e : Evidence) :
    (review check_da8b8b846083_22 e = .noneOccurred ↔
      check_da8b8b846083_22.prohibitions ≠ [] ∧ e.scope check_da8b8b846083_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_da8b8b846083_22.prohibitions, e.occurred s = .no) ∧
    (review check_da8b8b846083_22 e = .prohibitedSeen ↔
      check_da8b8b846083_22.prohibitions ≠ [] ∧ e.scope check_da8b8b846083_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_da8b8b846083_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_da8b8b846083_22 e
example : tests check_da8b8b846083_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
