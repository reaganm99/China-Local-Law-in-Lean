import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第二十九条（节选）　鼓励农村污水处理设施所在行政村的村民委员会把农村污水处理设施的运行维护管理纳入村规民约，引导村民保护农村污水处理设施。
单项政策用词核对
-/
def check_fde7b61664bb_29 : Rule :=
  ⟨"", "农村污水处理设施所在行政村的村民委员会把农村污水处理设施的运行维护管理纳入村规民约，引导村民保护农村污水处理设施", .encourage, none⟩
theorem rule_fde7b61664bb_29 (e : Evidence) (t : Term) :
    review check_fde7b61664bb_29 e t = .stated ↔
    e.applies check_fde7b61664bb_29 = .yes ∧ e.matchesTopic check_fde7b61664bb_29 = .yes ∧
    (t = check_fde7b61664bb_29.main ∨ check_fde7b61664bb_29.paired = some t) :=
  stated_iff check_fde7b61664bb_29 e t
example : tests check_fde7b61664bb_29 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
