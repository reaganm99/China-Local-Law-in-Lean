import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第二十八条（节选）　鼓励、支持文化、餐饮、住宿、旅游等经营者参与黄河文化集中展示展演活动。
两项政策用词核对
-/
def check_4f6fbe856662_28 : Rule :=
  ⟨"", "文化、餐饮、住宿、旅游等经营者参与黄河文化集中展示展演活动", .encourage, (some .support)⟩
theorem rule_4f6fbe856662_28 (e : Evidence) (t : Term) :
    review check_4f6fbe856662_28 e t = .stated ↔
    e.applies check_4f6fbe856662_28 = .yes ∧ e.matchesTopic check_4f6fbe856662_28 = .yes ∧
    (t = check_4f6fbe856662_28.main ∨ check_4f6fbe856662_28.paired = some t) :=
  stated_iff check_4f6fbe856662_28 e t
example : tests check_4f6fbe856662_28 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
