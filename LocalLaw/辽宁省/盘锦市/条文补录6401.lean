import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第二十三条（节选）　支持建立生活垃圾分类投放激励机制，调动居（村）民生活垃圾分类投放的积极性；
单项政策用词核对
-/
def check_89320eefb500_23 : Rule :=
  ⟨"", "建立生活垃圾分类投放激励机制，调动居（村）民生活垃圾分类投放的积极性", .support, none⟩
theorem rule_89320eefb500_23 (e : Evidence) (t : Term) :
    review check_89320eefb500_23 e t = .stated ↔
    e.applies check_89320eefb500_23 = .yes ∧ e.matchesTopic check_89320eefb500_23 = .yes ∧
    (t = check_89320eefb500_23.main ∨ check_89320eefb500_23.paired = some t) :=
  stated_iff check_89320eefb500_23 e t
example : tests check_89320eefb500_23 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
