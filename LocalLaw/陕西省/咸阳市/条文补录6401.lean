import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第十一条（节选）　鼓励和支持各类市场主体开展自主创新，引导市场主体与高校、科研院所开展知识产权转化运用的深度合作。
两项政策用词核对
-/
def check_5ba6611f49a4_11 : Rule :=
  ⟨"", "各类市场主体开展自主创新，引导市场主体与高校、科研院所开展知识产权转化运用的深度合作", .encourage, (some .support)⟩
theorem rule_5ba6611f49a4_11 (e : Evidence) (t : Term) :
    review check_5ba6611f49a4_11 e t = .stated ↔
    e.applies check_5ba6611f49a4_11 = .yes ∧ e.matchesTopic check_5ba6611f49a4_11 = .yes ∧
    (t = check_5ba6611f49a4_11.main ∨ check_5ba6611f49a4_11.paired = some t) :=
  stated_iff check_5ba6611f49a4_11 e t
example : tests check_5ba6611f49a4_11 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
