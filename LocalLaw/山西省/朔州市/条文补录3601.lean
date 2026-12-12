import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第十一条（节选）　以代表团名义提出的意见，以代表团全体代表过半数通过。
全体过半数核对
-/
def check_6dfd6f3d15ff_11 : Rule := ⟨"以代表团名义提出的意见，以代表团", "全体代表", .allMembers⟩
theorem rule_6dfd6f3d15ff_11 (b : Ballot) :
    assess check_6dfd6f3d15ff_11 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_6dfd6f3d15ff_11 b ∧
      denominator check_6dfd6f3d15ff_11 b / 2 + 1 ≤ b.support :=
  threshold_iff check_6dfd6f3d15ff_11 b
example : tests check_6dfd6f3d15ff_11 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第十五条（节选）　选举和通过会议议程、议案审查委员会、计划和预算审查委员会等需要设立的委员会组成人员名单，采用电子表决器表决或者举手表决的方式进行，以全体代表过半数通过。
全体过半数核对
-/
def check_6dfd6f3d15ff_15 : Rule := ⟨"选举和通过会议议程、议案审查委员会、计划和预算审查委员会等需要设立的委员会组成人员名单，采用电子表决器表决或者举手表决的方式进行，以", "全体代表", .allMembers⟩
theorem rule_6dfd6f3d15ff_15 (b : Ballot) :
    assess check_6dfd6f3d15ff_15 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_6dfd6f3d15ff_15 b ∧
      denominator check_6dfd6f3d15ff_15 b / 2 + 1 ≤ b.support :=
  threshold_iff check_6dfd6f3d15ff_15 b
example : tests check_6dfd6f3d15ff_15 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第七十六条（节选）　大会全体会议表决议案和决议、决定，以全体代表的过半数通过。
全体过半数核对
-/
def check_6dfd6f3d15ff_76 : Rule := ⟨"大会全体会议表决议案和决议、决定，以", "全体代表", .allMembers⟩
theorem rule_6dfd6f3d15ff_76 (b : Ballot) :
    assess check_6dfd6f3d15ff_76 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_6dfd6f3d15ff_76 b ∧
      denominator check_6dfd6f3d15ff_76 b / 2 + 1 ≤ b.support :=
  threshold_iff check_6dfd6f3d15ff_76 b
example : tests check_6dfd6f3d15ff_76 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
