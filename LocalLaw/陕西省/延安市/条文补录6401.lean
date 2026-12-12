import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第十五条（节选）　鼓励公民、法人和其他组织对尚未列入名录的非物质文化遗产项目，开展抢救、记录、传承等保护工作。
单项政策用词核对
-/
def check_1a8d9de1585a_15 : Rule :=
  ⟨"", "公民、法人和其他组织对尚未列入名录的非物质文化遗产项目，开展抢救、记录、传承等保护工作", .encourage, none⟩
theorem rule_1a8d9de1585a_15 (e : Evidence) (t : Term) :
    review check_1a8d9de1585a_15 e t = .stated ↔
    e.applies check_1a8d9de1585a_15 = .yes ∧ e.matchesTopic check_1a8d9de1585a_15 = .yes ∧
    (t = check_1a8d9de1585a_15.main ∨ check_1a8d9de1585a_15.paired = some t) :=
  stated_iff check_1a8d9de1585a_15 e t
example : tests check_1a8d9de1585a_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
