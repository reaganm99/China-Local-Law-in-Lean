import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第十一条（节选）　鼓励单位和个人以捐赠、资助、投资、提供技术或者志愿服务等方式，参与揭阳古城保护工作。
单项政策用词核对
-/
def check_be9b879c95b4_11 : Rule :=
  ⟨"", "单位和个人以捐赠、资助、投资、提供技术或者志愿服务等方式，参与揭阳古城保护工作", .encourage, none⟩
theorem rule_be9b879c95b4_11 (e : Evidence) (t : Term) :
    review check_be9b879c95b4_11 e t = .stated ↔
    e.applies check_be9b879c95b4_11 = .yes ∧ e.matchesTopic check_be9b879c95b4_11 = .yes ∧
    (t = check_be9b879c95b4_11.main ∨ check_be9b879c95b4_11.paired = some t) :=
  stated_iff check_be9b879c95b4_11 e t
example : tests check_be9b879c95b4_11 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
