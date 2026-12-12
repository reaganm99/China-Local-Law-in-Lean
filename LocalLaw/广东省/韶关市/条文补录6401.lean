import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第十八条（节选）　鼓励和支持举办珠玑古巷姓氏文化活动，加强与粤港澳大湾区以及海内外其他珠玑古巷后裔的联系，促进珠玑姓氏文化的传播、交流与合作。
两项政策用词核对
-/
def check_53ddcadd0308_18 : Rule :=
  ⟨"", "举办珠玑古巷姓氏文化活动，加强与粤港澳大湾区以及海内外其他珠玑古巷后裔的联系，促进珠玑姓氏文化的传播、交流与合作", .encourage, (some .support)⟩
theorem rule_53ddcadd0308_18 (e : Evidence) (t : Term) :
    review check_53ddcadd0308_18 e t = .stated ↔
    e.applies check_53ddcadd0308_18 = .yes ∧ e.matchesTopic check_53ddcadd0308_18 = .yes ∧
    (t = check_53ddcadd0308_18.main ∨ check_53ddcadd0308_18.paired = some t) :=
  stated_iff check_53ddcadd0308_18 e t
example : tests check_53ddcadd0308_18 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
