import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第九条（节选）　鼓励报刊、广播、电视、网络等媒体和通信运营商开展养犬公益宣传，共同营造文明、安全、有序的人居环境。
单项政策用词核对
-/
def check_c6901a439bd2_9 : Rule :=
  ⟨"", "报刊、广播、电视、网络等媒体和通信运营商开展养犬公益宣传，共同营造文明、安全、有序的人居环境", .encourage, none⟩
theorem rule_c6901a439bd2_9 (e : Evidence) (t : Term) :
    review check_c6901a439bd2_9 e t = .stated ↔
    e.applies check_c6901a439bd2_9 = .yes ∧ e.matchesTopic check_c6901a439bd2_9 = .yes ∧
    (t = check_c6901a439bd2_9.main ∨ check_c6901a439bd2_9.paired = some t) :=
  stated_iff check_c6901a439bd2_9 e t
example : tests check_c6901a439bd2_9 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
