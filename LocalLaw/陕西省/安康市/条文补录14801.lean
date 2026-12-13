import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第七十八条（节选）　维修资金专项用于共有部分、共用设施设备保修期满后的维修、更新、改造，不得挪作他用。
单项禁止记录核对
-/
def check_653562bb8a03_78 : Rule :=
  ⟨"维修资金专项用于共有部分、共用设施设备保修期满后的维修、更新、改造，", ["不得挪作他用"]⟩
theorem rule_653562bb8a03_78 (e : Evidence) :
    (review check_653562bb8a03_78 e = .noneOccurred ↔
      check_653562bb8a03_78.prohibitions ≠ [] ∧ e.scope check_653562bb8a03_78.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_653562bb8a03_78.prohibitions, e.occurred s = .no) ∧
    (review check_653562bb8a03_78 e = .prohibitedSeen ↔
      check_653562bb8a03_78.prohibitions ≠ [] ∧ e.scope check_653562bb8a03_78.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_653562bb8a03_78.prohibitions, e.occurred s = .yes) :=
  outcomes check_653562bb8a03_78 e
example : tests check_653562bb8a03_78 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
