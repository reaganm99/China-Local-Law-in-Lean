import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第二十一条（节选）　支持养老机构利用自身设施、服务资源和服务队伍向居家养老服务延伸，为符合条件的家庭设立家庭养老床位，提供个性化服务。
单项政策用词核对
-/
def check_3ac151d1dd43_21 : Rule :=
  ⟨"", "养老机构利用自身设施、服务资源和服务队伍向居家养老服务延伸，为符合条件的家庭设立家庭养老床位，提供个性化服务", .support, none⟩
theorem rule_3ac151d1dd43_21 (e : Evidence) (t : Term) :
    review check_3ac151d1dd43_21 e t = .stated ↔
    e.applies check_3ac151d1dd43_21 = .yes ∧ e.matchesTopic check_3ac151d1dd43_21 = .yes ∧
    (t = check_3ac151d1dd43_21.main ∨ check_3ac151d1dd43_21.paired = some t) :=
  stated_iff check_3ac151d1dd43_21 e t
example : tests check_3ac151d1dd43_21 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
