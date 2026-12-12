import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第十三条（节选）　鼓励单位和个人投资建设公共停车场。
单项政策用词核对
-/
def check_ccd3b0747a7a_13 : Rule :=
  ⟨"", "单位和个人投资建设公共停车场", .encourage, none⟩
theorem rule_ccd3b0747a7a_13 (e : Evidence) (t : Term) :
    review check_ccd3b0747a7a_13 e t = .stated ↔
    e.applies check_ccd3b0747a7a_13 = .yes ∧ e.matchesTopic check_ccd3b0747a7a_13 = .yes ∧
    (t = check_ccd3b0747a7a_13.main ∨ check_ccd3b0747a7a_13.paired = some t) :=
  stated_iff check_ccd3b0747a7a_13 e t
example : tests check_ccd3b0747a7a_13 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
