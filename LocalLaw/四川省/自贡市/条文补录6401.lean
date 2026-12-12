import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第三十三条（节选）　鼓励物业服务人为业主依法提供养老、托幼、家政、健康等物业服务合同约定以外的服务项目，服务报酬由双方约定。
单项政策用词核对
-/
def check_7e556fc8ed1b_33 : Rule :=
  ⟨"", "物业服务人为业主依法提供养老、托幼、家政、健康等物业服务合同约定以外的服务项目，服务报酬由双方约定", .encourage, none⟩
theorem rule_7e556fc8ed1b_33 (e : Evidence) (t : Term) :
    review check_7e556fc8ed1b_33 e t = .stated ↔
    e.applies check_7e556fc8ed1b_33 = .yes ∧ e.matchesTopic check_7e556fc8ed1b_33 = .yes ∧
    (t = check_7e556fc8ed1b_33.main ∨ check_7e556fc8ed1b_33.paired = some t) :=
  stated_iff check_7e556fc8ed1b_33 e t
example : tests check_7e556fc8ed1b_33 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
