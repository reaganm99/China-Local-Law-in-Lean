import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第十三条（节选）　鼓励其他具有广告发布资源的企业发布献血公益广告。
单项政策用词核对
-/
def check_75d69d44958f_13 : Rule :=
  ⟨"", "其他具有广告发布资源的企业发布献血公益广告", .encourage, none⟩
theorem rule_75d69d44958f_13 (e : Evidence) (t : Term) :
    review check_75d69d44958f_13 e t = .stated ↔
    e.applies check_75d69d44958f_13 = .yes ∧ e.matchesTopic check_75d69d44958f_13 = .yes ∧
    (t = check_75d69d44958f_13.main ∨ check_75d69d44958f_13.paired = some t) :=
  stated_iff check_75d69d44958f_13 e t
example : tests check_75d69d44958f_13 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
