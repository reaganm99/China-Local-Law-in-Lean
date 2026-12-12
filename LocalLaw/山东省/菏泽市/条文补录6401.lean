import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《菏泽市牡丹产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c
原文节选
第三十七条（节选）　支持单位和个人利用庭院空间种植牡丹，引导民众种花、养花、爱花、护花，营造牡丹之都氛围。
单项政策用词核对
-/
def check_9b63ffe859fa_37 : Rule :=
  ⟨"", "单位和个人利用庭院空间种植牡丹，引导民众种花、养花、爱花、护花，营造牡丹之都氛围", .support, none⟩
theorem rule_9b63ffe859fa_37 (e : Evidence) (t : Term) :
    review check_9b63ffe859fa_37 e t = .stated ↔
    e.applies check_9b63ffe859fa_37 = .yes ∧ e.matchesTopic check_9b63ffe859fa_37 = .yes ∧
    (t = check_9b63ffe859fa_37.main ∨ check_9b63ffe859fa_37.paired = some t) :=
  stated_iff check_9b63ffe859fa_37 e t
example : tests check_9b63ffe859fa_37 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
