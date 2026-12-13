import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第三十六条（节选）　任免案以省人大常委会全体组成人员的过半数通过。
全体过半数核对
-/
def check_68dd06430c95_36 : Rule := ⟨"任免案以省人大常委会", "全体组成人员", .allMembers⟩
theorem rule_68dd06430c95_36 (b : Ballot) :
    assess check_68dd06430c95_36 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_68dd06430c95_36 b ∧
      denominator check_68dd06430c95_36 b / 2 + 1 ≤ b.support :=
  threshold_iff check_68dd06430c95_36 b
example : tests check_68dd06430c95_36 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
