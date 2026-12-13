import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第二十条（节选）　乡、民族乡、镇人民代表大会进行选举和作出决议、决定，以全体代表的过半数通过。
全体过半数核对
-/
def check_d4a1151fe19d_20 : Rule := ⟨"乡、民族乡、镇人民代表大会进行选举和作出决议、决定，以", "全体代表", .allMembers⟩
theorem rule_d4a1151fe19d_20 (b : Ballot) :
    assess check_d4a1151fe19d_20 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_d4a1151fe19d_20 b ∧
      denominator check_d4a1151fe19d_20 b / 2 + 1 ≤ b.support :=
  threshold_iff check_d4a1151fe19d_20 b
example : tests check_d4a1151fe19d_20 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
