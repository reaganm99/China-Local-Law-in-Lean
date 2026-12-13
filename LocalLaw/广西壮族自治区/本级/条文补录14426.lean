import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第三十六条（节选）　支持跨境股权债权融资。
单项政策用词核对
-/
def check_c0adb6b0108b_36 : Rule :=
  ⟨"", "跨境股权债权融资", .support, none⟩
theorem rule_c0adb6b0108b_36 (e : Evidence) (t : Term) :
    review check_c0adb6b0108b_36 e t = .stated ↔
    e.applies check_c0adb6b0108b_36 = .yes ∧ e.matchesTopic check_c0adb6b0108b_36 = .yes ∧
    (t = check_c0adb6b0108b_36.main ∨ check_c0adb6b0108b_36.paired = some t) :=
  stated_iff check_c0adb6b0108b_36 e t
example : tests check_c0adb6b0108b_36 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第五十八条（节选）　鼓励和支持企业、社会组织、社会公众参与公共征信体系建设，开发和创新信用产品，发展市场化大数据征信产业。
两项政策用词核对
-/
def check_c0adb6b0108b_58 : Rule :=
  ⟨"", "企业、社会组织、社会公众参与公共征信体系建设，开发和创新信用产品，发展市场化大数据征信产业", .encourage, (some .support)⟩
theorem rule_c0adb6b0108b_58 (e : Evidence) (t : Term) :
    review check_c0adb6b0108b_58 e t = .stated ↔
    e.applies check_c0adb6b0108b_58 = .yes ∧ e.matchesTopic check_c0adb6b0108b_58 = .yes ∧
    (t = check_c0adb6b0108b_58.main ∨ check_c0adb6b0108b_58.paired = some t) :=
  stated_iff check_c0adb6b0108b_58 e t
example : tests check_c0adb6b0108b_58 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
