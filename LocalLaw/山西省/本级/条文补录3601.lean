import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第三十四条（节选）　主席团的决定，由主席团以全体成员的过半数通过。
全体过半数核对
-/
def check_adb3eff7335a_34 : Rule := ⟨"主席团的决定，由主席团以", "全体成员", .allMembers⟩
theorem rule_adb3eff7335a_34 (b : Ballot) :
    assess check_adb3eff7335a_34 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_adb3eff7335a_34 b ∧
      denominator check_adb3eff7335a_34 b / 2 + 1 ≤ b.support :=
  threshold_iff check_adb3eff7335a_34 b
example : tests check_adb3eff7335a_34 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第六十五条（节选）　预备会议、全体会议进行表决，以全体代表的过半数通过。
全体过半数核对
-/
def check_0e2a86c0d302_65 : Rule := ⟨"预备会议、全体会议进行表决，以", "全体代表", .allMembers⟩
theorem rule_0e2a86c0d302_65 (b : Ballot) :
    assess check_0e2a86c0d302_65 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_0e2a86c0d302_65 b ∧
      denominator check_0e2a86c0d302_65 b / 2 + 1 ≤ b.support :=
  threshold_iff check_0e2a86c0d302_65 b
example : tests check_0e2a86c0d302_65 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第五十七条（节选）　在代表大会闭会期间，须经各该级人民代表大会常务委员会全体组成人员的过半数通过。
全体过半数核对
-/
def check_4d4f4eb0ccae_57 : Rule := ⟨"在代表大会闭会期间，须经各该级人民代表大会常务委员会", "全体组成人员", .allMembers⟩
theorem rule_4d4f4eb0ccae_57 (b : Ballot) :
    assess check_4d4f4eb0ccae_57 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_4d4f4eb0ccae_57 b ∧
      denominator check_4d4f4eb0ccae_57 b / 2 + 1 ≤ b.support :=
  threshold_iff check_4d4f4eb0ccae_57 b
example : tests check_4d4f4eb0ccae_57 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
