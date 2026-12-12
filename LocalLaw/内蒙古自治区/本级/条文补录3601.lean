import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第三十八条（节选）　表决议案由常务委员会全体组成人员的过半数通过。
全体过半数核对
-/
def check_b034799a37f9_38 : Rule := ⟨"表决议案由常务委员会", "全体组成人员", .allMembers⟩
theorem rule_b034799a37f9_38 (b : Ballot) :
    assess check_b034799a37f9_38 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_b034799a37f9_38 b ∧
      denominator check_b034799a37f9_38 b / 2 + 1 ≤ b.support :=
  threshold_iff check_b034799a37f9_38 b
example : tests check_b034799a37f9_38 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第三十六条（节选）　常务委员会表决议案，采用无记名方式、举手方式或者其他方式，以全体组成人员的过半数通过。
全体过半数核对
-/
def check_af4a7468d5b3_36 : Rule := ⟨"常务委员会表决议案，采用无记名方式、举手方式或者其他方式，以", "全体组成人员", .allMembers⟩
theorem rule_af4a7468d5b3_36 (b : Ballot) :
    assess check_af4a7468d5b3_36 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_af4a7468d5b3_36 b ∧
      denominator check_af4a7468d5b3_36 b / 2 + 1 ≤ b.support :=
  threshold_iff check_af4a7468d5b3_36 b
example : tests check_af4a7468d5b3_36 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
