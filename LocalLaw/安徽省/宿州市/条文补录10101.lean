import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第二十七条（节选）　在集中式饮用水地下水源二级保护区内，除遵守本条例第二十四条第一项至第六项、第二十六条的规定外，还禁止利用未经净化的污水灌溉农田。
单项禁止记录核对
-/
def check_3287b0b949c7_27 : Rule :=
  ⟨"在集中式饮用水地下水源二级保护区内，除遵守本条例第二十四条第一项至第六项、第二十六条的规定外，还", ["禁止利用未经净化的污水灌溉农田"]⟩
theorem rule_3287b0b949c7_27 (e : Evidence) :
    (review check_3287b0b949c7_27 e = .noneOccurred ↔
      check_3287b0b949c7_27.prohibitions ≠ [] ∧ e.scope check_3287b0b949c7_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3287b0b949c7_27.prohibitions, e.occurred s = .no) ∧
    (review check_3287b0b949c7_27 e = .prohibitedSeen ↔
      check_3287b0b949c7_27.prohibitions ≠ [] ∧ e.scope check_3287b0b949c7_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3287b0b949c7_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_3287b0b949c7_27 e
example : tests check_3287b0b949c7_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
