import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第二十七条（节选）　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
全体过半数核对
-/
def check_f74f5f7998ea_27 : Rule := ⟨"地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由", "全体代表", .allMembers⟩
theorem rule_f74f5f7998ea_27 (b : Ballot) :
    assess check_f74f5f7998ea_27 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_f74f5f7998ea_27 b ∧
      denominator check_f74f5f7998ea_27 b / 2 + 1 ≤ b.support :=
  threshold_iff check_f74f5f7998ea_27 b
example : tests check_f74f5f7998ea_27 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
