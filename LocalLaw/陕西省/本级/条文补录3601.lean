import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第二十四条（节选）　主席团会议作出的决定须由全体成员的过半数通过。
全体过半数核对
-/
def check_3a51a5bc3d4f_24 : Rule := ⟨"主席团会议作出的决定须由", "全体成员", .allMembers⟩
theorem rule_3a51a5bc3d4f_24 (b : Ballot) :
    assess check_3a51a5bc3d4f_24 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_3a51a5bc3d4f_24 b ∧
      denominator check_3a51a5bc3d4f_24 b / 2 + 1 ≤ b.support :=
  threshold_iff check_3a51a5bc3d4f_24 b
example : tests check_3a51a5bc3d4f_24 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第十三条（节选）　会议的决定，须由出席人的过半数通过。
到会过半数核对
-/
def check_2d59d7ef1b29_13 : Rule := ⟨"会议的决定，须由", "出席人", .present⟩
theorem rule_2d59d7ef1b29_13 (b : Ballot) :
    assess check_2d59d7ef1b29_13 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_2d59d7ef1b29_13 b ∧
      denominator check_2d59d7ef1b29_13 b / 2 + 1 ≤ b.support :=
  threshold_iff check_2d59d7ef1b29_13 b
example : tests check_2d59d7ef1b29_13 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .exceedsHalf, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
