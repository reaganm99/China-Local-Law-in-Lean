import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第二十一条（节选）　鼓励无偿献血。
单项政策用词核对
-/
def check_f27d0c44ca15_21 : Rule :=
  ⟨"", "无偿献血", .encourage, none⟩
theorem rule_f27d0c44ca15_21 (e : Evidence) (t : Term) :
    review check_f27d0c44ca15_21 e t = .stated ↔
    e.applies check_f27d0c44ca15_21 = .yes ∧ e.matchesTopic check_f27d0c44ca15_21 = .yes ∧
    (t = check_f27d0c44ca15_21.main ∨ check_f27d0c44ca15_21.paired = some t) :=
  stated_iff check_f27d0c44ca15_21 e t
example : tests check_f27d0c44ca15_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
