import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第十六条（节选）　任何单位和个人不得围填堵塞水面，不得违规取水用水，不得擅自改变水资源、水环境自然状态，不得擅自改变现状或者向水体排放废水、倾倒垃圾和其他污染物。
并列禁止记录核对
-/
def check_68ce973a0821_16 : Rule :=
  ⟨"任何单位和个人", ["不得围填堵塞水面", "不得违规取水用水", "不得擅自改变水资源、水环境自然状态", "不得擅自改变现状或者向水体排放废水、倾倒垃圾和其他污染物"]⟩
theorem rule_68ce973a0821_16 (e : Evidence) :
    (review check_68ce973a0821_16 e = .noneOccurred ↔
      check_68ce973a0821_16.prohibitions ≠ [] ∧ e.scope check_68ce973a0821_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_68ce973a0821_16.prohibitions, e.occurred s = .no) ∧
    (review check_68ce973a0821_16 e = .prohibitedSeen ↔
      check_68ce973a0821_16.prohibitions ≠ [] ∧ e.scope check_68ce973a0821_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_68ce973a0821_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_68ce973a0821_16 e
example : tests check_68ce973a0821_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
