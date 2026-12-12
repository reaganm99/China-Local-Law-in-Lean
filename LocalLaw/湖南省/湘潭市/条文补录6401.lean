import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第三十六条（节选）　鼓励、支持村民委员会、居民委员会通过村规民约或者居民公约等形式，引导村民、居民参与平安建设活动。
两项政策用词核对
-/
def check_12f1d109c61f_36 : Rule :=
  ⟨"", "村民委员会、居民委员会通过村规民约或者居民公约等形式，引导村民、居民参与平安建设活动", .encourage, (some .support)⟩
theorem rule_12f1d109c61f_36 (e : Evidence) (t : Term) :
    review check_12f1d109c61f_36 e t = .stated ↔
    e.applies check_12f1d109c61f_36 = .yes ∧ e.matchesTopic check_12f1d109c61f_36 = .yes ∧
    (t = check_12f1d109c61f_36.main ∨ check_12f1d109c61f_36.paired = some t) :=
  stated_iff check_12f1d109c61f_36 e t
example : tests check_12f1d109c61f_36 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
