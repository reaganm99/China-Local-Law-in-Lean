import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第二十三条（节选）　鼓励和支持自然人、法人和非法人组织以多种方式参与开展潮剧保护、传承、宣传、交流与合作活动。
两项政策用词核对
-/
def check_9eb90714e863_23 : Rule :=
  ⟨"", "自然人、法人和非法人组织以多种方式参与开展潮剧保护、传承、宣传、交流与合作活动", .encourage, (some .support)⟩
theorem rule_9eb90714e863_23 (e : Evidence) (t : Term) :
    review check_9eb90714e863_23 e t = .stated ↔
    e.applies check_9eb90714e863_23 = .yes ∧ e.matchesTopic check_9eb90714e863_23 = .yes ∧
    (t = check_9eb90714e863_23.main ∨ check_9eb90714e863_23.paired = some t) :=
  stated_iff check_9eb90714e863_23 e t
example : tests check_9eb90714e863_23 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
