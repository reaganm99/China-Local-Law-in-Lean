import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第十五条（节选）　鼓励单位和个人，包括港、澳、台同胞和外商投资建设平战结合的地下商场、停车场等公用人防工程设施，投资者可享受人防工程建设同等优惠政策。
单项政策用词核对
-/
def check_905357760079_15 : Rule :=
  ⟨"", "单位和个人，包括港、澳、台同胞和外商投资建设平战结合的地下商场、停车场等公用人防工程设施，投资者可享受人防工程建设同等优惠政策", .encourage, none⟩
theorem rule_905357760079_15 (e : Evidence) (t : Term) :
    review check_905357760079_15 e t = .stated ↔
    e.applies check_905357760079_15 = .yes ∧ e.matchesTopic check_905357760079_15 = .yes ∧
    (t = check_905357760079_15.main ∨ check_905357760079_15.paired = some t) :=
  stated_iff check_905357760079_15 e t
example : tests check_905357760079_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
