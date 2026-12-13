import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第十六条（节选）　乡、民族乡、镇人民代表大会进行选举和通过决议，以全体代表的过半数通过。
全体过半数核对
-/
def check_6407868738d0_16 : Rule := ⟨"乡、民族乡、镇人民代表大会进行选举和通过决议，以", "全体代表", .allMembers⟩
theorem rule_6407868738d0_16 (b : Ballot) :
    assess check_6407868738d0_16 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_6407868738d0_16 b ∧
      denominator check_6407868738d0_16 b / 2 + 1 ≤ b.support :=
  threshold_iff check_6407868738d0_16 b
example : tests check_6407868738d0_16 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
