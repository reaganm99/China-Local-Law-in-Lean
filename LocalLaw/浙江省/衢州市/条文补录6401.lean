import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第二十六条（节选）　鼓励和支持国家机关、企事业单位和其他组织制定文明行为规范引导措施和行业文明行为标准，并将文明行为培训纳入任职培训、岗位培训内容，增强文明自律。
两项政策用词核对
-/
def check_96feec3a0e45_26 : Rule :=
  ⟨"", "国家机关、企事业单位和其他组织制定文明行为规范引导措施和行业文明行为标准，并将文明行为培训纳入任职培训、岗位培训内容，增强文明自律", .encourage, (some .support)⟩
theorem rule_96feec3a0e45_26 (e : Evidence) (t : Term) :
    review check_96feec3a0e45_26 e t = .stated ↔
    e.applies check_96feec3a0e45_26 = .yes ∧ e.matchesTopic check_96feec3a0e45_26 = .yes ∧
    (t = check_96feec3a0e45_26.main ∨ check_96feec3a0e45_26.paired = some t) :=
  stated_iff check_96feec3a0e45_26 e t
example : tests check_96feec3a0e45_26 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第十九条（节选）　鼓励利用财政性资金设立的科创平台将横向科研项目结余经费依法投资用于成果转化。
单项政策用词核对
-/
def check_0cd8da420cc0_19 : Rule :=
  ⟨"", "利用财政性资金设立的科创平台将横向科研项目结余经费依法投资用于成果转化", .encourage, none⟩
theorem rule_0cd8da420cc0_19 (e : Evidence) (t : Term) :
    review check_0cd8da420cc0_19 e t = .stated ↔
    e.applies check_0cd8da420cc0_19 = .yes ∧ e.matchesTopic check_0cd8da420cc0_19 = .yes ∧
    (t = check_0cd8da420cc0_19.main ∨ check_0cd8da420cc0_19.paired = some t) :=
  stated_iff check_0cd8da420cc0_19 e t
example : tests check_0cd8da420cc0_19 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
