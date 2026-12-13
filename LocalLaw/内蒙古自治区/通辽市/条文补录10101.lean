import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第十三条（节选）　对于限制摄影、摄像、录音的蒙古族音乐类非物质文化遗产资料和实物，未经市、旗县级文化和旅游主管部门批准或者资料、实物所有者同意，不得摄影、摄像和录音。
单项禁止记录核对
-/
def check_66e3dd7090ab_13 : Rule :=
  ⟨"对于限制摄影、摄像、录音的蒙古族音乐类非物质文化遗产资料和实物，未经市、旗县级文化和旅游主管部门批准或者资料、实物所有者同意，", ["不得摄影、摄像和录音"]⟩
theorem rule_66e3dd7090ab_13 (e : Evidence) :
    (review check_66e3dd7090ab_13 e = .noneOccurred ↔
      check_66e3dd7090ab_13.prohibitions ≠ [] ∧ e.scope check_66e3dd7090ab_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_66e3dd7090ab_13.prohibitions, e.occurred s = .no) ∧
    (review check_66e3dd7090ab_13 e = .prohibitedSeen ↔
      check_66e3dd7090ab_13.prohibitions ≠ [] ∧ e.scope check_66e3dd7090ab_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_66e3dd7090ab_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_66e3dd7090ab_13 e
example : tests check_66e3dd7090ab_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
