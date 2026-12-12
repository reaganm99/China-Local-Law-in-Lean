import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第三条（节选）　提倡各民族公民互相学习、使用语言文字，促进各民族之间的交流、交往、交融。
单项政策用词核对
-/
def check_31e098dac39d_3 : Rule :=
  ⟨"", "各民族公民互相学习、使用语言文字，促进各民族之间的交流、交往、交融", .promote, none⟩
theorem rule_31e098dac39d_3 (e : Evidence) (t : Term) :
    review check_31e098dac39d_3 e t = .stated ↔
    e.applies check_31e098dac39d_3 = .yes ∧ e.matchesTopic check_31e098dac39d_3 = .yes ∧
    (t = check_31e098dac39d_3.main ∨ check_31e098dac39d_3.paired = some t) :=
  stated_iff check_31e098dac39d_3 e t
example : tests check_31e098dac39d_3 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
