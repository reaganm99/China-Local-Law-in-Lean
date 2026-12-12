import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第三十五条（节选）　鼓励业主中符合条件的村（社区）党组织成员、党员、党代表、人大代表和政协委员积极参选业主委员会成员，通过法定程序担任业主委员会成员。
单项政策用词核对
-/
def check_653562bb8a03_35 : Rule :=
  ⟨"", "业主中符合条件的村（社区）党组织成员、党员、党代表、人大代表和政协委员积极参选业主委员会成员，通过法定程序担任业主委员会成员", .encourage, none⟩
theorem rule_653562bb8a03_35 (e : Evidence) (t : Term) :
    review check_653562bb8a03_35 e t = .stated ↔
    e.applies check_653562bb8a03_35 = .yes ∧ e.matchesTopic check_653562bb8a03_35 = .yes ∧
    (t = check_653562bb8a03_35.main ∨ check_653562bb8a03_35.paired = some t) :=
  stated_iff check_653562bb8a03_35 e t
example : tests check_653562bb8a03_35 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
