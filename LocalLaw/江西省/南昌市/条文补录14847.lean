import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第二十二条（节选）　鼓励单位和居民利用墙体、阳台种植花草，建设屋顶花园，发展立体绿化。
单项政策用词核对
-/
def check_a6ecceefda9d_22 : Rule :=
  ⟨"", "单位和居民利用墙体、阳台种植花草，建设屋顶花园，发展立体绿化", .encourage, none⟩
theorem rule_a6ecceefda9d_22 (e : Evidence) (t : Term) :
    review check_a6ecceefda9d_22 e t = .stated ↔
    e.applies check_a6ecceefda9d_22 = .yes ∧ e.matchesTopic check_a6ecceefda9d_22 = .yes ∧
    (t = check_a6ecceefda9d_22.main ∨ check_a6ecceefda9d_22.paired = some t) :=
  stated_iff check_a6ecceefda9d_22 e t
example : tests check_a6ecceefda9d_22 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
