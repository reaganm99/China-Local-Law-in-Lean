import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第八条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_f83da281729f_8 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_f83da281729f_8 (e : Evidence) :
    (review check_f83da281729f_8 e = .noneOccurred ↔
      check_f83da281729f_8.prohibitions ≠ [] ∧ e.scope check_f83da281729f_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f83da281729f_8.prohibitions, e.occurred s = .no) ∧
    (review check_f83da281729f_8 e = .prohibitedSeen ↔
      check_f83da281729f_8.prohibitions ≠ [] ∧ e.scope check_f83da281729f_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f83da281729f_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_f83da281729f_8 e
example : tests check_f83da281729f_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第四十五条（节选）　申请变更的内容不符合控制性详细规划的，城乡规划主管部门不得批准。
单项禁止记录核对
-/
def check_f83da281729f_45 : Rule :=
  ⟨"申请变更的内容不符合控制性详细规划的，城乡规划主管部门", ["不得批准"]⟩
theorem rule_f83da281729f_45 (e : Evidence) :
    (review check_f83da281729f_45 e = .noneOccurred ↔
      check_f83da281729f_45.prohibitions ≠ [] ∧ e.scope check_f83da281729f_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f83da281729f_45.prohibitions, e.occurred s = .no) ∧
    (review check_f83da281729f_45 e = .prohibitedSeen ↔
      check_f83da281729f_45.prohibitions ≠ [] ∧ e.scope check_f83da281729f_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f83da281729f_45.prohibitions, e.occurred s = .yes) :=
  outcomes check_f83da281729f_45 e
example : tests check_f83da281729f_45 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
