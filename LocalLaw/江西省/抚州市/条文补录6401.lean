import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第六条（节选）　鼓励保险机构提供电梯运行、更新、改造、重大修理、维护保养等保险产品服务。
单项政策用词核对
-/
def check_7de882cb0b8e_6 : Rule :=
  ⟨"", "保险机构提供电梯运行、更新、改造、重大修理、维护保养等保险产品服务", .encourage, none⟩
theorem rule_7de882cb0b8e_6 (e : Evidence) (t : Term) :
    review check_7de882cb0b8e_6 e t = .stated ↔
    e.applies check_7de882cb0b8e_6 = .yes ∧ e.matchesTopic check_7de882cb0b8e_6 = .yes ∧
    (t = check_7de882cb0b8e_6.main ∨ check_7de882cb0b8e_6.paired = some t) :=
  stated_iff check_7de882cb0b8e_6 e t
example : tests check_7de882cb0b8e_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
