import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第九条（节选）　提倡和鼓励居（村）民会议、住宅区业主大会制定维护本区域市容和环境卫生的管理规约，动员居（村）民、业主积极参加城市市容和环境卫生治理工作，创造和维护整洁、优美的环境。
两项政策用词核对
-/
def check_cd9587d1fa35_9 : Rule :=
  ⟨"", "居（村）民会议、住宅区业主大会制定维护本区域市容和环境卫生的管理规约，动员居（村）民、业主积极参加城市市容和环境卫生治理工作，创造和维护整洁、优美的环境", .promote, (some .encourage)⟩
theorem rule_cd9587d1fa35_9 (e : Evidence) (t : Term) :
    review check_cd9587d1fa35_9 e t = .stated ↔
    e.applies check_cd9587d1fa35_9 = .yes ∧ e.matchesTopic check_cd9587d1fa35_9 = .yes ∧
    (t = check_cd9587d1fa35_9.main ∨ check_cd9587d1fa35_9.paired = some t) :=
  stated_iff check_cd9587d1fa35_9 e t
example : tests check_cd9587d1fa35_9 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
