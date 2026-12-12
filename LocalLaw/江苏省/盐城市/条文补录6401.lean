import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第五十五条（节选）　鼓励、支持发展养老服务志愿组织，建立志愿服务激励机制，保障志愿者或者其直系亲属进入老龄后根据其志愿服务时间储蓄优先、优惠享受养老服务。
两项政策用词核对
-/
def check_b2f8fe3a0bd9_55 : Rule :=
  ⟨"", "发展养老服务志愿组织，建立志愿服务激励机制，保障志愿者或者其直系亲属进入老龄后根据其志愿服务时间储蓄优先、优惠享受养老服务", .encourage, (some .support)⟩
theorem rule_b2f8fe3a0bd9_55 (e : Evidence) (t : Term) :
    review check_b2f8fe3a0bd9_55 e t = .stated ↔
    e.applies check_b2f8fe3a0bd9_55 = .yes ∧ e.matchesTopic check_b2f8fe3a0bd9_55 = .yes ∧
    (t = check_b2f8fe3a0bd9_55.main ∨ check_b2f8fe3a0bd9_55.paired = some t) :=
  stated_iff check_b2f8fe3a0bd9_55 e t
example : tests check_b2f8fe3a0bd9_55 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
