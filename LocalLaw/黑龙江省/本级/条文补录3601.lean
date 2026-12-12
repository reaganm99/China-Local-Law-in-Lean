import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第三十一条（节选）　议决事项，须经专门委员会全体组成人员的过半数通过。
全体过半数核对
-/
def check_0637f9d1bc83_31 : Rule := ⟨"议决事项，须经专门委员会", "全体组成人员", .allMembers⟩
theorem rule_0637f9d1bc83_31 (b : Ballot) :
    assess check_0637f9d1bc83_31 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_0637f9d1bc83_31 b ∧
      denominator check_0637f9d1bc83_31 b / 2 + 1 ≤ b.support :=
  threshold_iff check_0637f9d1bc83_31 b
example : tests check_0637f9d1bc83_31 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
