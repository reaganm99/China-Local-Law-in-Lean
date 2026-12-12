import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第五十五条（节选）　大会全体会议表决省人民代表大会专门委员会组成人员的人选，以全体代表的过半数通过。
全体过半数核对
-/
def check_b8a7c30951b7_55 : Rule := ⟨"大会全体会议表决省人民代表大会专门委员会组成人员的人选，以", "全体代表", .allMembers⟩
theorem rule_b8a7c30951b7_55 (b : Ballot) :
    assess check_b8a7c30951b7_55 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_b8a7c30951b7_55 b ∧
      denominator check_b8a7c30951b7_55 b / 2 + 1 ≤ b.support :=
  threshold_iff check_b8a7c30951b7_55 b
example : tests check_b8a7c30951b7_55 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
