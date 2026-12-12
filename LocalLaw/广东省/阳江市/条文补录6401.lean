import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第十条（节选）　鼓励其他企业、社会组织实行绿色办公，节约使用和重复利用办公用品，减少使用一次性用品。
单项政策用词核对
-/
def check_adb7afb56c52_10 : Rule :=
  ⟨"", "其他企业、社会组织实行绿色办公，节约使用和重复利用办公用品，减少使用一次性用品", .encourage, none⟩
theorem rule_adb7afb56c52_10 (e : Evidence) (t : Term) :
    review check_adb7afb56c52_10 e t = .stated ↔
    e.applies check_adb7afb56c52_10 = .yes ∧ e.matchesTopic check_adb7afb56c52_10 = .yes ∧
    (t = check_adb7afb56c52_10.main ∨ check_adb7afb56c52_10.paired = some t) :=
  stated_iff check_adb7afb56c52_10 e t
example : tests check_adb7afb56c52_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
