import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第七条（节选）　提倡和鼓励居（村）民委员会组织居（村）民制定维护市容环境卫生的公约，动员居（村）民积极参加市容环境卫生治理工作，创建整洁、优美、文明的环境。
两项政策用词核对
-/
def check_d60bbb56fa37_7 : Rule :=
  ⟨"", "居（村）民委员会组织居（村）民制定维护市容环境卫生的公约，动员居（村）民积极参加市容环境卫生治理工作，创建整洁、优美、文明的环境", .promote, (some .encourage)⟩
theorem rule_d60bbb56fa37_7 (e : Evidence) (t : Term) :
    review check_d60bbb56fa37_7 e t = .stated ↔
    e.applies check_d60bbb56fa37_7 = .yes ∧ e.matchesTopic check_d60bbb56fa37_7 = .yes ∧
    (t = check_d60bbb56fa37_7.main ∨ check_d60bbb56fa37_7.paired = some t) :=
  stated_iff check_d60bbb56fa37_7 e t
example : tests check_d60bbb56fa37_7 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
