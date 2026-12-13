import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第十七条（节选）　国有革命遗存不得抵押、转让、拍卖或者擅自改变其用途。
单项禁止记录核对
-/
def check_cf7f1cc76ff7_17 : Rule :=
  ⟨"国有革命遗存", ["不得抵押、转让、拍卖或者擅自改变其用途"]⟩
theorem rule_cf7f1cc76ff7_17 (e : Evidence) :
    (review check_cf7f1cc76ff7_17 e = .noneOccurred ↔
      check_cf7f1cc76ff7_17.prohibitions ≠ [] ∧ e.scope check_cf7f1cc76ff7_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cf7f1cc76ff7_17.prohibitions, e.occurred s = .no) ∧
    (review check_cf7f1cc76ff7_17 e = .prohibitedSeen ↔
      check_cf7f1cc76ff7_17.prohibitions ≠ [] ∧ e.scope check_cf7f1cc76ff7_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cf7f1cc76ff7_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_cf7f1cc76ff7_17 e
example : tests check_cf7f1cc76ff7_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
