import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第四十一条（节选）　支持公路口岸采取智能化、便利化运输服务措施，提升通关效能；
单项政策用词核对
-/
def check_c8ed213a6287_41 : Rule :=
  ⟨"", "公路口岸采取智能化、便利化运输服务措施，提升通关效能", .support, none⟩
theorem rule_c8ed213a6287_41 (e : Evidence) (t : Term) :
    review check_c8ed213a6287_41 e t = .stated ↔
    e.applies check_c8ed213a6287_41 = .yes ∧ e.matchesTopic check_c8ed213a6287_41 = .yes ∧
    (t = check_c8ed213a6287_41.main ∨ check_c8ed213a6287_41.paired = some t) :=
  stated_iff check_c8ed213a6287_41 e t
example : tests check_c8ed213a6287_41 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
