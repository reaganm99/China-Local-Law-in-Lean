import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第十九条（节选）　主席团会议作出的决定须由全体成员的过半数通过。
全体过半数核对
-/
def check_adb475454362_19 : Rule := ⟨"主席团会议作出的决定须由", "全体成员", .allMembers⟩
theorem rule_adb475454362_19 (b : Ballot) :
    assess check_adb475454362_19 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_adb475454362_19 b ∧
      denominator check_adb475454362_19 b / 2 + 1 ≤ b.support :=
  threshold_iff check_adb475454362_19 b
example : tests check_adb475454362_19 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第二十三条（节选）　表决人事任免案由常务委员会全体组成人员的过半数通过。
全体过半数核对
-/
def check_ed6cacded8fd_23 : Rule := ⟨"表决人事任免案由常务委员会", "全体组成人员", .allMembers⟩
theorem rule_ed6cacded8fd_23 (b : Ballot) :
    assess check_ed6cacded8fd_23 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_ed6cacded8fd_23 b ∧
      denominator check_ed6cacded8fd_23 b / 2 + 1 ≤ b.support :=
  threshold_iff check_ed6cacded8fd_23 b
example : tests check_ed6cacded8fd_23 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第十条（节选）　会议的决定，由出席人的过半数通过。
到会过半数核对
-/
def check_a2f8cfbacd3c_10 : Rule := ⟨"会议的决定，由", "出席人", .present⟩
theorem rule_a2f8cfbacd3c_10 (b : Ballot) :
    assess check_a2f8cfbacd3c_10 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_a2f8cfbacd3c_10 b ∧
      denominator check_a2f8cfbacd3c_10 b / 2 + 1 ≤ b.support :=
  threshold_iff check_a2f8cfbacd3c_10 b
example : tests check_a2f8cfbacd3c_10 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .exceedsHalf, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
