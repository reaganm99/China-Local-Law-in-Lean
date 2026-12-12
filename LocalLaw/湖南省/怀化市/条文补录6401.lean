import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《怀化市鹤中一体化发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1
原文节选
第十条（节选）　支持发展普惠金融、绿色金融和科技金融，引导金融要素向规划区域内重点产业、重点项目和重点领域聚集。
单项政策用词核对
-/
def check_fc8c8d485acb_10 : Rule :=
  ⟨"", "发展普惠金融、绿色金融和科技金融，引导金融要素向规划区域内重点产业、重点项目和重点领域聚集", .support, none⟩
theorem rule_fc8c8d485acb_10 (e : Evidence) (t : Term) :
    review check_fc8c8d485acb_10 e t = .stated ↔
    e.applies check_fc8c8d485acb_10 = .yes ∧ e.matchesTopic check_fc8c8d485acb_10 = .yes ∧
    (t = check_fc8c8d485acb_10.main ∨ check_fc8c8d485acb_10.paired = some t) :=
  stated_iff check_fc8c8d485acb_10 e t
example : tests check_fc8c8d485acb_10 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
