import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第五十八条（节选）　鼓励、支持安宁河流域题材文艺作品创作，举办文化交流、合作等活动。
两项政策用词核对
-/
def check_25d18bb74d44_58 : Rule :=
  ⟨"", "安宁河流域题材文艺作品创作，举办文化交流、合作等活动", .encourage, (some .support)⟩
theorem rule_25d18bb74d44_58 (e : Evidence) (t : Term) :
    review check_25d18bb74d44_58 e t = .stated ↔
    e.applies check_25d18bb74d44_58 = .yes ∧ e.matchesTopic check_25d18bb74d44_58 = .yes ∧
    (t = check_25d18bb74d44_58.main ∨ check_25d18bb74d44_58.paired = some t) :=
  stated_iff check_25d18bb74d44_58 e t
example : tests check_25d18bb74d44_58 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
