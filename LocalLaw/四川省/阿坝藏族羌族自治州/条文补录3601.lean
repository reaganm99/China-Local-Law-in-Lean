import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第四十四条（节选）　提请常务委员会全体会议表决的地方性法规草案，由常务委员会全体组成人员的过半数通过。
全体过半数核对
-/
def check_73c48b1aaf1b_44 : Rule := ⟨"提请常务委员会全体会议表决的地方性法规草案，由常务委员会", "全体组成人员", .allMembers⟩
theorem rule_73c48b1aaf1b_44 (b : Ballot) :
    assess check_73c48b1aaf1b_44 b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_73c48b1aaf1b_44 b ∧
      denominator check_73c48b1aaf1b_44 b / 2 + 1 ≤ b.support :=
  threshold_iff check_73c48b1aaf1b_44 b
example : tests check_73c48b1aaf1b_44 =
    [.insufficient, .exceedsHalf, .exceedsHalf, .insufficient, .insufficient, .invalid, .invalid,
     .invalid, .invalid] := by rfl

end LocalLaw.Supplement
