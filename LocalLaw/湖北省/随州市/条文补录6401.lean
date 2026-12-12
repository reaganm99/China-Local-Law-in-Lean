import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第十九条（节选）　鼓励和支持社会资本采取自主投资、与政府合作、公益参与等模式参与历史遗留矿山生态修复与利用。
两项政策用词核对
-/
def check_36ecfb962fd3_19 : Rule :=
  ⟨"", "社会资本采取自主投资、与政府合作、公益参与等模式参与历史遗留矿山生态修复与利用", .encourage, (some .support)⟩
theorem rule_36ecfb962fd3_19 (e : Evidence) (t : Term) :
    review check_36ecfb962fd3_19 e t = .stated ↔
    e.applies check_36ecfb962fd3_19 = .yes ∧ e.matchesTopic check_36ecfb962fd3_19 = .yes ∧
    (t = check_36ecfb962fd3_19.main ∨ check_36ecfb962fd3_19.paired = some t) :=
  stated_iff check_36ecfb962fd3_19 e t
example : tests check_36ecfb962fd3_19 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
