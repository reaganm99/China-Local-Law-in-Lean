import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第三十二条（节选）　鼓励和支持其他地区具有特色的非物质文化遗产代表性项目在本市行政区域内传承、传播，并与本土文化融合发展。
两项政策用词核对
-/
def check_3dc571c50201_32 : Rule :=
  ⟨"", "其他地区具有特色的非物质文化遗产代表性项目在本市行政区域内传承、传播，并与本土文化融合发展", .encourage, (some .support)⟩
theorem rule_3dc571c50201_32 (e : Evidence) (t : Term) :
    review check_3dc571c50201_32 e t = .stated ↔
    e.applies check_3dc571c50201_32 = .yes ∧ e.matchesTopic check_3dc571c50201_32 = .yes ∧
    (t = check_3dc571c50201_32.main ∨ check_3dc571c50201_32.paired = some t) :=
  stated_iff check_3dc571c50201_32 e t
example : tests check_3dc571c50201_32 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
