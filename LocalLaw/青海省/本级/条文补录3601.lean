import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第七条（节选）　会议决定，由出席人的过半数通过。
到会过半数核对
-/
def check_2e3d8934cd13_7 : Rule := ⟨"会议决定，由", "出席人", .present⟩
theorem rule_2e3d8934cd13_7 (b : Ballot) :
    assess check_2e3d8934cd13_7 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_2e3d8934cd13_7 b ∧
      denominator check_2e3d8934cd13_7 b / 2 + 1 ≤ b.support :=
  threshold_iff check_2e3d8934cd13_7 b
example : tests check_2e3d8934cd13_7 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .exceedsHalf, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
