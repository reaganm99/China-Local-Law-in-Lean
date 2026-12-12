import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第六十二条（节选）　市人民代表大会全体会议表决议案和决定、决议草案以及预备会议表决决定事项，由全体代表的过半数通过。
全体过半数核对
-/
def check_89354d4785b3_62 : Rule := ⟨"市人民代表大会全体会议表决议案和决定、决议草案以及预备会议表决决定事项，由", "全体代表", .allMembers⟩
theorem rule_89354d4785b3_62 (b : Ballot) :
    assess check_89354d4785b3_62 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_89354d4785b3_62 b ∧
      denominator check_89354d4785b3_62 b / 2 + 1 ≤ b.support :=
  threshold_iff check_89354d4785b3_62 b
example : tests check_89354d4785b3_62 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
