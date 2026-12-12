import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第二十条（节选）　鼓励公民通过植树造林、抚育管护、认建认养认捐等方式参与造林绿化。
单项政策用词核对
-/
def check_dc6d3b0dbf17_20 : Rule :=
  ⟨"", "公民通过植树造林、抚育管护、认建认养认捐等方式参与造林绿化", .encourage, none⟩
theorem rule_dc6d3b0dbf17_20 (e : Evidence) (t : Term) :
    review check_dc6d3b0dbf17_20 e t = .stated ↔
    e.applies check_dc6d3b0dbf17_20 = .yes ∧ e.matchesTopic check_dc6d3b0dbf17_20 = .yes ∧
    (t = check_dc6d3b0dbf17_20.main ∨ check_dc6d3b0dbf17_20.paired = some t) :=
  stated_iff check_dc6d3b0dbf17_20 e t
example : tests check_dc6d3b0dbf17_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
