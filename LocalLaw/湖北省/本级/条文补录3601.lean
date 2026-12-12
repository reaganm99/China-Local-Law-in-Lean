import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第二十三条（节选）　议决事项，应当经专门委员会全体组成人员的过半数通过。
全体过半数核对
-/
def check_d82efa15a255_23 : Rule := ⟨"议决事项，应当经专门委员会", "全体组成人员", .allMembers⟩
theorem rule_d82efa15a255_23 (b : Ballot) :
    assess check_d82efa15a255_23 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_d82efa15a255_23 b ∧
      denominator check_d82efa15a255_23 b / 2 + 1 ≤ b.support :=
  threshold_iff check_d82efa15a255_23 b
example : tests check_d82efa15a255_23 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
