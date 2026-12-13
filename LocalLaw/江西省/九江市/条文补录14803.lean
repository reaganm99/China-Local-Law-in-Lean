import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第六条（节选）　鼓励单位和个人依法举报城市道路通行违法行为、对影响城市道路通行的情形提出意见和建议。
单项政策用词核对
-/
def check_b8255bb92e67_6 : Rule :=
  ⟨"", "单位和个人依法举报城市道路通行违法行为、对影响城市道路通行的情形提出意见和建议", .encourage, none⟩
theorem rule_b8255bb92e67_6 (e : Evidence) (t : Term) :
    review check_b8255bb92e67_6 e t = .stated ↔
    e.applies check_b8255bb92e67_6 = .yes ∧ e.matchesTopic check_b8255bb92e67_6 = .yes ∧
    (t = check_b8255bb92e67_6.main ∨ check_b8255bb92e67_6.paired = some t) :=
  stated_iff check_b8255bb92e67_6 e t
example : tests check_b8255bb92e67_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
