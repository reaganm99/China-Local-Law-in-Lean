import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第二十一条（节选）　提倡择期手术的公民自身输血。
单项政策用词核对
-/
def check_effd397e1e1c_21 : Rule :=
  ⟨"", "择期手术的公民自身输血", .promote, none⟩
theorem rule_effd397e1e1c_21 (e : Evidence) (t : Term) :
    review check_effd397e1e1c_21 e t = .stated ↔
    e.applies check_effd397e1e1c_21 = .yes ∧ e.matchesTopic check_effd397e1e1c_21 = .yes ∧
    (t = check_effd397e1e1c_21.main ∨ check_effd397e1e1c_21.paired = some t) :=
  stated_iff check_effd397e1e1c_21 e t
example : tests check_effd397e1e1c_21 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
