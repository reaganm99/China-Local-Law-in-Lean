import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第九条（节选）　临街外立面不得设置外置式排烟管道或者凌空排水管道。
单项禁止记录核对
-/
def check_08bf0beaa2b4_9 : Rule :=
  ⟨"临街外立面", ["不得设置外置式排烟管道或者凌空排水管道"]⟩
theorem rule_08bf0beaa2b4_9 (e : Evidence) :
    (review check_08bf0beaa2b4_9 e = .noneOccurred ↔
      check_08bf0beaa2b4_9.prohibitions ≠ [] ∧ e.scope check_08bf0beaa2b4_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_08bf0beaa2b4_9.prohibitions, e.occurred s = .no) ∧
    (review check_08bf0beaa2b4_9 e = .prohibitedSeen ↔
      check_08bf0beaa2b4_9.prohibitions ≠ [] ∧ e.scope check_08bf0beaa2b4_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_08bf0beaa2b4_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_08bf0beaa2b4_9 e
example : tests check_08bf0beaa2b4_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
