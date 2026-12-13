import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第二十七条（节选）　鼓励用人单位在招聘时，同等条件下优先录用道德模范、优秀志愿者等先进人物。
单项政策用词核对
-/
def check_7a374cbff06e_27 : Rule :=
  ⟨"", "用人单位在招聘时，同等条件下优先录用道德模范、优秀志愿者等先进人物", .encourage, none⟩
theorem rule_7a374cbff06e_27 (e : Evidence) (t : Term) :
    review check_7a374cbff06e_27 e t = .stated ↔
    e.applies check_7a374cbff06e_27 = .yes ∧ e.matchesTopic check_7a374cbff06e_27 = .yes ∧
    (t = check_7a374cbff06e_27.main ∨ check_7a374cbff06e_27.paired = some t) :=
  stated_iff check_7a374cbff06e_27 e t
example : tests check_7a374cbff06e_27 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
