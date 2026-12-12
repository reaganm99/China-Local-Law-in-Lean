import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第三十七条（节选）　鼓励文物收藏单位以外的公民、组织将其收藏的文物捐赠或者出借给文物收藏单位展览和研究。
单项政策用词核对
-/
def check_51bd77633b37_37 : Rule :=
  ⟨"", "文物收藏单位以外的公民、组织将其收藏的文物捐赠或者出借给文物收藏单位展览和研究", .encourage, none⟩
theorem rule_51bd77633b37_37 (e : Evidence) (t : Term) :
    review check_51bd77633b37_37 e t = .stated ↔
    e.applies check_51bd77633b37_37 = .yes ∧ e.matchesTopic check_51bd77633b37_37 = .yes ∧
    (t = check_51bd77633b37_37.main ∨ check_51bd77633b37_37.paired = some t) :=
  stated_iff check_51bd77633b37_37 e t
example : tests check_51bd77633b37_37 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
