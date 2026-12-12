import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第十五条（节选）　鼓励其他单位和社会组织实行绿色办公，节约使用办公用品，推广无纸化办公。
单项政策用词核对
-/
def check_5c8363c90964_15 : Rule :=
  ⟨"", "其他单位和社会组织实行绿色办公，节约使用办公用品，推广无纸化办公", .encourage, none⟩
theorem rule_5c8363c90964_15 (e : Evidence) (t : Term) :
    review check_5c8363c90964_15 e t = .stated ↔
    e.applies check_5c8363c90964_15 = .yes ∧ e.matchesTopic check_5c8363c90964_15 = .yes ∧
    (t = check_5c8363c90964_15.main ∨ check_5c8363c90964_15.paired = some t) :=
  stated_iff check_5c8363c90964_15 e t
example : tests check_5c8363c90964_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
