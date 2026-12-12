import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第三十九条（节选）　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会全体组成人员的过半数通过。
全体过半数核对
-/
def check_c870e5fa9ef4_39 : Rule := ⟨"法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，以常务委员会", "全体组成人员", .allMembers⟩
theorem rule_c870e5fa9ef4_39 (b : Ballot) :
    assess check_c870e5fa9ef4_39 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_c870e5fa9ef4_39 b ∧
      denominator check_c870e5fa9ef4_39 b / 2 + 1 ≤ b.support :=
  threshold_iff check_c870e5fa9ef4_39 b
example : tests check_c870e5fa9ef4_39 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
