import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第二十九条（节选）　鼓励其他组织和个人参与非物质文化遗产生产性保护。
单项政策用词核对
-/
def check_362e5db5185c_29 : Rule :=
  ⟨"", "其他组织和个人参与非物质文化遗产生产性保护", .encourage, none⟩
theorem rule_362e5db5185c_29 (e : Evidence) (t : Term) :
    review check_362e5db5185c_29 e t = .stated ↔
    e.applies check_362e5db5185c_29 = .yes ∧ e.matchesTopic check_362e5db5185c_29 = .yes ∧
    (t = check_362e5db5185c_29.main ∨ check_362e5db5185c_29.paired = some t) :=
  stated_iff check_362e5db5185c_29 e t
example : tests check_362e5db5185c_29 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
