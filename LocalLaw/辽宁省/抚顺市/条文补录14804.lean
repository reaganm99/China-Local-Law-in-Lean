import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第十一条（节选）　鼓励单位和居民利用房前屋后、墙体、阳台种植花草。
单项政策用词核对
-/
def check_f6ee7d367eff_11 : Rule :=
  ⟨"", "单位和居民利用房前屋后、墙体、阳台种植花草", .encourage, none⟩
theorem rule_f6ee7d367eff_11 (e : Evidence) (t : Term) :
    review check_f6ee7d367eff_11 e t = .stated ↔
    e.applies check_f6ee7d367eff_11 = .yes ∧ e.matchesTopic check_f6ee7d367eff_11 = .yes ∧
    (t = check_f6ee7d367eff_11.main ∨ check_f6ee7d367eff_11.paired = some t) :=
  stated_iff check_f6ee7d367eff_11 e t
example : tests check_f6ee7d367eff_11 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
