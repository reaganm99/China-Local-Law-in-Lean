import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第三十二条（节选）　施工现场宿舍禁止使用煤气灶、煤油炉、燃煤炉等用具以及电取暖器、电炉等大功率电器。
单项禁止记录核对
-/
def check_679eae8673c3_32 : Rule :=
  ⟨"施工现场宿舍", ["禁止使用煤气灶、煤油炉、燃煤炉等用具以及电取暖器、电炉等大功率电器"]⟩
theorem rule_679eae8673c3_32 (e : Evidence) :
    (review check_679eae8673c3_32 e = .noneOccurred ↔
      check_679eae8673c3_32.prohibitions ≠ [] ∧ e.scope check_679eae8673c3_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_679eae8673c3_32.prohibitions, e.occurred s = .no) ∧
    (review check_679eae8673c3_32 e = .prohibitedSeen ↔
      check_679eae8673c3_32.prohibitions ≠ [] ∧ e.scope check_679eae8673c3_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_679eae8673c3_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_679eae8673c3_32 e
example : tests check_679eae8673c3_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
