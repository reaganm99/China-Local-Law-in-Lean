import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第三十一条（节选）　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，向主席团提出法规草案修改稿修改情况的报告和法规草案表决稿，由主席团提请大会全体会议表决，以全体代表的过半数通过。
全体过半数核对
-/
def check_6e1533977beb_31 : Rule := ⟨"法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，向主席团提出法规草案修改稿修改情况的报告和法规草案表决稿，由主席团提请大会全体会议表决，以", "全体代表", .allMembers⟩
theorem rule_6e1533977beb_31 (b : Ballot) :
    assess check_6e1533977beb_31 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_6e1533977beb_31 b ∧
      denominator check_6e1533977beb_31 b / 2 + 1 ≤ b.support :=
  threshold_iff check_6e1533977beb_31 b
example : tests check_6e1533977beb_31 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
