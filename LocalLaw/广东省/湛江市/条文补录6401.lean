import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第二十条（节选）　鼓励村（居）民委员会成员、党员或者具有财会、法律、管理等工作经验的业主参加业主委员会选举。
单项政策用词核对
-/
def check_fe565ba2ea69_20 : Rule :=
  ⟨"", "村（居）民委员会成员、党员或者具有财会、法律、管理等工作经验的业主参加业主委员会选举", .encourage, none⟩
theorem rule_fe565ba2ea69_20 (e : Evidence) (t : Term) :
    review check_fe565ba2ea69_20 e t = .stated ↔
    e.applies check_fe565ba2ea69_20 = .yes ∧ e.matchesTopic check_fe565ba2ea69_20 = .yes ∧
    (t = check_fe565ba2ea69_20.main ∨ check_fe565ba2ea69_20.paired = some t) :=
  stated_iff check_fe565ba2ea69_20 e t
example : tests check_fe565ba2ea69_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
