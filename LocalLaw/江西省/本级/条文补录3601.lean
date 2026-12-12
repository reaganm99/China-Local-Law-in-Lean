import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第六十一条（节选）　接受乡级的人民代表大会代表的辞职请求的决定，须经全体代表的过半数通过。
全体过半数核对
-/
def check_a29e12877af3_61 : Rule := ⟨"接受乡级的人民代表大会代表的辞职请求的决定，须经", "全体代表", .allMembers⟩
theorem rule_a29e12877af3_61 (b : Ballot) :
    assess check_a29e12877af3_61 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_a29e12877af3_61 b ∧
      denominator check_a29e12877af3_61 b / 2 + 1 ≤ b.support :=
  threshold_iff check_a29e12877af3_61 b
example : tests check_a29e12877af3_61 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
