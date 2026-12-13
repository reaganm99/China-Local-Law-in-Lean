import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第三十七条（节选）　鼓励和支持有条件的大中专院校开设相关课程，培育库尔勒香梨产业专业人才。
两项政策用词核对
-/
def check_4649d597b744_37 : Rule :=
  ⟨"", "有条件的大中专院校开设相关课程，培育库尔勒香梨产业专业人才", .encourage, (some .support)⟩
theorem rule_4649d597b744_37 (e : Evidence) (t : Term) :
    review check_4649d597b744_37 e t = .stated ↔
    e.applies check_4649d597b744_37 = .yes ∧ e.matchesTopic check_4649d597b744_37 = .yes ∧
    (t = check_4649d597b744_37.main ∨ check_4649d597b744_37.paired = some t) :=
  stated_iff check_4649d597b744_37 e t
example : tests check_4649d597b744_37 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
