import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第八条（节选）　鼓励和支持海丝史迹所在地的村（居）民委员会将海丝史迹保护纳入村规民约，设立群众性保护组织，加强对海丝史迹的保护。
两项政策用词核对
-/
def check_cdb6d0aa831b_8 : Rule :=
  ⟨"", "海丝史迹所在地的村（居）民委员会将海丝史迹保护纳入村规民约，设立群众性保护组织，加强对海丝史迹的保护", .encourage, (some .support)⟩
theorem rule_cdb6d0aa831b_8 (e : Evidence) (t : Term) :
    review check_cdb6d0aa831b_8 e t = .stated ↔
    e.applies check_cdb6d0aa831b_8 = .yes ∧ e.matchesTopic check_cdb6d0aa831b_8 = .yes ∧
    (t = check_cdb6d0aa831b_8.main ∨ check_cdb6d0aa831b_8.paired = some t) :=
  stated_iff check_cdb6d0aa831b_8 e t
example : tests check_cdb6d0aa831b_8 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
