import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第十四条（节选）　鼓励在停车需求矛盾突出的区域、居民住宅区和有条件的单位安装或者建设立体停车设施。
单项政策用词核对
-/
def check_566527715ce2_14 : Rule :=
  ⟨"", "在停车需求矛盾突出的区域、居民住宅区和有条件的单位安装或者建设立体停车设施", .encourage, none⟩
theorem rule_566527715ce2_14 (e : Evidence) (t : Term) :
    review check_566527715ce2_14 e t = .stated ↔
    e.applies check_566527715ce2_14 = .yes ∧ e.matchesTopic check_566527715ce2_14 = .yes ∧
    (t = check_566527715ce2_14.main ∨ check_566527715ce2_14.paired = some t) :=
  stated_iff check_566527715ce2_14 e t
example : tests check_566527715ce2_14 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
