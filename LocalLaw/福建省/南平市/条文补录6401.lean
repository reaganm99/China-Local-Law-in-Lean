import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第二十七条（节选）　提倡停车场实行半小时免费停车制度。
单项政策用词核对
-/
def check_c885bab9d078_27 : Rule :=
  ⟨"", "停车场实行半小时免费停车制度", .promote, none⟩
theorem rule_c885bab9d078_27 (e : Evidence) (t : Term) :
    review check_c885bab9d078_27 e t = .stated ↔
    e.applies check_c885bab9d078_27 = .yes ∧ e.matchesTopic check_c885bab9d078_27 = .yes ∧
    (t = check_c885bab9d078_27.main ∨ check_c885bab9d078_27.paired = some t) :=
  stated_iff check_c885bab9d078_27 e t
example : tests check_c885bab9d078_27 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
