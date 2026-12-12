import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第二十二条（节选）　乡镇人民代表大会进行选举和作出决议、决定，以全体代表的过半数通过。
全体过半数核对
-/
def check_b2708d2804de_22 : Rule := ⟨"乡镇人民代表大会进行选举和作出决议、决定，以", "全体代表", .allMembers⟩
theorem rule_b2708d2804de_22 (b : Ballot) :
    assess check_b2708d2804de_22 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_b2708d2804de_22 b ∧
      denominator check_b2708d2804de_22 b / 2 + 1 ≤ b.support :=
  threshold_iff check_b2708d2804de_22 b
example : tests check_b2708d2804de_22 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第二十五条（节选）　主席团会议作出的决定，以主席团全体成员的过半数通过。
全体过半数核对
-/
def check_b2708d2804de_25 : Rule := ⟨"主席团会议作出的决定，以主席团", "全体成员", .allMembers⟩
theorem rule_b2708d2804de_25 (b : Ballot) :
    assess check_b2708d2804de_25 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_b2708d2804de_25 b ∧
      denominator check_b2708d2804de_25 b / 2 + 1 ≤ b.support :=
  threshold_iff check_b2708d2804de_25 b
example : tests check_b2708d2804de_25 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
