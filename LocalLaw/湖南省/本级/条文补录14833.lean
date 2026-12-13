import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第三十条（节选）　鼓励文物收藏单位以外的公民、法人和其他组织将其收藏的文物捐赠给国有文物收藏单位或者出借给文物收藏单位展览和研究。
单项政策用词核对
-/
def check_62f449e0197c_30 : Rule :=
  ⟨"", "文物收藏单位以外的公民、法人和其他组织将其收藏的文物捐赠给国有文物收藏单位或者出借给文物收藏单位展览和研究", .encourage, none⟩
theorem rule_62f449e0197c_30 (e : Evidence) (t : Term) :
    review check_62f449e0197c_30 e t = .stated ↔
    e.applies check_62f449e0197c_30 = .yes ∧ e.matchesTopic check_62f449e0197c_30 = .yes ∧
    (t = check_62f449e0197c_30.main ∨ check_62f449e0197c_30.paired = some t) :=
  stated_iff check_62f449e0197c_30 e t
example : tests check_62f449e0197c_30 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
