import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
原文节选
第十二条（节选）　鼓励餐饮行业烹饪、推广四平玉米食品，引导消费者养成健康饮食消费习惯。
单项政策用词核对
-/
def check_6c291a16b780_12 : Rule :=
  ⟨"", "餐饮行业烹饪、推广四平玉米食品，引导消费者养成健康饮食消费习惯", .encourage, none⟩
theorem rule_6c291a16b780_12 (e : Evidence) (t : Term) :
    review check_6c291a16b780_12 e t = .stated ↔
    e.applies check_6c291a16b780_12 = .yes ∧ e.matchesTopic check_6c291a16b780_12 = .yes ∧
    (t = check_6c291a16b780_12.main ∨ check_6c291a16b780_12.paired = some t) :=
  stated_iff check_6c291a16b780_12 e t
example : tests check_6c291a16b780_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
