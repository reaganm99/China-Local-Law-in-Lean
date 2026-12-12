import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《铜川市野生鸟类保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28e6bb120221
原文节选
第六条（节选）　鼓励和支持成立野生鸟类保护社会组织，动员野生鸟类保护志愿者等社会力量开展野生鸟类保护和宣传工作。
两项政策用词核对
-/
def check_032095b10e67_6 : Rule :=
  ⟨"", "成立野生鸟类保护社会组织，动员野生鸟类保护志愿者等社会力量开展野生鸟类保护和宣传工作", .encourage, (some .support)⟩
theorem rule_032095b10e67_6 (e : Evidence) (t : Term) :
    review check_032095b10e67_6 e t = .stated ↔
    e.applies check_032095b10e67_6 = .yes ∧ e.matchesTopic check_032095b10e67_6 = .yes ∧
    (t = check_032095b10e67_6.main ∨ check_032095b10e67_6.paired = some t) :=
  stated_iff check_032095b10e67_6 e t
example : tests check_032095b10e67_6 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
