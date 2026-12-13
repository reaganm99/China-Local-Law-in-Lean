import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第十五条（节选）　每日十二时至十五时、二十一时至次日七时，不得在城市公园、广场内打陀螺、使用扩音设备，或者从事其他产生噪声干扰周围生活环境的活动。
单项禁止记录核对
-/
def check_fce4dcc2ca80_15 : Rule :=
  ⟨"每日十二时至十五时、二十一时至次日七时，", ["不得在城市公园、广场内打陀螺、使用扩音设备，或者从事其他产生噪声干扰周围生活环境的活动"]⟩
theorem rule_fce4dcc2ca80_15 (e : Evidence) :
    (review check_fce4dcc2ca80_15 e = .noneOccurred ↔
      check_fce4dcc2ca80_15.prohibitions ≠ [] ∧ e.scope check_fce4dcc2ca80_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fce4dcc2ca80_15.prohibitions, e.occurred s = .no) ∧
    (review check_fce4dcc2ca80_15 e = .prohibitedSeen ↔
      check_fce4dcc2ca80_15.prohibitions ≠ [] ∧ e.scope check_fce4dcc2ca80_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fce4dcc2ca80_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_fce4dcc2ca80_15 e
example : tests check_fce4dcc2ca80_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
